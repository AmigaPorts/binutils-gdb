#name: Amiga references to a weak definition that ld does not pick
#source: weak-dup-a.s
#source: weak-dup-b.s
#ld: -e h
#objdump: -s -j .data
#target: m68k-*-amigaos*

# Both objects define a weak h in a plain .text, which ld links twice.
# Each object's pointer to h goes by name, so both point to the h that
# ld picks, the first one at 0, not to their own object's copy.

.*: +file format amiga

Contents of section .data:
 0000 00000000 00000000 +.*
