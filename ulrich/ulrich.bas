   10 REM ******************************
   20 REM *    #==================#    *
   30 REM *    # Ulrich the Brave #    *
   40 REM *    #==================#    *
   50 REM *                            *
   60 REM * a retro adventure game by: *
   70 REM *       Bruno Vignoli        *
   80 REM *                            *
   90 REM *       MIT 2023-2026        *
  100 REM *                            *
  110 REM ******************************
  120 :
  130 MODE 8:COLOUR 128+25:CLS:PRINT"Reading data..."
  140 REM ***** read verbs count *****
  150 RESTORE 1870:READ nbverb%
  160 :
  170 REM ***** read rooms descriptions count *****
  180 READ nbroom%:READ nbdescr%:DIM rd$(nbdescr%)
  190 :
  200 REM ***** read rooms connexions count *****
  210 READ nbdir%:DIM rc%(nbroom%,nbdir%)
  220 :
  230 REM ***** read objects rooms *****
  240 READ nbobj%:DIM obj%(nbobj%)
  250 :
  260 REM ***** fill data *****
  270 RESTORE 2140:FOR i%=1 TO nbroom%:READ a$:READ a$:READ a$:FOR j%=1 TO nbdir%:READ rc%(i%,j%):NEXT j%:NEXT i%
  280 RESTORE 2050:FOR i%=1 TO nbobj%:READ a$:READ a$:READ obj%(i%):READ a%:NEXT i%
  290 :
  300 REM ***** colors *****
  310 yellow1%=3:yellow2%=59:yellow3%=62:blue1%=16:blue2%=45:blue3%=31:white%=15
  320 :
  330 REM ***** image's vars *****
  340 cpt%=0:maxcmd%=1000:DIM imcmd maxcmd%:DIM imx maxcmd%:DIM imy maxcmd%:DIM imc maxcmd%
  350 :
  360 REM ======================
  370 REM ***** game start *****
  380 REM ======================
  390 room%=0:DIM ev$(2):msg$=""
  400 :
  410 REM ***** introduction *****
  420 VDU 26:CLS:VDU 23,1,0:VDU 23,0,&C0,0
  430 COLOUR yellow1%:PRINT TAB(12,2);"Ulrich The Brave"
  440 COLOUR blue1%:PRINT TAB(12,3);"================"
  450 GOSUB 2740
  460 COLOUR yellow2%:PRINT TAB(0,6);" Hello Ulrich,"
  470 PRINT TAB(0,8);" You have been recruited in the King's"
  480 PRINT TAB(0,10);" special forces, just because you are"
  490 PRINT TAB(0,12);" one of his more intelligent knights!"
  500 PRINT TAB(0,16);" You mission is to explore the dungeon"
  510 PRINT TAB(0,18);" of 'Scoundrel The Dark', a sorcerer"
  520 PRINT TAB(0,20);" with evil magic powers."
  530 PRINT TAB(0,24);" 'Kill him!', said the King, before"
  540 PRINT TAB(0,26);" you start to go...     [ENTER]"
  550 REPEAT:UNTIL INKEY(-74):REPEAT:UNTIL NOT INKEY(-74)
  560 FOR i%=255 TO 100 STEP -15
  570   SOUND 0,-15,i%,1:SOUND 1,-15,i%-50,1:SOUND 2,-15,i%-100,1:PROCdelay(1)
  580 NEXT i%
  590 GOSUB 2880
  600 REM * show the room *
  610 COLOUR 128+blue1%:CLS
  620 GOSUB 2910:PRINT TAB(0,24);msg$;:IF msg$<>"" THEN PRINT
  630 msg$="And now? What to do..."
  640 REM * interpreter *
  650 GOSUB 3040
  660 INPUT"";chc$
  670 :
  680 REM * trim spaces *
  690 REPEAT:IF LEFT$(chc$,1)=" " THEN chc$=MID$(chc$,2)
  700 UNTIL LEFT$(chc$,1)<>" "
  710 REPEAT:IF RIGHT$(chc$,1)=" " THEN chc$=MID$(chc$,1,LEN(chc$)-1)
  720 UNTIL RIGHT$(chc$,1)<>" "
  730 IF chc$="" THEN GOTO 640
  740 :
  750 REM * to upper case *
  760 a$="":FOR i%=1 TO LEN(chc$):b$=MID$(chc$,i%,1)
  770   IF b$>="a" AND b$<="z" THEN b$=CHR$(ASC(b$)-32)
  780   a$=a$+b$:NEXT i%:chc$=a$
  790 :
  800 REM explode input sentence
  810 FOR i%=1 TO 2:ev$(i%)="":NEXT i%
  820 ignore%=FALSE:j%=1:k%=0:FOR i%=1 TO LEN(chc$)
  830   IF ignore%=FALSE THEN a$=MID$(chc$,1,1):chc$=MID$(chc$,2)
  840   IF ignore%=FALSE AND a$<>" " AND k%>0 THEN k%=0:j%=j%+1:IF j%>2 THEN ignore%=TRUE
  850   IF ignore%=FALSE AND a$<>" " AND k%=0 THEN ev$(j%)=ev$(j%)+a$
  860   IF ignore%=FALSE AND a$=" " THEN k%=k%+1
  870 NEXT i%
  880 :
  890 REM * test verbs *
  900 RESTORE 1880:i%=1:REPEAT:READ verb$
  910   IF verb$=ev$(1) THEN GOTO 950
  920   i%=i%+1:UNTIL i%>nbverb%
  930 msg$="I don't understand!":GOTO 640
  940 :
  950 REM * verb found *
  960 IF i%<=10 THEN ON i% GOTO 1010,1010,1050,1050,1090,1090,1130,1130,1170,1170
  970 IF i%<=20 THEN ON i%-10 GOTO 1210,1210,1250,1250,1280,1320,1320,1380,1400,1460
  980 IF i%<=30 THEN ON i%-20 GOTO 1510,1560,1560,1630,1700,1770
  990 msg$="Sorry! You can't do that."
 1000 GOTO 640
 1010 REM * move north *
 1020 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1030 IF rc%(room%,1)<=0 THEN msg$="You can't go there!":GOTO 640
 1040 room%=rc%(room%,1):msg$="Ok!":GOSUB 3470:GOTO 600
 1050 REM * move south *
 1060 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1070 IF rc%(room%,2)<=0 THEN msg$="You can't go there!":GOTO 640
 1080 room%=rc%(room%,2):msg$="Ok!":GOSUB 3470:GOTO 600
 1090 REM * move east *
 1100 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1110 IF rc%(room%,3)<=0 THEN msg$="You can't go there!":GOTO 640
 1120 room%=rc%(room%,3):msg$="Ok!":GOSUB 3470:GOTO 600
 1130 REM * move west *
 1140 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1150 IF rc%(room%,4)<=0 THEN msg$="You can't go there!":GOTO 640
 1160 room%=rc%(room%,4):msg$="Ok!":GOSUB 3470:GOTO 600
 1170 REM * move up *
 1180 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1190 IF rc%(room%,5)<=0 THEN msg$="You can't go there!":GOTO 640
 1200 room%=rc%(room%,5):msg$="Ok!":GOSUB 3470:GOTO 600
 1210 REM * move down *
 1220 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1230 IF rc%(room%,6)<=0 THEN msg$="You can't go there!":GOTO 640
 1240 room%=rc%(room%,6):msg$="Ok!":GOSUB 3470:GOTO 600
 1250 REM * go *
 1260 ev$(1)=ev$(2):ev$(2)=""
 1270 GOTO 890
 1280 REM * help *
 1290 RESTORE 2540
 1300 FOR i%=1 TO room%:READ msg$:NEXT i%
 1310 GOTO 640
 1320 REM * inventory *
 1330 l$="":FOR i%=1 TO nbobj%
 1340   IF obj%(i%)=-1 THEN GOSUB 3090
 1350 NEXT i%:msg$=l$
 1360 IF l$<>"" THEN msg$="You have "+msg$+"." ELSE msg$="You have nothing."
 1370 GOTO 640
 1380 REM * look *
 1390 GOTO 600
 1400 REM * search *
 1410 o%=9:GOSUB 3140
 1420 IF ev$(2)=o$ AND obj%(o%)=0 THEN msg$="There are some on the ground.":obj%(o%)=room%:GOTO 640
 1430 IF ev$(2)=o$ AND obj%(o%)=room% THEN msg$="There are some on the ground.":GOTO 640
 1440 msg$="You find nothing interesting."
 1450 GOTO 640
 1460 REM * take *
 1470 IF ev$(2)="" THEN msg$="Take what?":GOTO 640
 1480 o$=ev$(2):GOSUB 3260
 1490 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3180:IF done%=1 THEN GOTO 600
 1500 GOTO 640
 1510 REM * drop *
 1520 IF ev$(2)="" THEN msg$="Drop what?":GOTO 640
 1530 o$=ev$(2):GOSUB 3260
 1540 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3370:IF done%=1 THEN GOTO 600
 1550 GOTO 640
 1560 REM * raise *
 1570 IF ev$(2)="" THEN msg$="Raise what?":GOTO 640
 1580 o%=8:GOSUB 3140
 1590 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1600 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3420:GOTO 600
 1610 msg$="Nothing happens."
 1620 GOTO 640
 1630 REM * check *
 1640 IF ev$(2)="" THEN msg$="Check what?":GOTO 640
 1650 o%=8:GOSUB 3140
 1660 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1670 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3420:GOTO 600
 1680 msg$="Nothing new."
 1690 GOTO 640
 1700 REM * eat *
 1710 IF ev$(2)="" THEN msg$="Eat what?":GOTO 640
 1720 o%=9:GOSUB 3140
 1730 IF ev$(2)=o$ AND obj%(o%)=-1 THEN msg$="They taste very good!":obj%(o%)=0:GOTO 640
 1740 IF ev$(2)=o$ THEN msg$="You don't have this in your bag!":GOTO 640
 1750 msg$="You can't eat that!"
 1760 GOTO 640
 1770 REM * feed *
 1780 IF ev$(2)="" THEN msg$="Who do you want to feed?":GOTO 640
 1790 o%=7:GOSUB 3140
 1800 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="It is not here!":GOTO 640
 1810 IF ev$(2)=o$ AND obj%(o%)=room% AND obj%(2)=-1 THEN msg$="You feed the dog. It eats and then goes to the north.":obj%(2)=0:obj%(o%)=11:GOTO 600
 1820 IF ev$(2)=o$ AND obj%(o%)=room% AND obj%(9)=-1 THEN msg$="The dog licks the chestnuts but leaves them aside.":GOTO 640
 1830 IF ev$(2)<>o$ THEN msg$="Not the moment for that!":GOTO 640
 1840 msg$="You do not have food!":GOTO 640
 1850 GOTO 640
 1860 REM ***** data *****
 1870 DATA 27,20,3,6,10 : REM nbverb, nbroom, nbdescr, nbdir, nbobj
 1880 DATA "N","NORTH"
 1890 DATA "S","SOUTH"
 1900 DATA "E","EAST"
 1910 DATA "W","WEST"
 1920 DATA "U","UP"
 1930 DATA "D","DOWN"
 1940 DATA "GO","MOVE"
 1950 DATA "HELP"
 1960 DATA "I","INVENTORY"
 1970 DATA "LOOK"
 1980 DATA "SEARCH"
 1990 DATA "TAKE"
 2000 DATA "DROP"
 2010 DATA "RAISE","LIFT"
 2020 DATA "CHECK"
 2030 DATA "EAT"
 2040 DATA "FEED"
 2041 DATA "GIVE"
 2050 DATA "SWORD","a sword",-1,1
 2060 DATA "MEAT","meat",-1,1
 2070 DATA "WATER","water",-1,1
 2080 DATA "CRUCIFIX","a crucifix",-1,1
 2090 DATA "LANTERN","a lantern",-1,1
 2100 DATA "LIGHTER","a lighter",-1,1
 2110 DATA "DOG","a dog",16,0
 2120 DATA "LEAVES","leaves",11,0
 2130 DATA "CHESTNUTS","chestnuts",0,1
 2131 DATA "CRUCIFIX","a crucifix",0,1
 2140 DATA "","",""
 2150 DATA 0,6,2,0,0,0
 2160 DATA "","",""
 2170 DATA 0,0,0,1,0,0
 2180 DATA "","",""
 2190 DATA 0,8,4,0,0,0
 2200 DATA "","",""
 2210 DATA 0,0,5,3,0,0
 2220 DATA "","",""
 2230 DATA 0,0,0,4,10,0
 2240 DATA "","",""
 2250 DATA 1,-11,7,0,0,0
 2260 DATA "","",""
 2270 DATA 0,0,-8,6,0,0
 2280 DATA "","",""
 2290 DATA 3,0,9,-7,0,0
 2300 DATA "","",""
 2310 DATA 0,-14,0,8,0,0
 2320 DATA "","",""
 2330 DATA 0,15,0,0,0,5
 2340 DATA "You are in front of a castle wall.","Some chestnut leaves litter the ground.","It smells the fennel and it is cold."
 2350 DATA -6,16,12,0,0,0
 2360 DATA "","",""
 2370 DATA 0,17,13,11,0,0
 2380 DATA "","",""
 2390 DATA 0,0,14,12,0,0
 2400 DATA "","",""
 2410 DATA -9,0,0,13,0,0
 2420 DATA "","",""
 2430 DATA 10,20,0,0,0,0
 2440 DATA "You are in a dark forest, invaded by","the smell of pines. You look around you,","but find nothing under the moon light."
 2450 DATA 11,0,17,0,0,0
 2460 DATA "You are in a scary forest. There is a","big carved rock on the floor, who looks","like a face with the mouth opened."
 2470 DATA 12,0,0,16,0,18
 2480 DATA "","",""
 2490 DATA 0,0,19,0,17,0
 2500 DATA "You are in a damp cave that smells of","sulfur. A witch stirs her concoction","with a wood stick."
 2510 DATA 0,0,0,18,0,0
 2520 DATA "","",""
 2530 DATA 15,0,0,0,0,0
 2540 DATA ""
 2550 DATA ""
 2560 DATA ""
 2570 DATA ""
 2580 DATA ""
 2590 DATA ""
 2600 DATA ""
 2610 DATA ""
 2620 DATA ""
 2630 DATA ""
 2640 DATA "Do you like chestnuts? You should..."
 2650 DATA ""
 2660 DATA ""
 2670 DATA ""
 2680 DATA ""
 2690 DATA ""
 2700 DATA ""
 2710 DATA ""
 2720 DATA ""
 2730 DATA ""
 2740 REM ***** special fx on the title *****
 2750 a$="Ulrich The Brave":FOR i%=1 TO LEN(a$)
 2760   COLOUR yellow2%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2770   COLOUR blue2%:PRINT TAB(11+i%,3);"=";
 2780   FOR t%=1 TO 800:NEXT t%
 2790   COLOUR yellow1%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2800   COLOUR blue1%:PRINT TAB(11+i%,3);"=";
 2810   SOUND 0,-15,i%-1,1
 2820   SOUND 1,-15,i%-1+50,1
 2830   SOUND 2,-15,i%-1+100,1
 2835	PROCdelay(1)
 2840 NEXT i%
 2850 COLOUR yellow3%:PRINT TAB(12,2);"Ulrich The Brave"
 2860 COLOUR blue1%:PRINT TAB(12,3);"================"
 2870 RETURN
 2880 REM ***** init game *****
 2890 room%=16
 2900 RETURN
 2910 REM ***** show room description *****
 2920 CLS:COLOUR blue3%:RESTORE 2140:FOR i%=1 TO room%:FOR j%=1 TO nbdescr%:READ rd$(j%):NEXT j%
 2930   FOR j%=1 TO nbdir%:READ a%:NEXT j%:NEXT i%:FOR j%=1 TO nbdescr%:PRINT TAB(0,j%-1);rd$(j%):NEXT j%
 2940 PRINT TAB(0,nbdescr%);"You can go:";:COLOUR white%
 2950 IF rc%(room%,1)>0 THEN PRINT"N";
 2960 IF rc%(room%,2)>0 THEN PRINT"S";
 2970 IF rc%(room%,3)>0 THEN PRINT"E";
 2980 IF rc%(room%,4)>0 THEN PRINT"W";
 2990 IF rc%(room%,5)>0 THEN PRINT"U";
 3000 IF rc%(room%,6)>0 THEN PRINT"D";
 3010 COLOUR blue3%:PRINT TAB(0,nbdescr%+1);"You see:";:COLOUR white%:GOSUB 3320:PRINT l$
 3020 GOSUB 3500
 3030 COLOUR blue3%:RETURN
 3040 REM * show msg$ & clear input area *
 3050 IF VPOS>26 THEN GCOL 0,blue1%:PLOT 4,0,24*8:PLOT 101,319,29*8:PRINT TAB(0,24);
 3060 PRINT msg$
 3070 RETURN
 3080 REM ***** add object to list *****
 3090 RESTORE 2050:FOR k%=1 TO i%
 3100   READ a$:READ b$:READ a%:READ b%
 3110 NEXT k%
 3120 IF l$<>"" THEN l$=l$+","+b$ ELSE l$=b$
 3130 RETURN
 3140 REM ***** find object text *****
 3150 RESTORE 2050:FOR i%=1 TO o%
 3160   READ o$:READ a$:READ a%:READ b%:NEXT i%
 3170 RETURN
 3180 REM ***** try to take *****
 3190 done%=0:IF obj%(o%)<>room% THEN msg$="It is not here!":RETURN
 3200 GOSUB 3230:IF ok%=0 THEN msg$="You can't take that!":RETURN
 3210 obj%(o%)=-1:msg$="You take it!":done%=1
 3220 RETURN
 3230 REM ***** can you take it ? *****
 3240 RESTORE 2050:FOR k%=1 TO o%:READ a$:READ a$:READ a%:READ ok%:NEXT k%
 3250 RETURN
 3260 REM ***** scan object's texts *****
 3270 RESTORE 2050:FOR o%=1 TO nbobj%
 3280   READ a$:READ b$:READ a%:READ b%
 3290   IF o$=a$ THEN r%=o%:o%=nbobj%+1:
 3300 NEXT o%:IF o$<>a$ THEN o%=0 ELSE o%=r%
 3310 RETURN
 3320 REM ***** list objects *****
 3330 l$="":FOR i%=1 TO nbobj%
 3340   IF obj%(i%)=room% THEN GOSUB 3080
 3350 NEXT i%:IF l$="" THEN l$="nothing special."
 3360 RETURN
 3370 REM ***** try to drop *****
 3380 done%=0:IF obj%(o%)<>-1 THEN msg$="You don't have that!":RETURN
 3390 GOSUB 3230:IF ok%=0 THEN msg$="You can't drop that!":RETURN
 3400 obj%(o%)=room%:msg$="You drop it!":done%=1
 3410 RETURN
 3420 REM ***** secret passage 1 *****
 3430 IF rc%(room%,1)<0 THEN rc%(11,1)=ABS(rc%(11,1)):rc%(6,2)=ABS(rc%(6,2)):msg$="You've found a secret passage!":RETURN
 3440 msg$="Nothing happens."
 3450 RETURN
 3460 REM ***** sound effects *****
 3470 REM * move *
 3480 FOR i%=1 TO 3:SOUND 0,-15,RND(10),1:SOUND 1,-15,RND(10)+5,1:SOUND 2,-15,RND(10)+10,1:PROCdelay(1):NEXT i%
 3490 RETURN
 3500 REM ***** load vectorial image *****
 3510 f$="images/"+STR$(room%)+".mng"
 3520 file=OPENIN f$
 3530 IF file=0 THEN PRINT TAB(0,8);"Image file missing !": CLOSE#file:RETURN
 3540 INPUT#file,cpt%
 3550 FOR i%=0 TO cpt%
 3560   INPUT#file,?(imcmd+i%),?(imc+i%),?(imx+i%),?(imy+i%)
 3570 NEXT i%:paper%=?(imc+0):GOSUB 3600
 3580 CLOSE#file
 3590 RETURN
 3600 REM ********** redraw image
 3605 VDU 26:GCOL 0,15:PLOT 4,79,59:PLOT 101,240,180
 3610 VDU 24,80;179;239;60;
 3620 FOR i%=0 TO cpt%
 3630   IF ?(imcmd+i%)=ASC("c") THEN GCOL 0,128+?(imc+i%):GCOL 0,?(imc+i%):PLOT 4,80,60:PLOT 101,239,179
 3640   IF ?(imcmd+i%)=ASC("m") THEN GCOL 0,?(imc+i%):PLOT 4,?(imx+i%),?(imy+i%)+50
 3650   IF ?(imcmd+i%)=ASC("p") THEN GCOL 0,?(imc+i%):PLOT 69,?(imx+i%),?(imy+i%)+50
 3660   IF ?(imcmd+i%)=ASC("l") THEN GOSUB 3730
 3670   IF ?(imcmd+i%)=ASC("f") THEN fc%=POINT(?(imx+i%),?(imy+i%)+50):GCOL 0,128+fc%:GCOL 0,?(imc+i%):PLOT 133,?(imx+i%),?(imy+i%)+50
 3680   IF ?(imcmd+i%)=ASC("t") THEN GOSUB 3760
 3690   IF ?(imcmd+i%)=ASC("r") THEN GOSUB 3790
 3700   IF ?(imcmd+i%)=ASC("d") THEN GOSUB 3820
 3710 NEXT i%:VDU 26
 3720 RETURN
 3730 REM draw line
 3740 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 5,?(imx+i%),?(imy+i%)+50
 3750 RETURN
 3760 REM draw triangle
 3770 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-2),?(imy+i%-2)+50:PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 85,?(imx+i%),?(imy+i%)+50
 3780 RETURN
 3790 REM draw rectangle
 3800 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 101,?(imx+i%),?(imy+i%)+50
 3810 RETURN
 3820 REM draw disc
 3830 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 157,?(imx+i%),?(imy+i%)+50
 3840 RETURN
 4000 DEF PROCdelay(D%)
 4010 LOCAL T%
 4020 T%=TIME
 4030 REPEAT
 4040 UNTIL TIME-T%>=D%
 4050 ENDPROC
