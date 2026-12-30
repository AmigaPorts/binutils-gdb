#name: WarpOS rejects mixed floating-point calling conventions
#source: ../ld-powerpc/attr-gnu-4-2.s
#source: warpos-eh.s
#source: ../ld-powerpc/attr-gnu-4-1.s
#ld: -e _start
#error: .* uses hard float, .* uses soft float
#target: powerpc-*-warpos*
