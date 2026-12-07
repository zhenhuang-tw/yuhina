// 註腳編號欄：三位數與三個星號以內維持 1.25em，內文起點一致；
// 更寬的編號（此處為四位數）將欄寬撐開，不壓到內文。星號的寬度依字型而定，
// Libertinus Serif 的星號較窄，四個仍在 1.25em 以內。
// 為使參考圖不受各機器安裝的字型影響，只用 Typst 內建的 Libertinus Serif 與拉丁文字。
#import "/lib.typ": footnote-style

#set page(width: 10cm, height: auto, margin: 1cm)
#set text(font: "Libertinus Serif", size: 10pt)
#show: footnote-style.with(font: ("Libertinus Serif",), label-font: ("Libertinus Serif",))

#for n in (0, 98, 997) [#counter(footnote).update(n)Note#footnote[Aligned with the others.] ]
#counter(footnote).update(9998)
Note#footnote[Four digits widen the column.]

#set footnote(numbering: n => "*" * n)
#counter(footnote).update(0)
#for n in range(4) [Star#footnote[Star note.] ]
