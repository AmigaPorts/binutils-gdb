#source: morphos.s
#ld: -s --defsym __abox__=1
#readelf: -Wr -s
#name: MorphOS preserves loader relocations and the ABox marker

#...
.*R_PPC_ADDR16_HA.*\.data \+ 0
.*R_PPC_ADDR16_LO.*\.data \+ 0
#...
.*R_PPC_ADDR32.*\.data \+ 0
#...
.*ABS __abox__
#pass
