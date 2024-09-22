   10 REM ******************************
   20 REM *    #==================#    *
   30 REM *    # Ulrich the Brave #    *
   40 REM *    #==================#    *
   50 REM *                            *
   60 REM * a retro adventure game by: *
   70 REM *       Bruno Vignoli        *
   80 REM *                            *
   90 REM *       MIT 2023-2024        *
  100 REM *                            *
  110 REM ******************************
  120 :
  130 MODE 8:COLOUR 128+25:CLS:PRINT"Reading data..."
  140 REM ***** read verbs count *****
  150 RESTORE 10010:READ nbverb%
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
  270 RESTORE 11000:FOR i%=1 TO nbroom%:READ a$:READ a$:READ a$:FOR j%=1 TO nbdir%:READ rc%(i%,j%):NEXT j%:NEXT i%
  280 RESTORE 10500:FOR i%=1 TO nbobj%:READ a$:READ a$:READ obj%(i%):READ a%:NEXT i%
  290 :
 1000 REM ***** colors *****
 1010 yellow1%=3:yellow2%=59:yellow3%=62:blue1%=16:blue2%=45:blue3%=31:white%=15
 1020 :
 1030 REM ***** image's vars *****
 1040 cpt%=0:maxcmd%=1000:DIM imcmd maxcmd%:DIM imx maxcmd%:DIM imy maxcmd%:DIM imc maxcmd%
 1050 :
 1300 REM ======================
 1310 REM ***** game start *****
 1320 REM ======================
 1330 room%=0:DIM ev$(5):msg$=""
 1340 :
 2000 REM ***** introduction *****
 2010 VDU 26:CLS:VDU 23,1,0:VDU 23,0,&C0,0
 2020 COLOUR yellow1%:PRINT TAB(12,2);"Ulrich The Brave"
 2030 COLOUR blue1%:PRINT TAB(12,3);"================"
 2040 GOSUB 20000
 2050 COLOUR yellow2%:PRINT TAB(0,6);" Hello Ulrich,"
 2060 PRINT TAB(0,8);" You have been recruited in the King's"
 2070 PRINT TAB(0,10);" special forces, just because you are"
 2080 PRINT TAB(0,12);" one of his more intelligent knights!"
 2090 PRINT TAB(0,16);" You mission is to explore the dungeon"
 2100 PRINT TAB(0,18);" of 'Scoundrel The Dark', a sorcerer"
 2110 PRINT TAB(0,20);" with evil magic powers."
 2120 PRINT TAB(0,24);" 'Kill him!', said the King, before"
 2130 PRINT TAB(0,26);" you start to go...     [ENTER]"
 2140 REPEAT:UNTIL INKEY(-74):REPEAT:UNTIL NOT INKEY(-74)
 2142 FOR i%=255 TO 100 STEP -15
 2144 SOUND 0,-15,i%,0:SOUND 1,-15,i%-50,0:SOUND 2,-15,i%-100,0
 2146 NEXT i%
 2150 GOSUB 20110
 2160 REM * show the room *
 2170 COLOUR 128+blue1%:CLS
 2180 GOSUB 20140:PRINT TAB(0,24);msg$;:IF msg$<>"" THEN PRINT
 2190 msg$="And now? What to do..."
 2200 REM * interpreter *
 2210 GOSUB 20260
 2220 INPUT"";chc$
 2230 :
 2240 REM * trim spaces *
 2250 REPEAT:IF LEFT$(chc$,1)=" " THEN chc$=MID$(chc$,2)
 2260 UNTIL LEFT$(chc$,1)<>" "
 2270 REPEAT:IF RIGHT$(chc$,1)=" " THEN chc$=MID$(chc$,1,LEN(chc$)-1)
 2280 UNTIL RIGHT$(chc$,1)<>" "
 2290 IF chc$="" THEN GOTO 2200
 2300 :
 2310 REM * to upper case *
 2320 a$="":FOR i%=1 TO LEN(chc$):b$=MID$(chc$,i%,1)
 2330 IF b$>="a" AND b$<="z" THEN b$=CHR$(ASC(b$)-32)
 2340 a$=a$+b$:NEXT i%:chc$=a$
 2350 :
 2360 REM explode input sentence
 2370 FOR i%=1 TO 5:ev$(i%)="":NEXT i%
 2380 ignore%=FALSE:j%=1:k%=0:FOR i%=1 TO LEN(chc$)
 2390 IF ignore%=FALSE THEN a$=MID$(chc$,1,1):chc$=MID$(chc$,2)
 2400 IF ignore%=FALSE AND a$<>" " AND k%>0 THEN k%=0:j%=j%+1:IF j%>5 THEN ignore%=TRUE
 2410 IF ignore%=FALSE AND a$<>" " AND k%=0 THEN ev$(j%)=ev$(j%)+a$
 2420 IF ignore%=FALSE AND a$=" " THEN k%=k%+1
 2430 NEXT i%
 2440 :
 2450 REM * test verbs *
 2460 RESTORE 10020:i%=1:REPEAT:READ verb$
 2470 IF verb$=ev$(1) THEN GOTO 2510
 2480 i%=i%+1:UNTIL i%>nbverb%
 2490 msg$="I don't understand!":GOTO 2200
 2500 :
 2510 REM * verb found *
 2520 IF i%<=10 THEN ON i% GOTO 2550,2550,2590,2590,2630,2630,2670,2670,2710,2710
 2521 IF i%<=20 THEN ON i%-10 GOTO 2750,2750,2790,2790,2820,2860,2860,2920,2940,4000
 2522 IF i%<=30 THEN ON i%-20 GOTO 4060,4120,4120,4800,5400,0,0,0,0,0
 2530 msg$="Sorry! You can't do that."
 2540 GOTO 2200
 2550 REM * move north *
 2560 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2570 IF rc%(room%,1)<=0 THEN msg$="You can't go there!":GOTO 2200
 2580 room%=rc%(room%,1):msg$="Ok!":GOSUB 30010:GOTO 2160
 2590 REM * move south *
 2600 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2610 IF rc%(room%,2)<=0 THEN msg$="You can't go there!":GOTO 2200
 2620 room%=rc%(room%,2):msg$="Ok!":GOSUB 30010:GOTO 2160
 2630 REM * move east *
 2640 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2650 IF rc%(room%,3)<=0 THEN msg$="You can't go there!":GOTO 2200
 2660 room%=rc%(room%,3):msg$="Ok!":GOSUB 30010:GOTO 2160
 2670 REM * move west *
 2680 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2690 IF rc%(room%,4)<=0 THEN msg$="You can't go there!":GOTO 2200
 2700 room%=rc%(room%,4):msg$="Ok!":GOSUB 30010:GOTO 2160
 2710 REM * move up *
 2720 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2730 IF rc%(room%,5)<=0 THEN msg$="You can't go there!":GOTO 2200
 2740 room%=rc%(room%,5):msg$="Ok!":GOSUB 30010:GOTO 2160
 2750 REM * move down *
 2760 IF ev$(2)<>"" OR ev$(3)<>"" OR ev$(4)<>"" OR ev$(5)<>"" THEN msg$="I'm not sure... Where do you want to go ?":GOTO 2200
 2770 IF rc%(room%,6)<=0 THEN msg$="You can't go there!":GOTO 2200
 2780 room%=rc%(room%,6):msg$="Ok!":GOSUB 30010:GOTO 2160
 2790 REM * go *
 2800 FOR i%=1 TO 4:ev$(i%)=ev$(i%+1):NEXT i%:ev$(5)=""
 2810 GOTO 2450
 2820 REM * help *
 2830 RESTORE 12000
 2840 FOR i%=1 TO room%:READ msg$:NEXT i%
 2850 GOTO 2200
 2860 REM * inventory *
 2870 l$="":FOR i%=1 TO nbobj%
 2880 IF obj%(i%)=-1 THEN GOSUB 20310
 2890 NEXT i%:msg$=l$
 2900 IF l$<>"" THEN msg$="You have "+msg$+"." ELSE msg$="You have nothing."
 2910 GOTO 2200
 2920 REM * look *
 2930 GOTO 2160
 2940 REM * search *
 2950 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure... What do you search for ?":GOTO 2200
 2960 o%=2:GOSUB 20360
 2970 IF ev$(2)=o$ AND obj%(o%)=0 THEN msg$="There are some on the ground.":obj%(o%)=room%:GOTO 2200
 2980 IF ev$(2)=o$ AND obj%(o%)=room% THEN msg$="There are some on the ground.":GOTO 2200
 2990 msg$="You find nothing interesting."
 3000 GOTO 2200
 4000 REM * take *
 4010 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure of what you want to take...":GOTO 2200
 4020 IF ev$(2)="" THEN msg$="Take what?":GOTO 2200
 4030 o$=ev$(2):GOSUB 20480
 4040 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 20400:IF done%=1 THEN GOTO 2160
 4050 GOTO 2200
 4060 REM * drop *
 4070 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not sure of what you want to drop...":GOTO 2200
 4080 IF ev$(2)="" THEN msg$="Drop what?":GOTO 2200
 4090 o$=ev$(2):GOSUB 20480
 4100 IF o%=0 THEN msg$="There are not any!" ELSE GOSUB 20590:IF done%=1 THEN GOTO 2160
 4110 GOTO 2200
 4120 REM * raise *
 4130 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 2200
 4140 IF ev$(2)="" THEN msg$="Raise what?":GOTO 2200
 4150 o%=1:GOSUB 20360
 4160 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 2200
 4170 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 20640:GOTO 2160
 4180 msg$="Nothing happens."
 4190 GOTO 2200
 4800 REM * check *
 4810 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 2200
 4820 IF ev$(2)="" THEN msg$="Check what?":GOTO 2200
 4830 o%=1:GOSUB 20360
 4840 IF ev$(2)=o$ AND obj%(o%)<>room% THEN msg$="I can't find that around me.":GOTO 2200
 4850 IF ev$(2)=o$ AND obj%(o%)=room% THEN GOSUB 20640:GOTO 2160
 4860 msg$="Nothing new."
 4870 GOTO 2200
 5400 REM * eat *
 5410 IF ev$(3)<>"" AND ev$(4)<>"" AND ev$(5)<>"" THEN msg$="I'm not shure I understand!":GOTO 2200
 5420 IF ev$(2)="" THEN msg$="Eat what?":GOTO 2200
 5430 o%=2:GOSUB 20360
 5440 IF ev$(2)=o$ AND obj%(o%)=-1 THEN msg$="They taste very good!":obj%(o%)=0:GOTO 2200
 5450 IF ev$(2)=o$ THEN msg$="You don't have this in your bag!":GOTO 2200
 5460 msg$="You can't eat that!"
 5470 GOTO 2200
