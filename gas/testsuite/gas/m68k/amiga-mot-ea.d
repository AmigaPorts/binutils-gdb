#as: --amiga-compat=vasm -m68020
#objdump: -d -m m68k:68020
#name: Motorola syntax: movep (An) and 68020 EA ordering

.*: +file format .*

Disassembly of section \.text:

0+ <.*>:
 +0:	0188 0000 +	movepw %d0,%a0@\(0\)
 +4:	0148 0000 +	movepl %a0@\(0\),%d0
 +8:	078d 0000 +	movepw %d3,%a5@\(0\)
 +c:	2035 b526 0008 	movel %a5@\(8\)@\(10,%a3:w:4\),%d0
 +12:	0010 
 +14:	2035 b526 0008 	movel %a5@\(8\)@\(10,%a3:w:4\),%d0
 +1a:	0010 
 +1c:	2035 b526 0008 	movel %a5@\(8\)@\(10,%a3:w:4\),%d0
 +22:	0010 
 +24:	2035 b522 0008 	movel %a5@\(8,%a3:w:4\)@\(10\),%d0
 +2a:	0010 
 +2c:	2035 0162 0008 	movel %a5@\(8\)@\(10\),%d0
 +32:	0010 
 +34:	2035 0152 0010 	movel %a5@\(0\)@\(10\),%d0
 +3a:	2035 b516 0010 	movel %a5@\(0\)@\(10,%a3:w:4\),%d0
 +40:	2035 b512 0010 	movel %a5@\(0,%a3:w:4\)@\(10\),%d0

0+46 <label>:
 +46:	2032 2130 0000 	movel %a2@\(46,%d2:w\),%d0
 +4c:	0046 
 +4e:	2032 2130 0000 	movel %a2@\(46,%d2:w\),%d0
 +54:	0046 
 +56:	203b a0ee +	movel %pc@\(46 <label>,%a2:w\),%d0
#pass
