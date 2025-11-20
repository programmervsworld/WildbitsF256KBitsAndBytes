cls 
vspace=28:hspace=33
dx=0:dy=0:dz=0:lmb=0:mmb=0:rmb=0
select1=0:select2=0
dim deck(52)
dim board(7,7)
isrunning=1
cls :printcenter("Loading Backgrounds!")
bload "background2.pal",$3000
loadpal($3000,1)
bload "background3.bin",$10000
bitmap on :bitmaplut(0,1)
cls :printcenter("Loading Sprites!")
bload "testdeck.bin",$30000
cls :gameloop()
end 
proc printdeck()
    print at 0,0"";
    for x=0 to 52:print deck(x)" ";:next 
    print 
    while dx=0
    wend
endproc 
proc shuffledeck()
    swapidx=0
    swapval=0
    for x=0 to 52
        swapidx=random(51)+1
        swapval=deck(swapidx)
        deck(swapidx)=deck(1)
        deck(1)=swapval
    next 
endproc 
proc dealtoboard()
    counter=1:idx=1
    for r=0 to 6
        for c=0 to counter
            board(r,c)=deck(idx)
            idx=idx+1
        next 
    counter=counter+1
    next 
endproc 
proc setup()
    for x=1 to 52:deck(x)=x:next 
    shuffledeck()
    dealtoboard()
    bitmaplut(0,1)
    sprites on 
    renderboard()
    renderpile()
endproc
proc renderboard()
    cardx=160
    cardy=185
    counter=6
    spritecounter=1
    sprite 0
    for r=6 downto 0
        cardx=160-(16*counter)
    for c=0 to counter
        isselected=board(r,c)&64
        cardno=board(r,c)&63
        if cardno>0
            sprite spritecounter image cardno to cardx,cardy
            spritecounter=spritecounter+1
        endif 
        cardx=cardx+hspace
    next 
    counter=counter-1
    cardy=cardy-vspace
    next 
endproc 
proc renderpile()
    sprite 52 image 52 to 145,220
    sprite 53 image 53 to 178,220
endproc 
proc removecard(cardno)
    for c=0 to 6
        for r=0 to 6
            if board(r,c)=cardno
                board(r,c)=0
            endif 
        next 
    next 
endproc 
proc gameloop()
    setup()
    tevent=0
    repeat 
        if event(tevent,2)
        update()
        updatemouse()
        endif 
    until isrunning=0
endproc 
proc update()
    rem "print at 60\2,80\2-2 random(255)"
    rem "rect solid 140,100 color random(255) to 200,140"
endproc 
proc checkhit()
    for r=6 downto 0
        for c=0 to 6
            card=board(r,c)&63
            hit=hit(card,0)
            if (card>0)&(hit>0)
                print card,
            endif 
        next 
    next 
endproc 
proc bitmaplut(bitmapno,lutno)
    if bitmapno>=0&bitmapno<3&lutno>=0&lutno<4
        add$="53504,53512,53520"
        value=val(itemget$(add$,bitmapno+1,","))
        current=?(value)
        poke value,(1|1<<lutno)
    else 
        print "bitmaplut must have a bitmap between 0-2 and a lut 0-3!"
    endif 
endproc 
proc loadpal(addr,lutno)
    lutaddr=$D000+(lutno*$400)
    poke 1,1
    for x=0 to 1023:?(lutaddr+x)=?(addr+x):next 
endproc 
proc cleanup()
    bitmap clear 10
    sprites off 
    cls 
endproc 
proc printcenter(msg$)
    xoffset=len(msg$)\2
    print at 30,(40-xoffset)msg$
endproc 
proc mouseon()
    poke $D6E0,1
    pokel $D6E4,0
    pokel $D6E2,0
endproc 
proc mouseoff()
    poke $D6E0,0
endproc 
proc updatemouse()
    cx=peekl($D6E2)
    cy=peekl($D6E4)
    mouse x,y,z,isx,isy,isz
    mdelta dx,dy,dz,lmb,mmb,rmb
    newx=cx+dx:newy=cy+dy
    if (newx>0)&(newx<320) then cx=newx
    if (newy>0)&(newy<240) then cy=newy
    sprite 0 to x,y
    ?$D6E2=cx
    ?$D6E4=cy
    print at 0,0x,y,z,isx,isy,isz
    if isx<0 then checkhit()
endproc 