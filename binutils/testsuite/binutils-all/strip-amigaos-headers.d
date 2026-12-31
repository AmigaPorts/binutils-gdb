#PROG: strip
#source: strip-amigaos-reloc.s
#strip: --strip-section-headers
#error: .*--strip-section-headers is unsupported on .*
#name: AmigaOS 4 strip rejects removal of loader section headers
