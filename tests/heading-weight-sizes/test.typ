// heading-style 的 weight 與 sizes：各層字級以 show-set 實作，其後改寫標題的 show 規則仍套用；
// 未指定（none 或未列出）的層級沿用 Typst 預設：第二層 1.2em，第四層 1em。
#import "/lib.typ": heading-style

#set text(size: 10pt)
#show: heading-style.with(font: ("Libertinus Serif",), weight: "regular", sizes: (18pt, none, 9pt))

#let seen = state("seen", ())
#show heading: it => context {
  let entry = (it.level, text.size, text.weight)
  seen.update(s => s + (entry,))
  it
}

= 一
== 二
=== 三
==== 四

#context assert.eq(seen.final(), (
  (1, 18pt, "regular"),
  (2, 12pt, "regular"),
  (3, 9pt, "regular"),
  (4, 10pt, "regular"),
))
