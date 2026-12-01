// 註腳的 size 與 line-height：行高固定時，同一則註腳內的換行與相鄰兩則註腳之間，
// 基線距離都等於 line-height。只用 Typst 內建的 Libertinus Serif，參考圖不受各機器字型影響。
#import "/lib.typ": footnote-style

#set page(width: 10cm, height: auto, margin: 1cm)
#set text(font: "Libertinus Serif", size: 10pt)
#show: footnote-style.with(
  font: ("Libertinus Serif",),
  label-font: ("Libertinus Serif",),
  size: 8pt,
  line-height: 14pt,
)

Body text#footnote[A long footnote that wraps onto a second line so that the line height is visible.]
and another#footnote[Short note.]#footnote[Third note.].
