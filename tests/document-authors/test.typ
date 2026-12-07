// document-style：作者姓名可為字串或內容；內容轉為純文字寫入 PDF 中繼資料，沒有姓名者略去。
#import "/lib.typ": document-style

#show: document-style.with(
  title: [標題],
  authors: ((name: [張 *三*], thanks: "x"), "王小明", (thanks: "只有註"), [李#footnote[註]四]),
)
#context assert.eq(document.author, ("張 三", "王小明", "李四"))
