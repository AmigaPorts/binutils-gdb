#name: Amiga 16-bit pc-relative reference into another hunk, option for 32-bit ones
#ld: -e _start -amiga-pcrel32-reloc
#target: m68k-*-amigaos*
#error: .*\(\.text\): relocation "\.data\+0x0 \(type RELRELOC16\)" goes out of range
