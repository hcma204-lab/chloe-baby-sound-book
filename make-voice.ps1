# 用 edge-tts 的「曉曉」女聲產生聲音書每一頁的旁白 (voice\p0.mp3 ~ p5.mp3)
# 要改台詞：改下面的文字，再執行 .\make-voice.ps1
$voice = "zh-CN-XiaoxiaoNeural"
$out = Join-Path $PSScriptRoot "voice"
New-Item -ItemType Directory -Force $out | Out-Null
$lines = @(
  @{ t = "Chloe，你好呀。我是小貓咪，喵～喵～";          rate = "-12%"; pitch = "-3Hz" },
  @{ t = "Chloe，小狗狗來找你玩囉，汪汪～";              rate = "-12%"; pitch = "-3Hz" },
  @{ t = "Chloe，你看，小鴨鴨在游泳，呱呱呱～";          rate = "-12%"; pitch = "-3Hz" },
  @{ t = "小魚魚吐泡泡給Chloe看，啵，啵，啵～";          rate = "-12%"; pitch = "-3Hz" },
  @{ t = "一閃一閃亮晶晶，Chloe最亮晶晶。";              rate = "-15%"; pitch = "-3Hz" },
  @{ t = "晚安，Chloe。媽媽在這裡，好好睡喔。";          rate = "-50%"; pitch = "-8Hz"; volume = "-35%" }
)
for ($i = 0; $i -lt $lines.Count; $i++) {
  $l = $lines[$i]
  $vol = if ($l.volume) { $l.volume } else { "+0%" }
  uvx --from edge-tts edge-tts --voice $voice "--rate=$($l.rate)" "--pitch=$($l.pitch)" "--volume=$vol" --text $l.t --write-media (Join-Path $out "p$i.mp3")
}
# 晚安頁：一句一句分開錄 (p5_0 ~ p5_3)，網頁播放時在句子之間停頓
$moon = @("晚安。", "Chloe。", "媽媽在這裡。", "好好睡喔。")
for ($j = 0; $j -lt $moon.Count; $j++) {
  uvx --from edge-tts edge-tts --voice $voice "--rate=-45%" "--pitch=-8Hz" "--volume=-35%" --text $moon[$j] --write-media (Join-Path $out "p5_$j.mp3")
}
