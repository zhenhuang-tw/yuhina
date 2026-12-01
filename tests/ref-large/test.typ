// ref-style 與 heading-style(large: true)：ref-style 不需另外指定 large，
// 路徑即含「Ch. 1」一層。
#import "/lib.typ": heading-style, ref-style

#let plain(it) = {
  if type(it) == str { it }
  else if it == none { "" }
  else if it.has("text") { it.text }
  else if it.has("children") { it.children.map(plain).join() }
  else if it.has("body") { plain(it.body) }
  else if it == [ ] { " " }
  else { "" }
}

#let links = state("links", ())
#show link: it => {
  links.update(l => l + (plain(it.body),))
  it
}

#show: heading-style.with(large: true)
#show: ref-style

= 第一章 <ch>
== 緒論 <intro>
=== 背景 <bg>

@ch、@intro、@bg[見]

#context assert.eq(links.final(), ("Ch. 1", "Ch. 1壹", "見Ch. 1壹、一"))
