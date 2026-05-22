" Vim syntax file
" Language: SuperBASIC
" Maintainer: Generated from SuperBasic.sublime-syntax

if exists("b:current_syntax")
  finish
endif

syntax case ignore

syntax match superbasicLineNumber "^\s*\d\+"

syntax region superbasicApostropheComment start="'" end="$" contains=superbasicTodo
syntax region superbasicRemComment start="\<rem\>" end="$" contains=superbasicTodo
syntax keyword superbasicTodo TODO FIXME XXX NOTE contained

syntax region superbasicString start=+"+ skip=+""+ end=+"+ contains=superbasicEscapedQuote
syntax match superbasicEscapedQuote +""+ contained

syntax match superbasicHex "\%(\k\|[$#]\)\@<!\$[0-9a-f]\+"
syntax match superbasicFloat "\%(\k\|[$#]\)\@<![-+]\?\%(\d\+\.\d*\|\.\d\+\)\%([eE][-+]\?\d\+\)\?"
syntax match superbasicInteger "\%(\k\|[$#]\)\@<![-+]\?\d\+\%([eE][-+]\?\d\+\)\?"

syntax match superbasicLabel "\%(^\s*\|:\)\zs\.[A-Z_][A-Z0-9_]*"

syntax match superbasicFunction "\<\%(abs\|alloc\|asc\|chr\$\|event\|frac\|get\|get\$\|getdate\$\|gettime\$\|hit\|inkey\|inkey\$\|int\|isval\|itemcount\|itemget\$\|joyb\|joyx\|joyy\|keydown\|left\$\|len\|max\|min\|mid\$\|not\|peek\|peekw\|peekl\|peekd\|playing\|rnd\|random\|right\$\|sgn\|spc\|str\$\|tile\|timer\|val\)\>\ze\s*("

syntax keyword superbasicControl if then else endif for to downto next repeat until while wend proc endproc local return gosub goto call end stop run xload xgo try assert let dim read data restore assemble
syntax keyword superbasicStorage load save verify bload bsave dir drive new list
syntax keyword superbasicIo print cprint input cursor cls
syntax keyword superbasicGraphics bitmap circle gfx image line palette plot rect sprite sprites text char tile tiles
syntax keyword superbasicHardware memcopy mdelta mouse poke pokew pokel poked sound option
syntax keyword superbasicSound ping zap shoot explode
syntax keyword superbasicModifier on off clear at from here by solid outline colour color draw rect poke image
syntax keyword superbasicBoolean true false

syntax keyword superbasicAssembly adc and asl bcc bcs beq bit bmi bne bpl bra brk bvc bvs clc cld cli clv cmp cpx cpy dea dec dex dey eor ina inc inx iny jmp jsr lda ldx ldy lsr nop ora pha php phx phy pla plp plx ply rol ror rti rts sbc sec sed sei sta stp stx sty stz tax tay trb tsb tsx txa txs tya wai
syntax match superbasicAssembly "\<\%(bbr[0-7]\|bbs[0-7]\|rmb[0-7]\|smb[0-7]\)\>"

syntax match superbasicOperator "<<\|>>\|<=\|>=\|<>\|[+\-*/\\%=<>&^|@!?]"
syntax match superbasicStatementSeparator ":"
syntax match superbasicSeparator "[(),;]"

syntax match superbasicIdentifier "\<[A-Z_][A-Z0-9_]*\%([$#]\|(\)\?"

highlight default link superbasicApostropheComment Comment
highlight default link superbasicRemComment Comment
highlight default link superbasicTodo Todo
highlight default link superbasicString String
highlight default link superbasicEscapedQuote SpecialChar
highlight default link superbasicLineNumber LineNr
highlight default link superbasicHex Number
highlight default link superbasicFloat Float
highlight default link superbasicInteger Number
highlight default link superbasicLabel Label
highlight default link superbasicFunction Function
highlight default link superbasicControl Statement
highlight default link superbasicStorage Keyword
highlight default link superbasicIo Keyword
highlight default link superbasicGraphics Keyword
highlight default link superbasicHardware Keyword
highlight default link superbasicSound Keyword
highlight default link superbasicModifier Constant
highlight default link superbasicBoolean Boolean
highlight default link superbasicAssembly Keyword
highlight default link superbasicOperator Operator
highlight default link superbasicStatementSeparator Delimiter
highlight default link superbasicSeparator Delimiter
highlight default link superbasicIdentifier Identifier

let b:current_syntax = "superbasic"
