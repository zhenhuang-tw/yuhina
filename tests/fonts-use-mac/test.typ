/// [input: USE_MAC=1]
// USE_MAC：只用 macOS 字型，加上 Typst 內建的 Libertinus Serif。楷體找不到時改用 Songti TC。
#import "/lib.typ": font-fsong, font-hei, font-kai, font-song, font-yuan

#assert.eq(font-song, ("Times New Roman", "Songti TC", "Libertinus Serif"))
#assert.eq(font-hei, ("Arial", "Heiti TC"))
#assert.eq(font-kai, ("Times New Roman", "BiauKaiTC", "Libertinus Serif", "Songti TC"))
#assert.eq(font-yuan, ("TaiwanPearl", "Arial", "Heiti TC"))
#assert.eq(font-fsong.slice(1), font-song)
