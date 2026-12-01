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
  150 RESTORE 1840:READ nbverb%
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
  270 RESTORE 2090:FOR i%=1 TO nbroom%:READ a$:READ a$:READ a$:FOR j%=1 TO nbdir%:READ rc%(i%,j%):NEXT j%:NEXT i%
  280 RESTORE 2010:FOR i%=1 TO nbobj%:READ a$:READ a$:READ obj%(i%):READ a%:NEXT i%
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
  390 room%=0:DIM ev$(5):msg$=""
  400 :
  410 REM ***** introduction *****
  420 VDU 26:CLS:VDU 23,1,0:VDU 23,0,&C0,0
  430 COLOUR yellow1%:PRINT TAB(12,2);"Ulrich The Brave"
  440 COLOUR blue1%:PRINT TAB(12,3);"================"
  450 GOSUB 2690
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
  570   SOUND 0,-15,i%,0:SOUND 1,-15,i%-50,0:SOUND 2,-15,i%-100,0
  580 NEXT i%
  590 GOSUB 2830
  600 REM * show the room *
  610 COLOUR 128+blue1%:CLS
  620 GOSUB 2860:PRINT TAB(0,24);msg$;:IF msg$<>"" THEN PRINT
  630 msg$="And now? What to do..."
  640 REM * interpreter *
  650 GOSUB 2990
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
  810 FOR i%=1 TO 5:ev$(i%)="":NEXT i%
  820 ignore%=FALSE:j%=1:k%=0:FOR i%=1 TO LEN(chc$)
  830   IF ignore%=FALSE THEN a$=MID$(chc$,1,1):chc$=MID$(chc$,2)
  840   IF ignore%=FALSE AND a$<>" " AND k%>0 THEN k%=0:j%=j%+1:IF j%>5 THEN ignore%=TRUE
  850   IF ignore%=FALSE AND a$<>" " AND k%=0 THEN ev$(j%)=ev$(j%)+a$
  860   IF ignore%=FALSE AND a$=" " THEN k%=k%+1
  870 NEXT i%
  880 :
  890 REM * test verbs *
  900 RESTORE 1850:i%=1:REPEAT:READ verb$
  910   IF verb$=ev$(1) THEN GOTO 950
  920   i%=i%+1:UNTIL i%>nbverb%
  930 msg$="I don't understand!":GOTO 640
  940 :
  950 REM * verb found *
  960 IF i%<=10 THEN ON i% GOTO 1010,1010,1050,1050,1090,1090,1130,1130,1170,1170
  970 IF i%<=20 THEN ON i%-10 GOTO 1210,1210,1250,1250,1280,1320,1320,1380,1400,1470
  980 IF i%<=30 THEN ON i%-20 GOTO 1530,1590,1590,1670,1750,,,0,0,0
  990 msg$="Sorry! You can't do that."
 1000 GOTO 640
 1010 REM * move north *
 1020 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1030 IF rc%(room%,1)<=0 THEN msg$="You can't go there!":GOTO 640
 1040 room%=rc%(room%,1):msg$="Ok!":GOSUB 3420:GOTO 600
 1050 REM * move south *
 1060 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1070 IF rc%(room%,2)<=0 THEN msg$="You can't go there!":GOTO 640
 1080 room%=rc%(room%,2):msg$="Ok!":GOSUB 3420:GOTO 600
 1090 REM * move east *
 1100 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1110 IF rc%(room%,3)<=0 THEN msg$="You can't go there!":GOTO 640
 1120 room%=rc%(room%,3):msg$="Ok!":GOSUB 3420:GOTO 600
 1130 REM * move west *
 1140 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1150 IF rc%(room%,4)<=0 THEN msg$="You can't go there!":GOTO 640
 1160 room%=rc%(room%,4):msg$="Ok!":GOSUB 3420:GOTO 600
 1170 REM * move up *
 1180 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1190 IF rc%(room%,5)<=0 THEN msg$="You can't go there!":GOTO 640
 1200 room%=rc%(room%,5):msg$="Ok!":GOSUB 3420:GOTO 600
 1210 REM * move down *
 1220 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 640
 1230 IF rc%(room%,6)<=0 THEN msg$="You can't go there!":GOTO 640
 1240 room%=rc%(room%,6):msg$="Ok!":GOSUB 3420:GOTO 600
 1250 REM * go *
 1260 FOR i%=1 TO 4:ev$(i%)=ev$(i%+1):NEXT i%:ev$(5)=""
 1270 GOTO 890
 1280 REM * help *
 1290 RESTORE 2490
 1300 FOR i%=1 TO room%:READ msg$:NEXT i%
 1310 GOTO 640
 1320 REM * inventory *
 1330 l$="":FOR i%=1 TO nbobj%
 1340   IF obj%(i%)=-1 THEN GOSUB 3040
 1350 NEXT i%:msg$=l$
 1360 IF l$<>"" THEN msg$="You have "+msg$+"." ELSE msg$="You have nothing."
 1370 GOTO 640
 1380 REM * look *
 1390 GOTO 600
 1400 REM * search *
 1410 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure... What do you search for ?":GOTO 640
 1420 o%=2:GOSUB 3090
 1430 IF ev$(2)=o$ AND obj%(o%)=0 THEN msg$="There are some on the ground.":obj%(o%)=room%:GOTO 640
 1440 IF ev$(2)=o$ AND obj%(o%)=room% THEN msg$="There are some on the ground.":GOTO 640
 1450 msg$="You find nothing interesting."
 1460 GOTO 640
 1470 REM * take *
 1480 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure of what you want to take...":GOTO 640
 1490 IF ev$(2)="" THEN msg$="Take what?":GOTO 640
 1500 o$=ev$(2):GOSUB 3210
 1510 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3130:IF done%=1 THEN GOTO 600
 1520 GOTO 640
 1530 REM * drop *
 1540 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure of what you want to drop...":GOTO 640
 1550 IF ev$(2)="" THEN msg$="Drop what?":GOTO 640
 1560 o$=ev$(2):GOSUB 3210
 1570 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 3320:IF done%=1 THEN GOTO 600
 1580 GOTO 640
 1590 REM * raise *
 1600 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 640
 1610 IF ev$(2)="" THEN msg$="Raise what?":GOTO 640
 1620 o%=1:GOSUB 3090
 1630 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1640 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3370:GOTO 600
 1650 msg$="Nothing happens."
 1660 GOTO 640
 1670 REM * check *
 1680 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 640
 1690 IF ev$(2)="" THEN msg$="Check what?":GOTO 640
 1700 o%=1:GOSUB 3090
 1710 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 640
 1720 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 3370:GOTO 600
 1730 msg$="Nothing new."
 1740 GOTO 640
 1750 REM * eat *
 1760 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 640
 1770 IF ev$(2)="" THEN msg$="Eat what?":GOTO 640
 1780 o%=2:GOSUB 3090
 1790 IF ev$(2)=o$ AND obj%(o%)=-1 THEN msg$="They taste very good!":obj%(o%)=0:GOTO 640
 1800 IF ev$(2)=o$ THEN msg$="You don't have this in your bag!":GOTO 640
 1810 msg$="You can't eat that!"
 1820 GOTO 640
 1830 REM ***** data *****
 1840 DATA 25,20,3,6,8 : REM nbverb, nbroom, nbdescr, nbdir, nbobj
 1850 DATA "N","NORTH"
 1860 DATA "S","SOUTH"
 1870 DATA "E","EAST"
 1880 DATA "W","WEST"
 1890 DATA "U","UP"
 1900 DATA "D","DOWN"
 1910 DATA "GO","MOVE"
 1920 DATA "HELP"
 1930 DATA "I","INVENTORY"
 1940 DATA "LOOK"
 1950 DATA "SEARCH"
 1960 DATA "TAKE"
 1970 DATA "DROP"
 1980 DATA "RAISE","LIFT"
 1990 DATA "CHECK"
 2000 DATA "EAT"
 2010 DATA "SWORD","a sword",-1,1
 2020 DATA "FOOD","food",-1,1
 2030 DATA "WATER","water",-1,1
 2040 DATA "CRUCIFIX","a crucifix",-1,1
 2050 DATA "LANTERN","a lantern",-1,1
 2060 DATA "LIGHTER","a lighter",-1,1
 2070 DATA "LEAVES","leaves",11,0
 2080 DATA "CHESTNUTS","chestnuts",0,1
 2090 DATA "","",""
 2100 DATA 0,6,2,0,0,0
 2110 DATA "","",""
 2120 DATA 0,0,0,1,0,0
 2130 DATA "","",""
 2140 DATA 0,8,4,0,0,0
 2150 DATA "","",""
 2160 DATA 0,0,5,3,0,0
 2170 DATA "","",""
 2180 DATA 0,0,0,4,10,0
 2190 DATA "","",""
 2200 DATA 1,-11,7,0,0,0
 2210 DATA "","",""
 2220 DATA 0,0,-8,6,0,0
 2230 DATA "","",""
 2240 DATA 3,0,9,-7,0,0
 2250 DATA "","",""
 2260 DATA 0,-14,0,8,0,0
 2270 DATA "","",""
 2280 DATA 0,15,0,0,0,5
 2290 DATA "You are in front of a castle wall.","Some chestnut leaves litter the ground.","It smells the fennel and it is cold."
 2300 DATA -6,16,12,0,0,0
 2310 DATA "","",""
 2320 DATA 0,17,13,11,0,0
 2330 DATA "","",""
 2340 DATA 0,0,14,12,0,0
 2350 DATA "","",""
 2360 DATA -9,0,0,13,0,0
 2370 DATA "","",""
 2380 DATA 10,20,0,0,0,0
 2390 DATA "You are in a dark forest, invaded by","the smell of pines. You look around you,","but find nothing under the moon light."
 2400 DATA 11,0,17,0,0,0
 2410 DATA "You are in a scary forest. There is a","big carved rock on the floor, who looks","like a face with the mouth opened."
 2420 DATA 12,0,0,16,0,18
 2430 DATA "","",""
 2440 DATA 0,0,19,0,17,0
 2450 DATA "","",""
 2460 DATA 0,0,0,18,0,0
 2470 DATA "","",""
 2480 DATA 15,0,0,0,0,0
 2490 DATA ""
 2500 DATA ""
 2510 DATA ""
 2520 DATA ""
 2530 DATA ""
 2540 DATA ""
 2550 DATA ""
 2560 DATA ""
 2570 DATA ""
 2580 DATA ""
 2590 DATA "Do you like chestnuts? You should..."
 2600 DATA ""
 2610 DATA ""
 2620 DATA ""
 2630 DATA ""
 2640 DATA ""
 2650 DATA ""
 2660 DATA ""
 2670 DATA ""
 2680 DATA ""
 2690 REM ***** special fx on the title *****
 2700 a$="Ulrich The Brave":FOR i%=1 TO LEN(a$)
 2710   COLOUR yellow2%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2720   COLOUR blue2%:PRINT TAB(11+i%,3);"=";
 2730   FOR t%=1 TO 800:NEXT t%
 2740   COLOUR yellow1%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
 2750   COLOUR blue1%:PRINT TAB(11+i%,3);"=";
 2760   SOUND 0,-15,i%-1,0
 2770   SOUND 1,-15,i%-1+50,0
 2780   SOUND 2,-15,i%-1+100,0
 2790 NEXT i%
 2800 COLOUR yellow3%:PRINT TAB(12,2);"Ulrich The Brave"
 2810 COLOUR blue1%:PRINT TAB(12,3);"================"
 2820 RETURN
 2830 REM ***** init game *****
 2840 room%=16
 2850 RETURN
 2860 REM ***** show room description *****
 2870 CLS:COLOUR blue3%:RESTORE 2090:FOR i%=1 TO room%:FOR j%=1 TO nbdescr%:READ rd$(j%):NEXT j%
 2880   FOR j%=1 TO nbdir%:READ a%:NEXT j%:NEXT i%:FOR j%=1 TO nbdescr%:PRINT TAB(0,j%-1);rd$(j%):NEXT j%
 2890 PRINT TAB(0,nbdescr%);"You can go:";:COLOUR white%
 2900 IF rc%(room%,1)>0 THEN PRINT"N";
 2910 IF rc%(room%,2)>0 THEN PRINT"S";
 2920 IF rc%(room%,3)>0 THEN PRINT"E";
 2930 IF rc%(room%,4)>0 THEN PRINT"W";
 2940 IF rc%(room%,5)>0 THEN PRINT"U";
 2950 IF rc%(room%,6)>0 THEN PRINT"D";
 2960 COLOUR blue3%:PRINT TAB(0,nbdescr%+1);"You can see:";:COLOUR white%:GOSUB 3270:PRINT l$
 2970 GOSUB 3450
 2980 COLOUR blue3%:RETURN
 2990 REM * show msg$ & clear input area *
 3000 IF VPOS>26 THEN GCOL 0,blue1%:PLOT 4,0,24*8:PLOT 101,319,29*8:PRINT TAB(0,24);
 3010 PRINT msg$
 3020 RETURN
 3030 REM ***** add object to list *****
 3040 RESTORE 2010:FOR k%=1 TO i%
 3050   READ a$:READ b$:READ a%:READ b%
 3060 NEXT k%
 3070 IF l$<>"" THEN l$=l$+","+b$ ELSE l$=b$
 3080 RETURN
 3090 REM ***** find object text *****
 3100 RESTORE 2010:FOR i%=1 TO o%
 3110   READ o$:READ a$:READ a%:READ b%:NEXT i%
 3120 RETURN
 3130 REM ***** try to take *****
 3140 done%=0:IF obj%(o%)<>room% THEN msg$="It is not here!":RETURN
 3150 GOSUB 3180:IF ok%=0 THEN msg$="You can't take that!":RETURN
 3160 obj%(o%)=-1:msg$="You take it!":done%=1
 3170 RETURN
 3180 REM ***** can you take it ? *****
 3190 RESTORE 2010:FOR k%=1 TO o%:READ a$:READ a$:READ a%:READ ok%:NEXT k%
 3200 RETURN
 3210 REM ***** scan object's texts *****
 3220 RESTORE 2010:FOR o%=1 TO nbobj%
 3230   READ a$:READ b$:READ a%:READ b%
 3240   IF o$=a$ THEN r%=o%:o%=nbobj%+1:
 3250 NEXT o%:IF o$<>a$ THEN o%=0 ELSE o%=r%
 3260 RETURN
 3270 REM ***** list objects *****
 3280 l$="":FOR i%=1 TO nbobj%
 3290   IF obj%(i%)=room% THEN GOSUB 3030
 3300 NEXT i%:IF l$="" THEN l$="nothing special."
 3310 RETURN
 3320 REM ***** try to drop *****
 3330 done%=0:IF obj%(o%)<>-1 THEN msg$="You don't have that!":RETURN
 3340 GOSUB 3180:IF ok%=0 THEN msg$="You can't drop that!":RETURN
 3350 obj%(o%)=room%:msg$="You drop it!":done%=1
 3360 RETURN
 3370 REM ***** secret passage 1 *****
 3380 IF rc%(room%,1)<0 THEN rc%(11,1)=ABS(rc%(11,1)):rc%(6,2)=ABS(rc%(6,2)):msg$="You've found a secret passage!":RETURN
 3390 msg$="Nothing happens."
 3400 RETURN
 3410 REM ***** sound effects *****
 3420 REM * move *
 3430 FOR i%=1 TO 3:SOUND 0,-15,RND(10),0:SOUND 1,-15,RND(10)+5,0:SOUND 2,-15,RND(10)+10,0:FOR j%=1 TO 1000:NEXT j%:NEXT i%
 3440 RETURN
 3450 REM ***** load vectorial image *****
 3460 f$="images/"+STR$(room%)+".mng"
 3470 file=OPENIN f$
 3480 IF file=0 THEN PRINT TAB(0,8);"Image file missing !": CLOSE#file:RETURN
 3490 INPUT#file,cpt%
 3500 FOR i%=0 TO cpt%
 3510   INPUT#file,?(imcmd+i%),?(imc+i%),?(imx+i%),?(imy+i%)
 3520 NEXT i%:paper%=?(imc+0):GOSUB 3550
 3530 CLOSE#file
 3540 RETURN
 3550 REM ********** redraw image
 3560 VDU 24,80;60;239;179;
 3570 FOR i%=0 TO cpt%
 3580   IF ?(imcmd+i%)=ASC("c") THEN GCOL 0,15:PLOT 4,79,59:PLOT 101,240,180:GCOL 0,?(imc+i%):PLOT 4,80,60:PLOT 101,239,179
 3590   IF ?(imcmd+i%)=ASC("m") THEN GCOL 0,?(imc+i%):PLOT 4,?(imx+i%),?(imy+i%)+50
 3600   IF ?(imcmd+i%)=ASC("p") THEN GCOL 0,?(imc+i%):PLOT 69,?(imx+i%),?(imy+i%)+50
 3610   IF ?(imcmd+i%)=ASC("l") THEN GOSUB 3680
 3620   IF ?(imcmd+i%)=ASC("f") THEN GCOL 0,?(imc+i%):PLOT 128,?(imx+i%),?(imy+i%)+50
 3630   IF ?(imcmd+i%)=ASC("t") THEN GOSUB 3710
 3640   IF ?(imcmd+i%)=ASC("r") THEN GOSUB 3740
 3650   IF ?(imcmd+i%)=ASC("d") THEN GOSUB 3770
 3660 NEXT i%:VDU 26
 3670 RETURN
 3680 REM draw line
 3690 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 5,?(imx+i%),?(imy+i%)+50
 3700 RETURN
 3710 REM draw triangle
 3720 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-2),?(imy+i%-2)+50:PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 85,?(imx+i%),?(imy+i%)+50
 3730 RETURN
 3740 REM draw rectangle
 3750 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 101,?(imx+i%),?(imy+i%)+50
 3760 RETURN
 3770 REM draw disc
 3780 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 157,?(imx+i%),?(imy+i%)+50
 3790 RETURN
