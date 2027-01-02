#nm: --extern-only
#name: MRI common sections
#as: -M

# Test MRI common sections.  A hunk object has an entry in each hunk that
# refers to the symbol.

0+08 C 00com2
#?0+08 C 00com2
0+08 C com1
#?0+08 C com1