10000 REM ***** data *****
10010 DATA 25,20,3,6,2
10020 DATA "N","NORTH"
10030 DATA "S","SOUTH"
10040 DATA "E","EAST"
10050 DATA "W","WEST"
10060 DATA "U","UP"
10070 DATA "D","DOWN"
10080 DATA "GO","MOVE"
10090 DATA "HELP"
10100 DATA "I","INVENTORY"
10110 DATA "LOOK"
10120 DATA "SEARCH"
10130 DATA "TAKE"
10140 DATA "DROP"
10150 DATA "RAISE","LIFT"
10160 DATA "CHECK"
10170 DATA "EAT"
10500 DATA "LEAVES","leaves",11,0
10510 DATA "CHESTNUTS","chestnuts",0,1
11000 DATA "","",""
11010 DATA 0,6,2,0,0,0
11020 DATA "","",""
11030 DATA 0,0,0,1,0,0
11040 DATA "","",""
11050 DATA 0,8,4,0,0,0
11060 DATA "","",""
11070 DATA 0,0,5,3,0,0
11080 DATA "","",""
11090 DATA 0,0,0,4,10,0
11100 DATA "","",""
11110 DATA 1,-11,7,0,0,0
11120 DATA "","",""
11130 DATA 0,0,-8,6,0,0
11140 DATA "","",""
11150 DATA 3,0,9,-7,0,0
11160 DATA "","",""
11170 DATA 0,-14,0,8,0,0
11180 DATA "","",""
11190 DATA 0,15,0,0,0,5
11200 DATA "You are in front of a castle wall.","Some chestnut leaves litter the ground.","It smells the fennel and it is cold."
11210 DATA -6,16,12,0,0,0
11220 DATA "","",""
11230 DATA 0,17,13,11,0,0
11240 DATA "","",""
11250 DATA 0,0,14,12,0,0
11260 DATA "","",""
11270 DATA -9,0,0,13,0,0
11280 DATA "","",""
11290 DATA 10,20,0,0,0,0
11300 DATA "You are in a dark forest, invaded by","the smell of pines. You look around you,","but find nothing under the moon light."
11310 DATA 11,0,17,0,0,0
11320 DATA "You are in a scary forest. There is a","big carved rock on the floor, who looks","like a face with the mouth opened."
11330 DATA 12,0,0,16,0,18
11340 DATA "","",""
11350 DATA 0,0,19,0,17,0
11360 DATA "","",""
11370 DATA 0,0,0,18,0,0
11380 DATA "","",""
11390 DATA 15,0,0,0,0,0
12000 DATA ""
12010 DATA ""
12020 DATA ""
12030 DATA ""
12040 DATA ""
12050 DATA ""
12060 DATA ""
12070 DATA ""
12080 DATA ""
12090 DATA ""
12100 DATA "Do you like chestnuts? You should..."
12110 DATA ""
12120 DATA ""
12130 DATA ""
12140 DATA ""
12150 DATA ""
12160 DATA ""
12170 DATA ""
12180 DATA ""
12190 DATA ""
20000 REM ***** special fx on the title *****
20010 a$="Ulrich The Brave":FOR i%=1 TO LEN(a$)
20020 COLOUR yellow2%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
20030 COLOUR blue2%:PRINT TAB(11+i%,3);"=";
20040 FOR t%=1 TO 800:NEXT t%
20050 COLOUR yellow1%:PRINT TAB(11+i%,2);MID$(a$,i%,1);
20060 COLOUR blue1%:PRINT TAB(11+i%,3);"=";
20062 SOUND 0,-15,i%-1,0
20064 SOUND 1,-15,i%-1+50,0
20066 SOUND 2,-15,i%-1+100,0
20070 NEXT i%
20080 COLOUR yellow3%:PRINT TAB(12,2);"Ulrich The Brave"
20090 COLOUR blue1%:PRINT TAB(12,3);"================"
20100 RETURN
20110 REM ***** init game *****
20120 room%=16
20130 RETURN
20140 REM ***** show room description *****
20150 CLS:COLOUR blue3%:RESTORE 11000:FOR i%=1 TO room%:FOR j%=1 TO nbdescr%:READ rd$(j%):NEXT j%
20160 FOR j%=1 TO nbdir%:READ a%:NEXT j%:NEXT i%:FOR j%=1 TO nbdescr%:PRINT TAB(0,j%-1);rd$(j%):NEXT j%
20170 PRINT TAB(0,nbdescr%);"You can go:";:COLOUR white%
20180 IF rc%(room%,1)>0 THEN PRINT"N";
20190 IF rc%(room%,2)>0 THEN PRINT"S";
20200 IF rc%(room%,3)>0 THEN PRINT"E";
20210 IF rc%(room%,4)>0 THEN PRINT"W";
20220 IF rc%(room%,5)>0 THEN PRINT"U";
20230 IF rc%(room%,6)>0 THEN PRINT"D";
20231 COLOUR blue3%:PRINT TAB(0,nbdescr%+1);"You can see:";:COLOUR white%:GOSUB 20540:PRINT l$
20240 GOSUB 34000
20250 COLOUR blue3%:RETURN
20260 REM * show msg$ & clear input area *
20270 IF VPOS>26 THEN GCOL 0,blue1%:PLOT 4,0,24*8:PLOT 101,319,29*8:PRINT TAB(0,24);
20280 PRINT msg$
20290 RETURN
20300 REM ***** add object to list *****
20310 RESTORE 10500:FOR k%=1 TO i%
20320 READ a$:READ b$:READ a%:READ b%
20330 NEXT k%
20340 IF l$<>"" THEN l$=l$+","+b$ ELSE l$=b$
20350 RETURN
20360 REM ***** find object text *****
20370 RESTORE 10500:FOR i%=1 TO o%
20380 READ o$:READ a$:READ a%:READ b%:NEXT i%
20390 RETURN
20400 REM ***** try to take *****
20410 done%=0:IF obj%(o%)<>room% THEN msg$="It is not here!":RETURN
20420 GOSUB 20450:IF ok%=0 THEN msg$="You can't take that!":RETURN
20430 obj%(o%)=-1:msg$="You take it!":done%=1
20440 RETURN
20450 REM ***** can you take it ? *****
20460 RESTORE 10500:FOR k%=1 TO o%:READ a$:READ a$:READ a%:READ ok%:NEXT k%
20470 RETURN
20480 REM ***** scan object's texts *****
20490 RESTORE 10500:FOR o%=1 TO nbobj%
20500 READ a$:READ b$:READ a%:READ b%
20510 IF o$=a$ THEN r%=o%:o%=nbobj%+1:
20520 NEXT o%:IF o$<>a$ THEN o%=0 ELSE o%=r%
20530 RETURN
20540 REM ***** list objects *****
20550 l$="":FOR i%=1 TO nbobj%
20560 IF obj%(i%)=room% THEN GOSUB 20300
20570 NEXT i%:IF l$="" THEN l$="nothing special."
20580 RETURN
20590 REM ***** try to drop *****
20600 done%=0:IF obj%(o%)<>-1 THEN msg$="You don't have that!":RETURN
20610 GOSUB 20450:IF ok%=0 THEN msg$="You can't drop that!":RETURN
20620 obj%(o%)=room%:msg$="You drop it!":done%=1
20630 RETURN
20640 REM ***** secret passage 1 *****
20650 IF rc%(room%,1)<0 THEN rc%(11,1)=ABS(rc%(11,1)):rc%(6,2)=ABS(rc%(6,2)):msg$="You've found a secret passage!":RETURN
20660 msg$="Nothing happens."
20670 RETURN
30000 REM ***** sound effects *****
30010 REM * move *
30020 FOR i%=1 TO 3:SOUND 0,-15,RND(10),0:SOUND 1,-15,RND(10)+5,0:SOUND 2,-15,RND(10)+10,0:FOR j%=1 TO 1000:NEXT j%:NEXT i%
30030 RETURN
34000 REM ***** load vectorial image *****
34010 f$="images/"+STR$(room%)+".mng"
34020 file=OPENIN f$
34030 IF file=0 THEN PRINT TAB(0,8);"Image file missing !": CLOSE#file:RETURN
34040 INPUT#file,cpt%
34050 FOR i%=0 TO cpt%
34060 INPUT#file,?(imcmd+i%),?(imc+i%),?(imx+i%),?(imy+i%)
34070 NEXT i%:paper%=?(imc+0):GOSUB 34100
34080 CLOSE#file
34090 RETURN
34100 REM ********** redraw image
34105 VDU 24,80;60;239;179;
34110 FOR i%=0 TO cpt%
34120 IF ?(imcmd+i%)=ASC("c") THEN GCOL 0,15:PLOT 4,79,59:PLOT 101,240,180:GCOL 0,?(imc+i%):PLOT 4,80,60:PLOT 101,239,179
34130 IF ?(imcmd+i%)=ASC("m") THEN GCOL 0,?(imc+i%):PLOT 4,?(imx+i%),?(imy+i%)+50
34140 IF ?(imcmd+i%)=ASC("p") THEN GCOL 0,?(imc+i%):PLOT 69,?(imx+i%),?(imy+i%)+50
34150 IF ?(imcmd+i%)=ASC("l") THEN GOSUB 34185
34160 IF ?(imcmd+i%)=ASC("f") THEN GCOL 0,?(imc+i%):PLOT 128,?(imx+i%),?(imy+i%)+50
34164 IF ?(imcmd+i%)=ASC("t") THEN GOSUB 34200
34166 IF ?(imcmd+i%)=ASC("r") THEN GOSUB 34215
34168 IF ?(imcmd+i%)=ASC("d") THEN GOSUB 34226
34170 NEXT i%:VDU 26
34180 RETURN
34185 REM draw line
34190 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 5,?(imx+i%),?(imy+i%)+50
34195 RETURN
34200 REM draw triangle
34205 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-2),?(imy+i%-2)+50:PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 85,?(imx+i%),?(imy+i%)+50
34210 RETURN
34215 REM draw rectangle
34220 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 101,?(imx+i%),?(imy+i%)+50
34225 RETURN
34226 REM draw disc
34227 GCOL 0,?(imc+i%):PLOT 4,?(imx+i%-1),?(imy+i%-1)+50:PLOT 157,?(imx+i%),?(imy+i%)+50
34228 RETURN
