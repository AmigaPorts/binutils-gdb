	section	.text,code
	ifd	__VASM
	assert	__VASM=1,"vasm-68000"
	dc.w	__VASM
	mc68020
	assert	__VASM=$c7,"vasm-68020"
	dc.w	__VASM
	save
	mc68060
	assert	__VASM=$7f,"vasm-68060"
	dc.w	__VASM
	restore
	assert	__VASM=$c7,"vasm-restore"
	dc.w	__VASM
	opt	p=68030
	assert	__CPU=68030,"opt-cpu"
	assert	__VASM=$cf,"vasm-68030"
	dc.w	__VASM
	mc68000
	fpu	1
	assert	__VASM=$41,"vasm-fpu"
	dc.w	__VASM
	ifd	_PHXASS_
	fail	"phxass defined in vasm"
	endc
	ifd	__G2
	fail	"g2 defined in vasm"
	endc
	ifd	__LK
	fail	"lk defined in vasm"
	endc
	endc

	ifd	_PHXASS_
	assert	_PHXASS_=1,"phxass"
	dc.w	_PHXASS_
	ifd	__VASM
	fail	"vasm defined in phxass"
	endc
	ifd	__G2
	fail	"g2 defined in phxass"
	endc
	endc

	ifd	__G2
	assert	__G2=1,"g2"
	assert	__LK=3,"lk"
	dc.w	__G2,__LK
	ifd	__VASM
	fail	"vasm defined in devpac"
	endc
	ifd	_PHXASS_
	fail	"phxass defined in devpac"
	endc
	endc
