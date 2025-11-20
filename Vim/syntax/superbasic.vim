if exists("b:current_syntax")
    finish
endif
" Define syntax groups here

syn case ignore

syntax keyword superbasicProcedure cls
syntax keyword superbasicStatement proc
syntax keyword superbasicStatement endproc 
syntax keyword superbasicConditional if
syntax keyword superbasicStatement then 
syntax keyword superbasicStatement endif 
syntax keyword superbasicStatement else 
syntax keyword superbasicStatement for 
syntax keyword superbasicStatement next
syntax keyword superbasicStatement repeat 
syntax keyword superbasicStatement until
syntax keyword superbasicStatement while
syntax keyword superbasicStatement wend 
syntax keyword superbasicStatement bload 
syntax keyword superbasicStatement dim
syntax keyword superbasicStatement sprite
syntax keyword superbasicStatement image
syntax keyword superbasicStatement bitmap 
syntax keyword superbasicStatement at
syntax keyword superbasicStatement print 
syntax keyword superbasicStatement mouse
syntax keyword superbasicStatement mdelta
syntax keyword superbasicStatement assert 
syntax keyword superbasicStatement to
syntax keyword superbasicStatement downto 
syntax keyword superbasicStatement bsave
syntax keyword superbasicStatement call 
syntax keyword superbasicStatement circle 
syntax keyword superbasicStatement rect 
syntax keyword superbasicStatement cprint
syntax keyword superbasicStatement cursor 
syntax keyword superbasicStatement end 
syntax keyword superbasicStatement false
syntax keyword superbasicStatement gfx 
syntax keyword superbasicStatement gosub 
syntax keyword superbasicStatement goto 
syntax keyword superbasicStatement input 
syntax keyword superbasicStatement let 
syntax keyword superbasicStatement line 
syntax keyword superbasicStatement local 
syntax keyword superbasicStatement memcopy 
syntax keyword superbasicStatement option 
syntax keyword superbasicStatement palette 
syntax keyword superbasicStatement plot 
syntax keyword superbasicStatement poke 
syntax keyword superbasicStatement pokew 
syntax keyword superbasicStatement pokel 
syntax keyword superbasicStatement poked 
syntax keyword superbasicStatement return 
syntax keyword superbasicStatement setdate 
syntax keyword superbasicStatement settime 
syntax keyword superbasicStatement sound 
syntax keyword superbasicStatement sprites
syntax keyword superbasicStatement stop
syntax keyword superbasicStatement text 
syntax keyword superbasicStatement tile 
syntax keyword superbasicStatement tiles 
syntax keyword superbasicStatement try 
syntax keyword superbasicStatement true 
syntax keyword superbasicStatement zap 
syntax keyword superbasicStatement ping 
syntax keyword superbasicStatement shoot
syntax keyword superbasicStatement explode 


syntax keyword superbasicProcedure dir
syntax keyword superbasicProcedure drive 
syntax keyword superbasicProcedure load 
syntax keyword superbasicProcedure save 
syntax keyword superbasicProcedure list 
syntax keyword superbasicProcedure new 
syntax keyword superbasicProcedure read 
syntax keyword superbasicProcedure data 
syntax keyword superbasicProcedure restore 
syntax keyword superbasicProcedure xload 
syntax keyword superbasicProcedure xgo 
syntax keyword superbasicProcedure run 
syntax keyword superbasicProcedure verify 

syntax keyword superbasicFunction abs
syntax keyword superbasicFunction alloc 
syntax keyword superbasicFunction asc 
syntax keyword superbasicFunction chr$ 
syntax keyword superbasicFunction event 
syntax keyword superbasicFunction frac 
syntax keyword superbasicFunction get 
syntax keyword superbasicFunction get$ 
syntax keyword superbasicFunction getdate 
syntax keyword superbasicFunction gettime 
syntax keyword superbasicFunction hit 
syntax keyword superbasicFunction inkey 
syntax keyword superbasicFunction inkey$ 
syntax keyword superbasicFunction int 
syntax keyword superbasicFunction isval 
syntax keyword superbasicFunction itemcount 
syntax keyword superbasicFunction itemget$ 
syntax keyword superbasicFunction joyb 
syntax keyword superbasicFunction joyx 
syntax keyword superbasicFunction joyy 
syntax keyword superbasicFunction keydown 
syntax keyword superbasicFunction left$ 
syntax keyword superbasicFunction len 
syntax keyword superbasicFunction max 
syntax keyword superbasicFunction min 
syntax keyword superbasicFunction mid$ 
syntax keyword superbasicFunction not 
syntax keyword superbasicFunction peek 
syntax keyword superbasicFunction peekl 
syntax keyword superbasicFunction peekw
syntax keyword superbasicFunction peekd 
syntax keyword superbasicFunction playing 
syntax keyword superbasicFunction rnd 
syntax keyword superbasicFunction random 
syntax keyword superbasicFunction right 
syntax keyword superbasicFunction sgn 
syntax keyword superbasicFunction spc 
syntax keyword superbasicFunction tile 
syntax keyword superbasicFunction timer 
syntax keyword superbasicFunction val 


syn match superbasicNumber "\<\d\+\>"
syn match superbasicNumber "\<\d\+\.\d*\>"

" String and Character constants
syn match superbasicSpecial contained "\\\d\d\d\|\\."
"syn region superbasicString start=+"+ skip=+\\\\\|\\"+ end=+"+ contains=superbasicSpecial
syn region superbasicString start='"' end='"' contains=superbasicSpecial
syn region superbasicString start="'" end="'" contains=superbasicSpecial

syn region superbasicComment start="REM" end="$" contains=superbasicTodo
syn region superbasicLineNumber start="^\s*\d" end="\s"
syn match superbasicTypeSpecifier "[a-zA-Z0-9][\$%]"ms=s+1
" Used with OPEN statement
syn match superbasicFilenumber "#\d\+"
syn match superbasicMathsOperator "[<>+\*^/\\=-]| NOT "
" syn match superbasicMathsOperator "-\|=\|[:<>+\*^/\\]\| AND \| OR "


hi link superbasicConditional Conditional
hi link superbasicStatement Statement
hi link superbasicProcedure Statement
hi link superbasicFunction Identifier 
hi link superbasicNumber Number
hi link superbasicSpecial Special
hi link superbasicComment Comment
hi link superbasicString String
hi link superbasicLineNumber Comment
hi link superbasicTypeSpecifier Type
hi link superbasicFileNumber superBasicTypeSpecifier
hi superbasicMathsOperator term=bold cterm=bold gui=bold

let b:current_syntax = "superbasic"
