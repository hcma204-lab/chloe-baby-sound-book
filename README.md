# Chloe 的動物聲音書

給約 6 個月大寶寶的互動聲音書：6 頁動物（小貓、小狗、小鴨、小魚、小星星、晚安月亮），點畫面會叫、會跳、噴星星；每頁有約 1 分鐘的「聽故事」動畫，晚安頁播搖籃曲收心。

## 打開

用瀏覽器打開 `baby-sound-book.html`（旁白錄音在 `voice/`，要和網頁放在同一層）。

## 改台詞、重錄旁白

旁白用 [edge-tts](https://github.com/rany2/edge-tts) 的「曉曉」女聲產生，需要 [uv](https://docs.astral.sh/uv/)。

- 點畫面時的短句：改 `make-voice.ps1` 裡的文字，執行 `.\make-voice.ps1`
- 故事書台詞：改 `baby-sound-book.html` 裡 `<script id="storyData">` 區塊，執行 `.\make-story.ps1`

## 使用建議

白天抱著寶寶一起看、一次 5～10 分鐘；睡前改用大人自己的聲音和調暗燈光。
