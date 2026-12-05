#name: Amiga lea out of range gets no long jump
#source: longjump-lea.s
#as: -m68000
#ld: -e _start
#error: .*\(\.text\+0x2\): relocation truncated to fit: RELRELOC16 against `\.text\.tbl'
