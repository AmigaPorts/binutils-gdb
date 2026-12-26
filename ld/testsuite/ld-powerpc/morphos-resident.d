#source: morphos.s
#as: --defsym BASEREL=1
#ld: -m morphos_baserel --datadata-reloc
#readelf: -x ddrelocs
#name: MorphOS resident table records data pointer at offset four

#...
.*00000001 00000004.*
#pass
