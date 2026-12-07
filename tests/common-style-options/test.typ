// common-style 的 page、text、par、footnote、heading：原樣轉交給同名規則。
#import "/lib.typ": common-style

#show: common-style.with(
  fonts: (song: ("Libertinus Serif",), hei: ("Libertinus Serif",), kai: ("Libertinus Serif",)),
  page: (paper: "a5", margin: 2cm),
  text: (size: 11pt),
  par: (first-line-indent: 2em, leading: 1.2em),
  footnote: (label-font: ("Libertinus Serif",), size: 9pt, line-height: 12pt),
  heading: (weight: "regular", sizes: (18pt,)),
)

#let seen = state("seen", none)
#show heading: it => context {
  let entry = (text.size, text.weight)
  seen.update(entry)
  it
}

= Title

#context {
  assert.eq(page.width, 148mm)
  assert.eq(page.margin, 2cm)
  assert.eq(text.size, 11pt)
  assert.eq(par.first-line-indent.amount, 2em)
  assert.eq(par.leading, 1.2em)
  assert.eq(seen.final(), (18pt, "regular"))
}
