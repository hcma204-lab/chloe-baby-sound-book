# Record story narration (Xiaoxiao voice) into voice\s{page}_{line}.mp3
# Story text lives in baby-sound-book.html inside <script id="storyData">. Edit it there, then run .\make-story.ps1
$voice = "zh-CN-XiaoxiaoNeural"
$out = Join-Path $PSScriptRoot "voice"
New-Item -ItemType Directory -Force $out | Out-Null
$html = Get-Content (Join-Path $PSScriptRoot "baby-sound-book.html") -Raw -Encoding UTF8
$m = [regex]::Match($html, '(?s)<script id="storyData" type="application/json">(.*?)</script>')
if (-not $m.Success) { throw "storyData block not found in baby-sound-book.html" }
$story = $m.Groups[1].Value | ConvertFrom-Json
for ($i = 0; $i -lt $story.pages.Count; $i++) {
  $pg = $story.pages[$i]
  for ($k = 0; $k -lt $pg.scenes.Count; $k++) {
    $f = Join-Path $out "s${i}_$k.mp3"
    uvx --from edge-tts edge-tts --voice $voice "--rate=$($pg.rate)" "--pitch=$($pg.pitch)" "--volume=$($pg.volume)" --text $pg.scenes[$k].t --write-media $f
    Write-Host "s${i}_$k  $($pg.scenes[$k].t)"
  }
}
