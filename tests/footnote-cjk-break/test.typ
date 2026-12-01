// 註腳內文的換行空白（內部函式）：CJK 字元或全形標點之後的換行空白略去，
// 拉丁字母之後的保留；只處理最外層。
#import "/src/styles.typ": strip-cjk-break

// 將 content 轉為純文字，空白以「␣」表示
#let plain(it) = {
  if type(it) == str { it }
  else if it == [ ] { "␣" }
  else if it.has("text") { it.text }
  else if it.has("children") { it.children.map(plain).join() }
  else if it.has("body") { "<" + plain(it.body) + ">" }
  else { "" }
}

#assert.eq(plain(strip-cjk-break[甲；
乙]), "甲；乙")
#assert.eq(plain(strip-cjk-break[甲；
#emph[乙]]), "甲；<乙>")
#assert.eq(plain(strip-cjk-break[見
#emph[乙]]), "見<乙>")
// 拉丁字母之後的換行保留空白
#assert.eq(plain(strip-cjk-break[see
#emph[Smith]]), "see␣<Smith>")
// 同一行內明寫的空白，前面是拉丁字母時亦保留
#assert.eq(plain(strip-cjk-break[AB #emph[C]]), "AB␣<C>")
// 只處理最外層：emph 內部不變
#assert.eq(plain(strip-cjk-break[#emph[甲
乙]]), "<甲␣乙>")
// 非 sequence 的內容原樣交回
#assert.eq(strip-cjk-break[甲], [甲])
