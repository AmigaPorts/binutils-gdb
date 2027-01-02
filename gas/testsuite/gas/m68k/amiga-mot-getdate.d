#name: Motorola syntax: ASM-Pro %getdate and %gettime
#as: --amiga-compat=vasm
#objdump: -s
#target: m68k-*-amigaos*

.*: +file format amiga

Contents of section \.data:
 0000 [0-9a-f]{4}2d[0-9a-f]{2} [0-9a-f]{4}2d[0-9a-f]{2} [0-9a-f]{6}2d [0-9a-f]{4}2d[0-9a-f]{2} .*
 0010 [0-9a-f]{6}2d [0-9a-f]{4}2d[0-9a-f]{2} [0-9a-f]{6}2e [0-9a-f]{4}2e[0-9a-f]{2} .*
 0020 [0-9a-f]{6}3a [0-9a-f]{4}3a[0-9a-f]{2} [0-9a-f]{2}dead00 .*
