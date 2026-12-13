# 華語老師都AI了｜華語教學小工具

部署在 Cloudflare Workers 的華語教學工具網站（原本在 Google Sites）。

網址：https://chineseteachingtools.millerzeng.workers.dev/

## 資料夾結構

```
public/               ← 網站上看得到的所有檔案
  index.html          ← 首頁（工具卡片）
  404.html            ← 找不到頁面
  tools/<工具名>/      ← 每個工具一個資料夾，網址是 /tools/<工具名>/
wrangler.jsonc        ← Cloudflare 設定
package.json
```

## 新增或更新一個工具

1. 把工具的檔案放進 `public/tools/<工具名>/`（主檔案要叫 `index.html`）
2. 在 `public/index.html` 加一張卡片，連到 `/tools/<工具名>/`
3. `git add . && git commit -m "加入 xxx" && git push`，Cloudflare 會自動重新部署

## 工具介紹頁（📖 使用說明按鈕）

- 介紹頁放在 `public/tools/<工具名>/guide/`（`index.html` + 截圖 `img/` + 示範影片）
- 介紹頁有繁中／简中／English／ภาษาไทย 四語，文字都在 `guide/index.html` 最下面的 `DATA` 裡
- 首頁卡片加按鈕：在該工具卡片的 `<div class="acts">` 裡加
  `<a class="guide" href="/tools/<工具名>/guide/" data-i18n="guide">📖 使用說明</a>`
- 目前有介紹頁：每日中文故事屋

## 在自己電腦上預覽

```bash
npm install
npm run dev      # 打開 http://localhost:8787
```

## 工具來源

| 網址 | 原本的 repo |
|---|---|
| /tools/vocabulary-battle/ | Chineseteachingtool/vocabulary-battle |
| /tools/shadowing/ | Chineseteachingtool/chineseshadowing |
| /tools/pinyin/ | Chineseteachingtool/InkWash-Pinyin-Journey |
| /tools/backpack-run/ | Chineseteachingtool/backpack-run |
| /tools/daily-story/ | Chineseteachingtool/daily-story |
| /tools/vocabulary-bomb/ | Chineseteachingtool/vocabularybomb |
| /tools/vocab-relay/ | Chineseteachingtool/chinesevocabrelay |
| /tools/stroke-order/ | Chineseteachingtool/stroke-order |

還沒搬：生詞閃卡（GitHub 上的原始碼不完整）。
