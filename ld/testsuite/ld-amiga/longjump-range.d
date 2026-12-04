#name: Amiga long jump out of range
#source: longjump-range.s
#ld: -e _start
#error: .*longjump-range\.o\(\.text\+0x2\): branch to `\.text\.far' cannot reach a long jump at the end of its section
