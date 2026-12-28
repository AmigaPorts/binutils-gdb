#PROG: strip
#strip: --strip-all
#readelf: -rW
#name: strip preserves a relocation against a common symbol

Relocation section '\.rela.text' at offset .* contains 1 entry:
.*
0+ +[0-9a-f]+ +R_PPC_ADDR32 +0+8 +shared \+ 4
