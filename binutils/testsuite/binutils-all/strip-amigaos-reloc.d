#PROG: strip
#strip: --strip-all
#readelf: -rW
#name: AmigaOS 4 strip preserves the section-relative addend

Relocation section '\.rela.text' at offset .* contains 1 entry:
.*
0+ +[0-9a-f]+ +R_PPC_ADDR32 +0+ +\.sbss \+ c
