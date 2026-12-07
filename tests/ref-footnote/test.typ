// ref-style：@label 指向註腳時輸出「註」加上註號，補充文字取代「註」；
// 註號依該註的 numbering 輸出。以外層的 show link 記錄連結文字，不依賴字型。
#import "/lib.typ": ref-style

#let plain(it) = {
  if type(it) == str { it }
  else if it == none { "" }
  else if it.has("text") { it.text }
  else if it.has("children") { it.children.map(plain).join() }
  else if it.has("body") { plain(it.body) }
  else { "" }
}

#let links = state("links", ())
#show link: it => {
  links.update(l => l + (plain(it.body),))
  it
}
#show: ref-style

本文#footnote[甲]<a>#footnote[乙]<b>
#set footnote(numbering: n => "*" * n)
#counter(footnote).update(1)
星#footnote[丙]<c>

@a、@b[前揭註]、@c、#ref(<a>, supplement: none)

#context assert.eq(links.final(), ("註1", "前揭註2", "註**", "1"))
