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
  150 RESTORE 2010:READ nbverb%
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
  270 RESTORE 2290:FOR i%=1 TO nbroom%:READ a$:READ a$:READ a$:FOR j%=1 TO nbdir%:READ rc%(i%,j%):NEXT j%:NEXT i%
  280 RESTORE 2200:FOR i%=1 TO nbobj%:READ a$:READ a$:READ obj%(i%):READ a%:NEXT i%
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
  450 GOSUB 2890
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
  590 GOSUB 3040
  600 REM * show the room *
  610 COLOUR 128+blue1%:CLS
  620 GOSUB 3070:PRINT TAB(0,24);msg$;:IF msg$<>"" THEN PRINT
  630 msg$="And now? What to do..."
  640 REM * interpreter *
  650 GOSUB 3200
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
  900 RESTORE 2020:i%=1:REPEAT:READ verb$
  910   IF verb$=ev$(1) THEN GOTO 950
  920   i%=i%+1:UNTIL i%>nbverb%
  930 msg$="I don't understand!":GOTO 640
  940 :
  950 REM * verb found *
  960 IF i%<=10 THEN ON i% GOTO 1010,1010,1050,1050,1090,1090,1130,1130,1170,1170
  970 IF i%<=20 THEN ON i%-10 GOTO 1210,1210,1250,1250,1280,1320,1320,1380,1460,1520
  980 IF i%<=30 THEN ON i%-20 GOTO 1570,1620,1620,1690,1760,1830,1920
  990 msg$="Sorry! You can't do that."
 1000 GOTO 640
 1010 REM * move north *
 1020 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1030 IF rc%(room%,1)<=0 THEN msg$="You can't go there!":GOTO 640
 1040 room%=rc%(room%,1):msg$="Ok!":GOSUB 3630:GOTO 600
 1050 REM * move south *
 1060 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1070 IF rc%(room%,2)<=0 THEN msg$="You can't go there!":GOTO 640
 1080 room%=rc%(room%,2):msg$="Ok!":GOSUB 3630:GOTO 600
 1090 REM * move east *
 1100 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1110 IF rc%(room%,3)<=0 THEN msg$="You can't go there!":GOTO 640
 1120 room%=rc%(room%,3):msg$="Ok!":GOSUB 3630:GOTO 600
 1130 REM * move west *
 1140 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1150 IF rc%(room%,4)<=0 THEN msg$="You can't go there!":GOTO 640
 1160 room%=rc%(room%,4):msg$="Ok!":GOSUB 3630:GOTO 600
 1170 REM * move up *
 1180 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1190 IF rc%(room%,5)<=0 THEN msg$="You can't go there!":GOTO 640
 1200 room%=rc%(room%,5):msg$="Ok!":GOSUB 3630:GOTO 600
 1210 REM * move down *
 1220 IF ev$(2)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1230 IF rc%(room%,6)<=0 THEN msg$="You can't go there!":GOTO 640
 1240 room%=rc%(room%,6):msg$="Ok!":GOSUB 3630:GOTO 600
 1250 REM * go *
 1260 ev$(1)=ev$(2):ev$(2)=""
 1270 GOTO 890
 1280 REM * help *
 1290 RESTORE 2690
 1300 FOR i%=1 TO room%:READ msg$:NEXT i%
 1310 GOTO 640
 1320 REM * inventory *
 1330 l$="":FOR i%=1 TO nbobj%
 1340   IF obj%(i%)=-1 THEN GOSUB 3250
 1350 NEXT i%:msg$=l$
 1360 IF l$<>"" THEN msg$="You have "+msg$+"." ELSE msg$="You have nothing."
 1370 GOTO 640
 1380 REM * look *
 1390 IF ev$(2)="" THEN msg$="Look what?":GOTO 640
 1400 o%=7:GOSUB 3300
 1410 IF ev$(2)=o$ AND obj%(o%)=11 AND room%=11 THEN msg$="The dog smells something in the leaves.":GOTO 640
 1420 IF ev$(2)=o$ AND obj%(o%)=16 AND room%=16 THEN msg$="It seems that this dog is hungry.":GOTO 640
 1430 IF ev$(2)=o$ THEN msg$="It is not here!":GOTO 640
 1440 msg$="It is not here!"
 1450 GOTO 640
 1460 REM * search *
 1470 o%=9:GOSUB 3300
 1480 IF ev$(2)=o$ AND obj%(o%)=0 THEN msg$="There are some on the ground.":obj%(o%)=room%:GOTO 600
 1490 IF ev$(2)=o$ AND obj%(o%)=room% THEN msg$="There are some on the ground.":GOTO 640
 1500 msg$="You find nothing interesting."
 1510 GOTO 640
 1520 REM * take *
 1530 IF ev$(2)="" THEN msg$="Take what?":GOTO 640
 1540 o$=ev$(2):GOSUB 3420
 1550 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3340:IF done%=1 THEN GOTO 600
 1560 GOTO 640
 1570 REM * drop *
 1580 IF ev$(2)="" THEN msg$="Drop what?":GOTO 640
 1590 o$=ev$(2):GOSUB 3420
 1600 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3530:IF done%=1 THEN GOTO 600
 1610 GOTO 640
 1620 REM * raise *
 1630 IF ev$(2)="" THEN msg$="Raise what?":GOTO 640
 1640 o%=8:GOSUB 3300
 1650 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1660 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3580:GOTO 600
 1670 msg$="Nothing happens."
 1680 GOTO 640
 1690 REM * check *
 1700 IF ev$(2)="" THEN msg$="Check what?":GOTO 640
 1710 o%=8:GOSUB 3300
 1720 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1730 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3580:GOTO 600
 1740 msg$="Nothing new."
 1750 GOTO 640
 1760 REM * eat *
 1770 IF ev$(2)="" THEN msg$="Eat what?":GOTO 640
 1780 o%=9:GOSUB 3300
 1790 IF ev$(2)=o$ AND obj%(o%)=-1 THEN msg$="They taste very good!":obj%(o%)=0:GOTO 640
 1800 IF ev$(2)=o$ THEN msg$="You don't have this in your bag!":GOTO 640
 1810 msg$="You can't eat that!"
 1820 GOTO 640
 1830 REM * feed *
 1840 IF ev$(2)="" THEN msg$="Who do you want to feed?":GOTO 640
 1850 o%=7:GOSUB 3300
 1860 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="It is not here!":GOTO 640
 1870 IF ev$(2)=o$ AND obj%(o%)=room% AND obj%(2)=-1 THEN msg$="You feed the dog. It eats and then goes to the north.":obj%(2)=0:obj%(o%)=11:GOTO 600
 1880 IF ev$(2)=o$ AND obj%(o%)=room% AND obj%(9)=-1 THEN msg$="The dog licks the chestnuts but leaves them aside.":GOTO 640
 1890 IF ev$(2)<>o$ THEN msg$="Not the moment for that!":GOTO 640
 1900 msg$="You do not have food!":GOTO 640
 1910 GOTO 640
 1920 REM * give *
 1930 IF ev$(2)="" THEN msg$="What do you want to give?":GOTO 640
 1940 o%=9:GOSUB 3300
 1950 IF ev$(2)=o$ AND obj%(o%)<>-1 THEN msg$="You do not have that!":GOTO 640
 1960 IF ev$(2)=o$ AND obj%(o%)=-1 AND room%<>19 THEN msg$="Nothing to do with that!":GOTO 640
 1970 IF ev$(2)=o$ AND obj%(o%)=-1 AND room%=19 THEN msg$="You give chestnuts to the witch. She    gives you a crucifix.":obj%(o%)=0:obj%(4)=-1:GOTO 600
 1980 IF ev$(2)<>o$ THEN msg$="Nothing to do with that!":GOTO 640
 1990 GOTO 640 
 2000 REM ***** data *****
 2010 DATA 27,20,3,6,9 : REM nbverb, nbroom, nbdescr, nbdir, nbobj
 2020 DATA "N","NORTH"
 2030 DATA "S","SOUTH"
 2040 DATA "E","EAST"
 2050 DATA "W","WEST"
 2060 DATA "U","UP"
 2070 DATA "D","DOWN"
 2080 DATA "GO","MOVE"
 2090 DATA "HELP"
 2100 DATA "I","INVENTORY"
 2110 DATA "LOOK"
 2120 DATA "SEARCH"
 2130 DATA "TAKE"
 2140 DATA "DROP"
 2150 DATA "RAISE","LIFT"
 2160 DATA "CHECK"
 2170 DATA "EAT"
 2180 DATA "FEED"
 2190 DATA "GIVE"
 2200 DATA "SWORD","a sword",-1,1
 2210 DATA "MEAT","meat",-1,1
 2220 DATA "WATER","water",-1,1
 2230 DATA "CRUCIFIX","a crucifix",0,1
 2240 DATA "LANTERN","a lantern",-1,1
 2250 DATA "LIGHTER","a lighter",-1,1
 2260 DATA "DOG","a dog",16,0
 2270 DATA "LEAVES","leaves",11,0
 2280 DATA "CHESTNUTS","chestnuts",0,1
 2290 DATA "","",""
 2300 DATA 0,6,2,0,0,0
 2310 DATA "","",""
 2320 DATA 0,0,0,1,0,0
 2330 DATA "","",""
 2340 DATA 0,8,4,0,0,0
 2350 DATA "","",""
 2360 DATA 0,0,5,3,0,0
 2370 DATA "","",""
 2380 DATA 0,0,0,4,10,0
 2390 DATA "","",""
 2400 DATA 1,-11,7,0,0,0
 2410 DATA "","",""
 2420 DATA 0,0,-8,6,0,0
 2430 DATA "","",""
 2440 DATA 3,0,9,-7,0,0
 2450 DATA "","",""
 2460 DATA 0,-14,0,8,0,0
 2470 DATA "","",""
 2480 DATA 0,15,0,0,0,5
 2490 DATA "You are in front of a castle wall.","Some chestnut leaves litter the ground.","It smells the fennel and it is cold."
 2500 DATA -6,16,12,0,0,0
 2510 DATA "","",""
 2520 DATA 0,17,13,11,0,0
 2530 DATA "","",""
 2540 DATA 0,0,14,12,0,0
 2550 DATA "","",""
 2560 DATA -9,0,0,13,0,0
 2570 DATA "","",""
 2580 DATA 10,20,0,0,0,0
 2590 DATA "You are in a dark forest, invaded by","the smell of pines. You look around you,","but find nothing under the moon light."
 2600 DATA 11,0,17,0,0,0
 2610 DATA "You are in a scary forest. There is a","big carved rock on the floor, who looks","like a face with the mouth opened."
 2620 DATA 12,0,0,16,0,18
 2630 DATA "","",""
 2640 DATA 0,0,19,0,17,0
 2650 DATA "You are in a damp cave that smells of","sulfur. A witch stirs her concoction","with a wood stick."
 2660 DATA 0,0,0,18,0,0
 2670 DATA "","",""
 2680 DATA 15,0,0,0,0,0
 2690 DATA ""
 2700 DATA ""
 2710 DATA ""
 2720 DATA ""
 2730 DATA ""
 2740 DATA ""
 2750 DATA ""
 2760 DATA ""
 2770 DATA ""
 2780 DATA ""
 2790 DATA "Do you like chestnuts? You should..."
 2800 DATA ""
 2810 DATA ""
 2820 DATA ""
 2830 DATA ""
 2840 DATA ""
 2850 DATA ""
 2860 DATA ""
 2870 DATA ""
 2880 DATA ""
 2890 REM ***** special fx on the title *****
 2900 a$="Ulrich The Brave":FOR i%=1 TO LEN(a$)
 2910   COLOUR yellow2%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2920   COLOUR blue2%:PRINT TAB(11+i%,3);"=";
 2930   FOR t%=1 TO 800:NEXT t%
 2940   COLOUR yellow1%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2950   COLOUR blue1%:PRINT TAB(11+i%,3);"=";
 2960   SOUND 0,-15,i%-1,1
 2970   SOUND 1,-15,i%-1+50,1
 2980   SOUND 2,-15,i%-1+100,1
 2990   PROCdelay(1)
 3000 NEXT i%
 3010 COLOUR yellow3%:PRINT TAB(12,2);"Ulrich The Brave"
 3020 COLOUR blue1%:PRINT TAB(12,3);"================"
 3030 RETURN
 3040 REM ***** init game *****
 3050 room%=16
 3060 RETURN
 3070 REM ***** show room description *****
 3080 CLS:COLOUR blue3%:RESTORE 2290:FOR i%=1 TO room%:FOR j%=1 TO nbdescr%:READ rd$(j%):NEXT j%
 3090   FOR j%=1 TO nbdir%:READ a%:NEXT j%:NEXT i%:FOR j%=1 TO nbdescr%:PRINT TAB(0,j%-1);rd$(j%):NEXT j%
 3100 PRINT TAB(0,nbdescr%);"You can go:";:COLOUR white%
 3110 IF rc%(room%,1)>0 THEN PRINT"N";
 3120 IF rc%(room%,2)>0 THEN PRINT"S";
 3130 IF rc%(room%,3)>0 THEN PRINT"E";
 3140 IF rc%(room%,4)>0 THEN PRINT"W";
 3150 IF rc%(room%,5)>0 THEN PRINT"U";
 3160 IF rc%(room%,6)>0 THEN PRINT"D";
 3170 COLOUR blue3%:PRINT TAB(0,nbdescr%+1);"You see:";:COLOUR white%:GOSUB 3480:PRINT l$
 3180 GOSUB 3660
 3190 COLOUR blue3%:RETURN
 3200 REM * show msg$ & clear input area *
 3210 IF VPOS>26 THEN GCOL 0,blue1%:PLOT 4,0,24*8:PLOT 101,319,29*8:PRINT TAB(0,24);
 3220 PRINT msg$
 3230 RETURN
 3240 REM ***** add object to list *****
 3250 RESTORE 2200:FOR k%=1 TO i%
 3260   READ a$:READ b$:READ a%:READ b%
 3270 NEXT k%
 3280 IF l$<>"" THEN l$=l$+","+b$ ELSE l$=b$
 3290 RETURN
 3300 REM ***** find object text *****
 3310 RESTORE 2200:FOR i%=1 TO o%
 3320   READ o$:READ a$:READ a%:READ b%:NEXT i%
 3330 RETURN
 3340 REM ***** try to take *****
 3350 done%=0:IF obj%(o%)<>room% THEN msg$="Not here!":RETURN
 3360 GOSUB 3390:IF ok%=0 THEN msg$="You can't take that!":RETURN
 3370 obj%(o%)=-1:msg$="You take that!":done%=1
 3380 RETURN
 3390 REM ***** can you take it ? *****
 3400 RESTORE 2200:FOR k%=1 TO o%:READ a$:READ a$:READ a%:READ ok%:NEXT k%
 3410 RETURN
 3420 REM ***** scan object's texts *****
 3430 RESTORE 2200:FOR o%=1 TO nbobj%
 3440   READ a$:READ b$:READ a%:READ b%
 3450   IF o$=a$ THEN r%=o%:o%=nbobj%+1:
 3460 NEXT o%:IF o$<>a$ THEN o%=0 ELSE o%=r%
 3470 RETURN
 3480 REM ***** list objects *****
 3490 l$="":FOR i%=1 TO nbobj%
 3500   IF obj%(i%)=room% THEN GOSUB 3240
 3510 NEXT i%:IF l$="" THEN l$="nothing special."
 3520 RETURN
 3530 REM ***** try to drop *****
 3540 done%=0:IF obj%(o%)<>-1 THEN msg$="You don't have that!":RETURN
 3550 GOSUB 3390:IF ok%=0 THEN msg$="You can't drop that!":RETURN
 3560 obj%(o%)=room%:msg$="You drop it!":done%=1
 3570 RETURN
 3580 REM ***** secret passage 1 *****
 3590 IF rc%(room%,1)<0 THEN rc%(11,1)=ABS(rc%(11,1)):rc%(6,2)=ABS(rc%(6,2)):msg$="You've found a secret passage!":RETURN
 3600 msg$="Nothing happens."
 3610 RETURN
 3620 REM ***** sound effects *****
 3630 REM * move *
 3640 FOR i%=1 TO 3:SOUND 0,-15,RND(10),1:SOUND 1,-15,RND(10)+5,1:SOUND 2,-15,RND(10)+10,1:PROCdelay(1):NEXT i%
 3650 RETURN
 3660 REM ***** load vectorial image *****
 3670 f$="images/"+STR$(room%)+".mng"
 3680 file=OPENIN f$
 3690 IF file=0 THEN PRINT TAB(0,8);"Image file missing !": CLOSE#file:RETURN
 3700 INPUT#file,cpt%
 3710 FOR i%=0 TO cpt%
 3720   INPUT#file,?(imcmd+i%),?(imc+i%),?(imx+i%),?(imy+i%)
 3730 NEXT i%:paper%=?(imc+0):GOSUB 3760
 3740 CLOSE#file
 3750 RETURN
 3760 REM ********** redraw image
 3770 VDU 26:GCOL 0,15:PLOT 4,79,59:PLOT 101,240,180
 3780 VDU 24,80;179;239;60;
 3790 FOR i%=0 TO cpt%
 3800   IF ?(imcmd+i%)=ASC("c") THEN GCOL 0,128+?(imc+i%):GCOL 0,?(imc+i%):PLOT 4,80,60:PLOT 101,239,179
 3810   IF ?(imcmd+i%)=ASC("m") THEN GCOL 0,?(imc+i%):PLOT 4,?(imx+i%),?(imy+i%)+50
 3820   IF ?(imcmd+i%)=ASC("p") THEN GCOL 0,?(imc+i%):PLOT 69,?(imx+i%),?(imy+i%)+50
 3830   IF ?(imcmd+i%)=ASC("l") THEN GOSUB 3900
 3840   IF ?(imcmd+i%)=ASC("f") THEN fc%=POINT(?(imx+i%),?(imy+i%)+50):GCOL 0,128+fc%:GCOL 0,?(imc+i%):PLOT 133,?(imx+i%),?(imy+i%)+50
 3850   IF ?(imcmd+i%)=ASC("t") THEN GOSUB 3930
 3860   IF ?(imcmd+i%)=ASC("r") THEN GOSUB 3960
 3870   IF ?(imcmd+i%)=ASC("d") THEN GOSUB 3990
 3880 NEXT i%:VDU 26
 3890 RETURN
 3900 REM draw line
 3910 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 5,?(imx+i%),?(imy+i%)+50
 3920 RETURN
 3930 REM draw triangle
 3940 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-2),?(imy+i%-2)+50:PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 85,?(imx+i%),?(imy+i%)+50
 3950 RETURN
 3960 REM draw rectangle
 3970 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 101,?(imx+i%),?(imy+i%)+50
 3980 RETURN
 3990 REM draw disc
 4000 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 157,?(imx+i%),?(imy+i%)+50
 4010 RETURN
 4020 DEF PROCdelay(D%)
 4030 LOCAL T%
 4040 T%=TIME
 4050 REPEAT
 4060 UNTIL TIME-T%>=D%
 4070 ENDPROC
