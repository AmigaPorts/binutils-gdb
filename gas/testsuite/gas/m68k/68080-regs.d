#name: 68080 registers e0 to e23
#as: -m68080
#objdump: -d -m m68k:68080

.*: +file format .*

Disassembly of section \.text:

0+ <\.text>:
 *0:	7104 *	\.short 0x7104
 *2:	2401 *	movel %d1,%d2
 *4:	7101 *	\.short 0x7101
 *6:	2401 *	movel %d1,%d2
 *8:	710b *	\.short 0x710b
 *a:	2201 *	movel %d1,%d1
 *c:	7108 *	\.short 0x7108
 *e:	2202 *	movel %d2,%d1
 *10:	710c *	\.short 0x710c
 *12:	2080 *	movel %d0,%a0@
 *14:	7103 *	\.short 0x7103
 *16:	2e10 *	movel %a0@,%d7
 *18:	7181 *	\.short 0x7181
 *1a:	0681 0000 0005 *	addil #5,%d1
 *20:	7102 *	\.short 0x7102
 *22:	b183 *	eorl %d0,%d3
 *24:	7105 *	\.short 0x7105
 *26:	4841 *	swap %d1
 *28:	710a *	\.short 0x710a
 *2a:	4281 *	clrl %d1
 *2c:	7145 *	\.short 0x7145
 *2e:	ecc1 0083 *	bfclr %d1,2,3
 *32:	7102 *	\.short 0x7102
 *34:	07c4 *	bset %d3,%d4
 *36:	7105 *	\.short 0x7105
 *38:	51c9 fffc *	dbf %d1,0x36
 *3c:	7101 *	\.short 0x7101
 *3e:	223a 0028 *	movel %pc@\(0x68\),%d1
 *42:	7188 *	\.short 0x7188
 *44:	23c1 0000 (0068|0000) *	movel %d1,[^,]*
 *4a:	7141 *	\.short 0x7141
 *4c:	d2bb 081a *	addl %pc@\(0x68,%d0:l\),%d1
 *50:	71c1 *	\.short 0x71c1
 *52:	2230 1937 0001 *	movel %a0@\(186a0\)@\(30d40,%d1:l\),%d1
 *58:	86a0 0003 0d40 *
 *5e:	7148 *	\.short 0x7148
 *60:	23fb 1806 0000 *	movel %pc@\([^,]*,%d1:l\),[^,]*
 *66:	(0068|0000) *
#pass
