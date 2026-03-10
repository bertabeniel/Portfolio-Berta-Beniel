$ErrorActionPreference = "Stop"

# Optimiza imágenes en public/imagenes para el tamaño máximo al que se renderizan en la web.
# Regla general: redimensiona hacia abajo y re-encodea sin cambiar rutas (salvo el GIF animado enorme).

Add-Type -AssemblyName System.Drawing

function Get-JpegEncoder {
  return [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() |
    Where-Object { $_.MimeType -eq "image/jpeg" } |
    Select-Object -First 1
}

function Save-Jpeg([System.Drawing.Bitmap]$bmp, [string]$outPath, [int]$quality) {
  $encoder = Get-JpegEncoder
  if (-not $encoder) { throw "JPEG encoder not found" }
  $ep = New-Object System.Drawing.Imaging.EncoderParameters(1)
  $ep.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter([System.Drawing.Imaging.Encoder]::Quality, [int64]$quality)
  $bmp.Save($outPath, $encoder, $ep)
  $ep.Dispose()
}

function Resize-And-Save {
  param(
    [Parameter(Mandatory = $true)][string]$inPath,
    [Parameter(Mandatory = $true)][string]$outPath,
    [Parameter(Mandatory = $true)][int]$maxW,
    [Parameter(Mandatory = $true)][int]$maxH,
    [Parameter(Mandatory = $false)][int]$jpegQuality = 82
  )

  $tmp = "$outPath.tmp"
  if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }

  $img = [System.Drawing.Image]::FromFile($inPath)
  try {
    $w = [double]$img.Width
    $h = [double]$img.Height

    if ($w -le 0 -or $h -le 0) { throw "Invalid dimensions" }

    $scaleW = $maxW / $w
    $scaleH = $maxH / $h
    $scale = [Math]::Min(1.0, [Math]::Min($scaleW, $scaleH))

    # No resize needed.
    if ($scale -ge 0.999) {
      if ($inPath -ne $outPath) { Copy-Item -LiteralPath $inPath -Destination $outPath -Force }
      return
    }

    $newW = [int][Math]::Max(1, [Math]::Round($w * $scale))
    $newH = [int][Math]::Max(1, [Math]::Round($h * $scale))

    $bmp = New-Object System.Drawing.Bitmap($newW, $newH, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    try {
      $g = [System.Drawing.Graphics]::FromImage($bmp)
      try {
        $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
        $g.DrawImage($img, 0, 0, $newW, $newH)
      } finally {
        $g.Dispose()
      }

      $ext = ([IO.Path]::GetExtension($outPath)).ToLowerInvariant()

      if ($ext -eq ".jpg" -or $ext -eq ".jpeg") {
        Save-Jpeg -bmp $bmp -outPath $tmp -quality $jpegQuality
      } elseif ($ext -eq ".png") {
        $bmp.Save($tmp, [System.Drawing.Imaging.ImageFormat]::Png)
      } else {
        # Fallback: mantener formato de salida por extension conocida
        $bmp.Save($tmp)
      }
    } finally {
      $bmp.Dispose()
    }
  } finally {
    $img.Dispose()
  }

  # Mover despues de liberar el handle de lectura del fichero original.
  Move-Item -LiteralPath $tmp -Destination $outPath -Force
}

function Optimize-One {
  param(
    [Parameter(Mandatory = $true)][string]$path
  )

  $rel = (Resolve-Path -Relative $path)
  $relNorm = $rel.ToLowerInvariant()
  $ext = ([IO.Path]::GetExtension($path)).ToLowerInvariant()
  $file = Get-Item -LiteralPath $path

  # Reglas de tamaño (basadas en los máximos que se ven en CSS):
  # - home: ancho max ~350px (hover 1.1) -> 1200px para cubrir pantallas retina/crops
  # - sobre-mi: imagen a media pantalla -> 1800px de alto máximo
  # - proyecto detalle: max-height 520px -> 1040px para pantallas retina
  # - corto.jpeg: solo miniatura en grid -> 600px ancho
  $maxW = 2400
  $maxH = 2400
  $jpegQuality = 82

  $homePrefix = ".\public\imagenes\home\"
  $projectsPrefix = ".\public\imagenes\proyectos\"
  $aboutMePath = ".\public\imagenes\about me\about me.png"
  $cortoPath = ".\public\imagenes\proyectos\corto\corto.jpeg"
  $gifAnimPath = ".\public\imagenes\proyectos\campaña intergeneracional\cartel animado grupo 6.gif"

  if ($relNorm.StartsWith($homePrefix)) {
    $maxW = 1200
    $maxH = 1200
  } elseif ($relNorm -eq $aboutMePath) {
    $maxW = 2000
    $maxH = 1800
  } elseif ($relNorm -eq $cortoPath) {
    $maxW = 600
    $maxH = 600
    $jpegQuality = 80
  } elseif ($relNorm.StartsWith($projectsPrefix)) {
    $maxW = 2400
    $maxH = 1040
  }

  # Caso especial: el GIF animado es enorme; generamos un PNG estático reducido y no tocamos el original.
  if ($ext -eq ".gif" -and $relNorm -eq $gifAnimPath) {
    $outPng = Join-Path -Path (Split-Path -Parent $path) -ChildPath "Cartel animado Grupo 6.png"
    Resize-And-Save -inPath $path -outPath $outPng -maxW 2400 -maxH 1040
    $outFile = Get-Item -LiteralPath $outPng
    Write-Host ("STATIC_GIF_FRAME {0} -> {1} ({2:N2}MB -> {3:N2}MB)" -f $rel, (Resolve-Path -Relative $outPng), ($file.Length/1MB), ($outFile.Length/1MB))
    return
  }

  # Ignorar formatos que no soportamos re-encodear bien aqui (bmp/tiff) si existiesen.
  if ($ext -notin @(".jpg", ".jpeg", ".png")) { return }

  $beforeBytes = $file.Length
  $img = [System.Drawing.Image]::FromFile($path)
  $w = $img.Width
  $h = $img.Height
  $img.Dispose()

  $outPath = $path
  Resize-And-Save -inPath $path -outPath $outPath -maxW $maxW -maxH $maxH -jpegQuality $jpegQuality

  $afterBytes = (Get-Item -LiteralPath $outPath).Length
  if ($afterBytes -ne $beforeBytes) {
    $img2 = [System.Drawing.Image]::FromFile($outPath)
    $w2 = $img2.Width
    $h2 = $img2.Height
    $img2.Dispose()
    Write-Host ("OPT {0} {1}x{2} -> {3}x{4} ({5:N2}MB -> {6:N2}MB)" -f $rel, $w, $h, $w2, $h2, ($beforeBytes/1MB), ($afterBytes/1MB))
  }
}

$exts = @("*.jpg", "*.jpeg", "*.png", "*.gif")
$files = Get-ChildItem -Path "public/imagenes" -Recurse -File -Include $exts

foreach ($f in $files) {
  try {
    Optimize-One -path $f.FullName
  } catch {
    Write-Warning ("SKIP {0} ({1})" -f (Resolve-Path -Relative $f.FullName), $_.Exception.Message)
  }
}
