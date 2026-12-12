\version "2.26.0"

\language "nederlands"

% Historical bby_main import. The canonical BBY_A source is bby_a1.mmpz; see README.md.

% Note velocities and track gain curves live in the sibling performance JSON.

% MIDI only; PDF layout can be added later.

\header { title = "BBY" }

staffAvoiceA = \absolute {
  s1*1/1
  g'1*1/4 % LMMS tick 192
  g'1*1/4 % LMMS tick 240
  c''1*3/4 % LMMS tick 288
  c''1*1/4 % LMMS tick 432
  d''1*1/4 % LMMS tick 480
  bes'1*1/4 % LMMS tick 528
  <c' g' c''>1*1/1 % LMMS tick 576
  g'1*1/4 % LMMS tick 768
  g'1*1/4 % LMMS tick 816
  c''1*3/4 % LMMS tick 864
  d''1*1/4 % LMMS tick 1008
  ees''1*1/4 % LMMS tick 1056
  c''1*1/4 % LMMS tick 1104
  <g' g''>1*1/1 % LMMS tick 1152
  aes''1*1/4 % LMMS tick 1344
  g''1*1/4 % LMMS tick 1392
  f''1*3/4 % LMMS tick 1440
  f''1*1/4 % LMMS tick 1584
  ees''1*1/4 % LMMS tick 1632
  f''1*1/4 % LMMS tick 1680
  <g' g''>1*1/1 % LMMS tick 1728
  <d' d''>1*1/1 % LMMS tick 1920
  bes'1*1/1 % LMMS tick 2112
  <c' g' c''>1*1/1 % LMMS tick 2304
  c'1*3/8 % LMMS tick 2496
  c'1*1/8 % LMMS tick 2568
  c'1*1/4 % LMMS tick 2592
  c'1*1/4 % LMMS tick 2640
  c'1*1/4 % LMMS tick 2688
  ees'1*1/4 % LMMS tick 2736
  g'1*1/2 % LMMS tick 2784
  f'1*3/8 % LMMS tick 2880
  g'1*1/8 % LMMS tick 2952
  f'1*1/4 % LMMS tick 2976
  ees'1*1/4 % LMMS tick 3024
  d'1*1/4 % LMMS tick 3072
  d'1*1/4 % LMMS tick 3120
  bes1*1/2 % LMMS tick 3168
  c'1*3/8 % LMMS tick 3264
  c'1*1/8 % LMMS tick 3336
  c'1*1/4 % LMMS tick 3360
  c'1*1/4 % LMMS tick 3408
  c'1*1/4 % LMMS tick 3456
  ees'1*1/4 % LMMS tick 3504
  g'1*1/2 % LMMS tick 3552
  bes'1*1/4 % LMMS tick 3648
  bes'1*1/2 % LMMS tick 3696
  <g' c''>1*1/4 % LMMS tick 3792
  <f' bes'>1*1/2 % LMMS tick 3840
  f'1*1/4 % LMMS tick 3936
  aes'1*1/4 % LMMS tick 3984
  g'1*1/1 % LMMS tick 4032
  g'1*1/2 % LMMS tick 4224
  <g' c''>1*3/4 % LMMS tick 4320
  c''1*1/4 % LMMS tick 4464
  d''1*1/4 % LMMS tick 4512
  bes'1*1/4 % LMMS tick 4560
  <g' c''>1*1/1 % LMMS tick 4608
  g'1*1/2 % LMMS tick 4800
  <g' c''>1*3/4 % LMMS tick 4896
  ees''1*1/4 % LMMS tick 5040
  d''1*1/4 % LMMS tick 5088
  bes'1*1/4 % LMMS tick 5136
  <g' c''>1*1/1 % LMMS tick 5184
  aes'1*1/4 % LMMS tick 5376
  g'1*1/4 % LMMS tick 5424
  f'1*3/4 % LMMS tick 5472
  f'1*1/4 % LMMS tick 5616
  aes'1*1/4 % LMMS tick 5664
  c''1*1/4 % LMMS tick 5712
  g'1*3/4 % LMMS tick 5760
  aes'1*1/4 % LMMS tick 5904
  g'1*1/4 % LMMS tick 5952
  f'1*1/2 % LMMS tick 6000
  f'1*1/4 % LMMS tick 6096
  f'1*1/2 % LMMS tick 6144
  aes'1*1/4 % LMMS tick 6240
  c''1*1/4 % LMMS tick 6288
  d''1*1/1 % LMMS tick 6336
  <c' c''>1*1/2 % LMMS tick 6528
  c''1*1/4 % LMMS tick 6624
  c''1*1/4 % LMMS tick 6672
  c''1*1/4 % LMMS tick 6720
  ees''1*1/4 % LMMS tick 6768
  <g' g''>1*1/2 % LMMS tick 6816
  f''1*3/8 % LMMS tick 6912
  g''1*1/8 % LMMS tick 6984
  f''1*1/4 % LMMS tick 7008
  ees''1*1/4 % LMMS tick 7056
  d''1*1/4 % LMMS tick 7104
  d''1*1/4 % LMMS tick 7152
  <bes f' bes'>1*1/2 % LMMS tick 7200
  <c' g' c''>1*1/2 % LMMS tick 7296
  <ees' ees''>1*1/2 % LMMS tick 7392
  <d' d''>1*3/4 % LMMS tick 7488
  bes'1*1/4 % LMMS tick 7632
  <ees' bes' ees''>1*1/2 % LMMS tick 7680
  <aes' ees'' aes''>1*1/2 % LMMS tick 7776
  <g' g''>1*1/1 % LMMS tick 7872
  c'''1*1/4 % LMMS tick 8064
  c'''1*1/2 % LMMS tick 8112
  d'''1*1/4 % LMMS tick 8208
  c'''1*1/2 % LMMS tick 8256
  g''1*1/2 % LMMS tick 8352
  <ees'' aes'' ees'''>1*1/1 % LMMS tick 8448
  <d'' ges'' d'''>1*1/1 % LMMS tick 8640
  <c'' g'' c'''>1*2/1 % LMMS tick 8832
  g1*1/4 % LMMS tick 9216
  g1*1/4 % LMMS tick 9264
  c'1*3/4 % LMMS tick 9312
  c'1*1/4 % LMMS tick 9456
  d'1*1/4 % LMMS tick 9504
  bes1*1/4 % LMMS tick 9552
  <c g c'>1*1/1 % LMMS tick 9600
  g1*1/4 % LMMS tick 9792
  g1*1/4 % LMMS tick 9840
  c'1*3/4 % LMMS tick 9888
  d'1*1/4 % LMMS tick 10032
  ees'1*1/4 % LMMS tick 10080
  c'1*1/4 % LMMS tick 10128
  <g g'>1*1/1 % LMMS tick 10176
  aes'1*1/4 % LMMS tick 10368
  g'1*1/4 % LMMS tick 10416
  f'1*3/4 % LMMS tick 10464
  f'1*1/4 % LMMS tick 10608
  ees'1*1/4 % LMMS tick 10656
  f'1*1/4 % LMMS tick 10704
  <g g'>1*1/1 % LMMS tick 10752
  <d d'>1*1/1 % LMMS tick 10944
  <bes, bes>1*1/1 % LMMS tick 11136
  <c g c'>1*1/1 % LMMS tick 11328
  <c c'>1*3/8 % LMMS tick 11520
  <c c'>1*1/8 % LMMS tick 11592
  <c c'>1*1/4 % LMMS tick 11616
  <c c'>1*1/4 % LMMS tick 11664
  <c c'>1*1/4 % LMMS tick 11712
  <ees ees'>1*1/4 % LMMS tick 11760
  <g g'>1*1/2 % LMMS tick 11808
  <f f'>1*3/8 % LMMS tick 11904
  <g g'>1*1/8 % LMMS tick 11976
  <f f'>1*1/4 % LMMS tick 12000
  <ees ees'>1*1/4 % LMMS tick 12048
  <d d'>1*1/4 % LMMS tick 12096
  <d d'>1*1/4 % LMMS tick 12144
  <bes, bes>1*1/2 % LMMS tick 12192
  <c c'>1*3/8 % LMMS tick 12288
  <c c'>1*1/8 % LMMS tick 12360
  <c c'>1*1/4 % LMMS tick 12384
  <c c'>1*1/4 % LMMS tick 12432
  c'1*1/4 % LMMS tick 12480
  ees'1*1/4 % LMMS tick 12528
  <g g'>1*1/2 % LMMS tick 12576
  <bes bes'>1*1/4 % LMMS tick 12672
  <bes bes'>1*1/2 % LMMS tick 12720
  <c' g' c''>1*1/4 % LMMS tick 12816
  <bes f' bes'>1*1/2 % LMMS tick 12864
  f'1*1/4 % LMMS tick 12960
  aes'1*1/4 % LMMS tick 13008
  <g g'>1*1/1 % LMMS tick 13056
  <g g'>1*1/2 % LMMS tick 13248
  <c' g' c''>1*3/4 % LMMS tick 13344
  c''1*1/4 % LMMS tick 13488
  d''1*1/4 % LMMS tick 13536
  bes'1*1/4 % LMMS tick 13584
  <c' g' c''>1*1/1 % LMMS tick 13632
  <g g'>1*1/2 % LMMS tick 13824
  <c' g' c''>1*3/4 % LMMS tick 13920
  ees''1*1/4 % LMMS tick 14064
  d''1*1/4 % LMMS tick 14112
  <bes bes'>1*1/4 % LMMS tick 14160
  <c' g' c''>1*1/1 % LMMS tick 14208
  aes'1*1/4 % LMMS tick 14400
  g'1*1/4 % LMMS tick 14448
  <f c' f'>1*3/4 % LMMS tick 14496
  f'1*1/4 % LMMS tick 14640
  <d' aes'>1*1/4 % LMMS tick 14688
  <g' c''>1*1/4 % LMMS tick 14736
  <c' g'>1*3/4 % LMMS tick 14784
  aes'1*1/4 % LMMS tick 14928
  g'1*1/4 % LMMS tick 14976
  <f f'>1*1/2 % LMMS tick 15024
  f'1*1/4 % LMMS tick 15120
  f'1*1/2 % LMMS tick 15168
  <aes aes'>1*1/4 % LMMS tick 15264
  <c' c''>1*1/4 % LMMS tick 15312
  <d' g' d''>1*1/1 % LMMS tick 15360
  <c' c''>1*1/2 % LMMS tick 15552
  c''1*1/4 % LMMS tick 15648
  c''1*1/4 % LMMS tick 15696
  c''1*1/4 % LMMS tick 15744
  ees''1*1/4 % LMMS tick 15792
  <g' g''>1*1/2 % LMMS tick 15840
  f''1*3/8 % LMMS tick 15936
  g''1*1/8 % LMMS tick 16008
  f''1*1/4 % LMMS tick 16032
  ees''1*1/4 % LMMS tick 16080
  d''1*1/4 % LMMS tick 16128
  d''1*1/4 % LMMS tick 16176
  <bes f' bes'>1*1/2 % LMMS tick 16224
  <c' g' c''>1*1/2 % LMMS tick 16320
  <ees' ees''>1*1/2 % LMMS tick 16416
  <d' d''>1*3/4 % LMMS tick 16512
  <bes bes'>1*1/4 % LMMS tick 16656
  <ees' bes' ees''>1*1/2 % LMMS tick 16704
  <aes' ees'' aes''>1*1/2 % LMMS tick 16800
  <g' g''>1*1/1 % LMMS tick 16896
  c'''1*1/4 % LMMS tick 17088
  c'''1*1/2 % LMMS tick 17136
  d'''1*1/4 % LMMS tick 17232
  c'''1*1/2 % LMMS tick 17280
  g''1*1/2 % LMMS tick 17376
  <ees'' aes'' ees'''>1*1/1 % LMMS tick 17472
  <d'' ges'' d'''>1*1/1 % LMMS tick 17664
  <c'' c'''>1*2/1 % LMMS tick 17856
  c'1*1/4 % LMMS tick 18240
  ees'1*1/4 % LMMS tick 18288
  <g' ees''>1*3/4 % LMMS tick 18336
  aes'1*1/4 % LMMS tick 18480
  <g' ees''>1*1/2 % LMMS tick 18528
  f'1*1/4 % LMMS tick 18624
  ees'1*1/4 % LMMS tick 18672
  <g' c''>1*1/1 % LMMS tick 18720
  c'1*1/2 % LMMS tick 18912
  <g' c''>1*3/4 % LMMS tick 19008
  bes'1*1/4 % LMMS tick 19152
  c''1*1/4 % LMMS tick 19200
  bes'1*1/4 % LMMS tick 19248
  <c' g'>1*1/1 % LMMS tick 19296
  aes'1*1/4 % LMMS tick 19488
  g'1*1/4 % LMMS tick 19536
  <bes f'>1*3/4 % LMMS tick 19584
  c'1*1/4 % LMMS tick 19728
  ees'1*1/4 % LMMS tick 19776
  aes'1*1/4 % LMMS tick 19824
  <c' g'>1*1/1 % LMMS tick 19872
  f'1*1/4 % LMMS tick 20064
  ees'1*1/4 % LMMS tick 20112
  d'1*3/4 % LMMS tick 20160
  d'1*1/4 % LMMS tick 20304
  g'1*1/2 % LMMS tick 20352
  d'1*1/4 % LMMS tick 20448
  ees'1*1/4 % LMMS tick 20496
  c'1*1/1 % LMMS tick 20544
  d'1*1/4 % LMMS tick 20736
  ees'1*1/4 % LMMS tick 20784
  bes1*1/2 % LMMS tick 20832
  g1*1/2 % LMMS tick 20928
  c'1*3/4 % LMMS tick 21024
  c'1*1/4 % LMMS tick 21168
  d'1*1/4 % LMMS tick 21216
  bes1*1/4 % LMMS tick 21264
  c'1*2/1 % LMMS tick 21312
  g1*1/2 % LMMS tick 21696
  c'1*3/4 % LMMS tick 21792
  ees'1*1/4 % LMMS tick 21936
  d'1*1/4 % LMMS tick 21984
  bes1*1/4 % LMMS tick 22032
  c'1*2/1 % LMMS tick 22080
  aes'1*1/4 % LMMS tick 22464
  g'1*1/4 % LMMS tick 22512
  f'1*3/4 % LMMS tick 22560
  f'1*1/4 % LMMS tick 22704
  aes'1*1/4 % LMMS tick 22752
  c''1*1/4 % LMMS tick 22800
  g'1*3/4 % LMMS tick 22848
  aes'1*1/4 % LMMS tick 22992
  g'1*1/4 % LMMS tick 23040
  f'1*1/2 % LMMS tick 23088
  f'1*1/4 % LMMS tick 23184
  f'1*1/2 % LMMS tick 23232
  aes'1*1/4 % LMMS tick 23328
  c''1*1/4 % LMMS tick 23376
  d''1*1/1 % LMMS tick 23424
  g'1*1/8 % LMMS tick 23616
  c''1*1/8 % LMMS tick 23640
  ees''1*1/8 % LMMS tick 23664
  c''1*1/8 % LMMS tick 23688
  ges'1*1/8 % LMMS tick 23712
  c''1*1/8 % LMMS tick 23736
  ees''1*1/8 % LMMS tick 23760
  c''1*1/8 % LMMS tick 23784
  g'1*1/8 % LMMS tick 23808
  c''1*1/8 % LMMS tick 23832
  ees''1*1/8 % LMMS tick 23856
  c''1*1/8 % LMMS tick 23880
  g''1*1/8 % LMMS tick 23904
  c''1*1/8 % LMMS tick 23928
  d''1*1/8 % LMMS tick 23952
  c''1*1/8 % LMMS tick 23976
  g'1*1/8 % LMMS tick 24000
  c''1*1/8 % LMMS tick 24024
  ees''1*1/8 % LMMS tick 24048
  c''1*1/8 % LMMS tick 24072
  bes'1*1/8 % LMMS tick 24096
  ees''1*1/8 % LMMS tick 24120
  g''1*1/8 % LMMS tick 24144
  ees''1*1/8 % LMMS tick 24168
  g'1*1/8 % LMMS tick 24192
  d''1*1/8 % LMMS tick 24216
  g''1*1/8 % LMMS tick 24240
  ees''1*1/8 % LMMS tick 24264
  c''1*1/8 % LMMS tick 24288
  bes'1*1/8 % LMMS tick 24312
  ees''1*1/8 % LMMS tick 24336
  c''1*1/8 % LMMS tick 24360
  c''1*1/16 % LMMS tick 24384
  ees''1*1/16 % LMMS tick 24396
  g''1*1/16 % LMMS tick 24408
  c'''1*1/16 % LMMS tick 24420
  ees'''1*1/16 % LMMS tick 24432
  c'''1*1/16 % LMMS tick 24444
  g''1*1/16 % LMMS tick 24456
  ees''1*1/16 % LMMS tick 24468
  f'1*1/16 % LMMS tick 24480
  aes'1*1/16 % LMMS tick 24492
  c''1*1/16 % LMMS tick 24504
  f''1*1/16 % LMMS tick 24516
  aes''1*1/16 % LMMS tick 24528
  f''1*1/16 % LMMS tick 24540
  c''1*1/16 % LMMS tick 24552
  aes'1*1/16 % LMMS tick 24564
  c'1*1/16 % LMMS tick 24576
  ees'1*1/16 % LMMS tick 24588
  g'1*1/16 % LMMS tick 24600
  c''1*1/16 % LMMS tick 24612
  ees''1*1/16 % LMMS tick 24624
  c''1*1/16 % LMMS tick 24636
  g'1*1/16 % LMMS tick 24648
  ees'1*1/16 % LMMS tick 24660
  f1*1/16 % LMMS tick 24672
  aes1*1/16 % LMMS tick 24684
  c'1*1/16 % LMMS tick 24696
  f'1*1/16 % LMMS tick 24708
  aes'1*1/16 % LMMS tick 24720
  f'1*1/16 % LMMS tick 24732
  c'1*1/16 % LMMS tick 24744
  aes1*1/16 % LMMS tick 24756
  <g g'>1*1/4 % LMMS tick 24768
  <g g'>1*1/4 % LMMS tick 24816
  <c' c''>1*3/4 % LMMS tick 24864
  <c' c''>1*1/4 % LMMS tick 25008
  <d' d''>1*1/4 % LMMS tick 25056
  <bes bes'>1*1/4 % LMMS tick 25104
  <c' c''>1*1/1 % LMMS tick 25152
  <g g'>1*1/4 % LMMS tick 25344
  <g g'>1*1/4 % LMMS tick 25392
  <c' c''>1*3/4 % LMMS tick 25440
  <d' d''>1*1/4 % LMMS tick 25584
  <ees' ees''>1*1/4 % LMMS tick 25632
  <c' c''>1*1/4 % LMMS tick 25680
  <g' g''>1*1/1 % LMMS tick 25728
  <aes' aes''>1*1/4 % LMMS tick 25920
  <g' g''>1*1/4 % LMMS tick 25968
  <f' f''>1*3/4 % LMMS tick 26016
  <f' f''>1*1/4 % LMMS tick 26160
  <ees' ees''>1*1/4 % LMMS tick 26208
  <f' f''>1*1/4 % LMMS tick 26256
  g''1*5/8 % LMMS tick 26304
  g''1*1/8 % LMMS tick 26424
  g''1*1/8 % LMMS tick 26448
  g''1*1/16 % LMMS tick 26472
  g''1*1/16 % LMMS tick 26484
  <d' d''>1*1/1 % LMMS tick 26496
  <bes bes'>1*1/1 % LMMS tick 26688
  <c' c''>1*1/1 % LMMS tick 26880
  s1*3/4
  ees'1*1/16 % LMMS tick 27216
  g'1*1/16 % LMMS tick 27228
  c''1*1/16 % LMMS tick 27240
  g''1*1/16 % LMMS tick 27252
  <c' g'>1*3/8 % LMMS tick 27264
  c'1*1/8 % LMMS tick 27336
  c'1*1/4 % LMMS tick 27360
  <c' g'>1*1/4 % LMMS tick 27408
  <c' g' c''>1*1/4 % LMMS tick 27456
  <ees' ees''>1*1/4 % LMMS tick 27504
  <g' c'' g''>1*1/2 % LMMS tick 27552
  <f' f''>1*3/8 % LMMS tick 27648
  <g' g''>1*1/8 % LMMS tick 27720
  <f' c'' f''>1*1/4 % LMMS tick 27744
  <ees' g' ees''>1*1/4 % LMMS tick 27792
  <d' g' d''>1*1/4 % LMMS tick 27840
  <d' g' d''>1*1/4 % LMMS tick 27888
  <bes f' bes'>1*1/2 % LMMS tick 27936
  <c' g'>1*3/8 % LMMS tick 28032
  c'1*1/8 % LMMS tick 28104
  c'1*1/4 % LMMS tick 28128
  <c' g'>1*1/4 % LMMS tick 28176
  <c' g' c''>1*1/4 % LMMS tick 28224
  <ees' ees''>1*1/4 % LMMS tick 28272
  <g' c'' g''>1*1/2 % LMMS tick 28320
  <bes' f''>1*1/4 % LMMS tick 28416
  <bes' f''>1*1/2 % LMMS tick 28464
  <c'' ees'' g'' c'''>1*1/4 % LMMS tick 28560
  <bes' f'' bes''>1*1/2 % LMMS tick 28608
  <f' c''>1*1/4 % LMMS tick 28704
  <aes' ees''>1*1/4 % LMMS tick 28752
  <g' d''>1*1/1 % LMMS tick 28800
  s1*1/1
  c''1*1/8 % LMMS tick 29184
  g''1*1/8 % LMMS tick 29208
  c''1*1/8 % LMMS tick 29232
  g''1*1/8 % LMMS tick 29256
  c''1*1/8 % LMMS tick 29280
  g''1*1/8 % LMMS tick 29304
  c'''1*1/8 % LMMS tick 29328
  g''1*1/8 % LMMS tick 29352
  g''1*1/8 % LMMS tick 29376
  c'''1*1/8 % LMMS tick 29400
  g''1*1/8 % LMMS tick 29424
  c''1*1/8 % LMMS tick 29448
  d''1*1/8 % LMMS tick 29472
  g''1*1/8 % LMMS tick 29496
  f'1*1/8 % LMMS tick 29520
  bes'1*1/8 % LMMS tick 29544
  g''1*1/8 % LMMS tick 29568
  c''1*1/8 % LMMS tick 29592
  g'1*1/8 % LMMS tick 29616
  c''1*1/8 % LMMS tick 29640
  g''1*1/8 % LMMS tick 29664
  g'1*1/8 % LMMS tick 29688
  ees''1*1/8 % LMMS tick 29712
  c''1*1/8 % LMMS tick 29736
  c''1*1/8 % LMMS tick 29760
  g''1*1/8 % LMMS tick 29784
  c''1*1/8 % LMMS tick 29808
  g''1*1/8 % LMMS tick 29832
  c''1*1/8 % LMMS tick 29856
  c'''1*1/8 % LMMS tick 29880
  bes''1*1/8 % LMMS tick 29904
  c''1*1/8 % LMMS tick 29928
  g''1*1/8 % LMMS tick 29952
  f''1*1/8 % LMMS tick 29976
  ees''1*1/8 % LMMS tick 30000
  bes'1*1/8 % LMMS tick 30024
  d''1*1/8 % LMMS tick 30048
  c''1*1/8 % LMMS tick 30072
  bes'1*1/8 % LMMS tick 30096
  f''1*1/8 % LMMS tick 30120
  c''1*1/8 % LMMS tick 30144
  g'1*1/8 % LMMS tick 30168
  c''1*1/8 % LMMS tick 30192
  g''1*1/8 % LMMS tick 30216
  c''1*1/8 % LMMS tick 30240
  g'1*1/8 % LMMS tick 30264
  c''1*1/8 % LMMS tick 30288
  c''1*1/8 % LMMS tick 30312
  aes''1*1/8 % LMMS tick 30336
  c'''1*1/8 % LMMS tick 30360
  g''1*1/8 % LMMS tick 30384
  ees''1*1/8 % LMMS tick 30408
  f''1*1/8 % LMMS tick 30432
  c''1*1/8 % LMMS tick 30456
  f''1*1/8 % LMMS tick 30480
  aes''1*1/8 % LMMS tick 30504
  f''1*1/8 % LMMS tick 30528
  ees''1*1/8 % LMMS tick 30552
  f''1*1/8 % LMMS tick 30576
  d''1*1/8 % LMMS tick 30600
  aes''1*1/8 % LMMS tick 30624
  d''1*1/8 % LMMS tick 30648
  c'''1*1/8 % LMMS tick 30672
  f''1*1/8 % LMMS tick 30696
  g''1*1/8 % LMMS tick 30720
  f''1*1/8 % LMMS tick 30744
  g''1*1/8 % LMMS tick 30768
  c'''1*1/8 % LMMS tick 30792
  g''1*1/8 % LMMS tick 30816
  g''1*1/8 % LMMS tick 30840
  aes''1*1/8 % LMMS tick 30864
  g''1*1/16 % LMMS tick 30888
  aes''1*1/16 % LMMS tick 30900
  g''1*1/8 % LMMS tick 30912
  ees''1*1/8 % LMMS tick 30936
  f''1*1/8 % LMMS tick 30960
  d''1*1/8 % LMMS tick 30984
  f''1*1/8 % LMMS tick 31008
  f''1*1/8 % LMMS tick 31032
  f''1*1/8 % LMMS tick 31056
  d''1*1/8 % LMMS tick 31080
  f''1*1/8 % LMMS tick 31104
  f''1*1/8 % LMMS tick 31128
  f''1*1/8 % LMMS tick 31152
  g''1*1/8 % LMMS tick 31176
  aes''1*1/8 % LMMS tick 31200
  bes''1*1/8 % LMMS tick 31224
  c'''1*1/8 % LMMS tick 31248
  bes''1*1/16 % LMMS tick 31272
  c'''1*1/16 % LMMS tick 31284
  d'''1*1/4 % LMMS tick 31296
  d'''1*1/8 % LMMS tick 31344
  d'''1*1/8 % LMMS tick 31368
  d'''1*1/8 % LMMS tick 31392
  d'''1*1/8 % LMMS tick 31416
  d'''1*1/8 % LMMS tick 31440
  d'''1*1/8 % LMMS tick 31464
  <c' c''>1*1/2 % LMMS tick 31488
  c''1*1/4 % LMMS tick 31584
  c''1*1/4 % LMMS tick 31632
  c''1*1/4 % LMMS tick 31680
  ees''1*1/4 % LMMS tick 31728
  <g' g''>1*1/2 % LMMS tick 31776
  f''1*3/8 % LMMS tick 31872
  g''1*1/8 % LMMS tick 31944
  f''1*1/4 % LMMS tick 31968
  ees''1*1/4 % LMMS tick 32016
  d''1*1/4 % LMMS tick 32064
  d''1*1/4 % LMMS tick 32112
  <bes f' bes'>1*1/2 % LMMS tick 32160
  <c' g' c''>1*1/2 % LMMS tick 32256
  <ees' ees''>1*1/2 % LMMS tick 32352
  <d' d''>1*3/4 % LMMS tick 32448
  bes'1*1/4 % LMMS tick 32592
  <ees' bes' ees''>1*1/2 % LMMS tick 32640
  <aes' ees'' aes''>1*1/2 % LMMS tick 32736
  <g' g''>1*1/1 % LMMS tick 32832
  <g'' c'''>1*1/4 % LMMS tick 33024
  <g'' c'''>1*1/2 % LMMS tick 33072
  d'''1*1/4 % LMMS tick 33168
  <g'' c'''>1*1/2 % LMMS tick 33216
  g''1*1/2 % LMMS tick 33312
  <ees'' aes'' ees'''>1*1/1 % LMMS tick 33408
  <d'' ges'' d'''>1*1/1 % LMMS tick 33600
  <c'' g'' c'''>1*2/1 % LMMS tick 33792
  <c'' c'''>1*1/16 % LMMS tick 34176
  <c'' c'''>1*1/16 % LMMS tick 34188
  <c'' c'''>1*1/8 % LMMS tick 34200
  <c'' c'''>1*1/8 % LMMS tick 34224
  <c'' c'''>1*1/8 % LMMS tick 34248
}

staffAvoiceB = \absolute {
  s1*1/1
  g1*1/2 % LMMS tick 192
  <c' g'>1*3/2 % LMMS tick 288
  s1*3/2
  <c' g'>1*3/2 % LMMS tick 864
  c''1*3/2 % LMMS tick 1152
  bes'1*3/2 % LMMS tick 1440
  s1*10/1
  f'1*3/4 % LMMS tick 3648
  s1*59/4
  c'1*1/2 % LMMS tick 6624
  c'1*1/2 % LMMS tick 6720
  s1*1/2
  f'1*1/2 % LMMS tick 6912
  c''1*1/2 % LMMS tick 7008
  d'1*1/2 % LMMS tick 7104
  s1*9/2
  c''1*3/4 % LMMS tick 8064
  c''1*3/4 % LMMS tick 8208
  s1*9/2
  g,1*1/2 % LMMS tick 9216
  <c g>1*3/2 % LMMS tick 9312
  s1*3/2
  g1*3/2 % LMMS tick 9888
  c'1*3/2 % LMMS tick 10176
  bes1*3/2 % LMMS tick 10464
  s1*9/1
  c1*1/2 % LMMS tick 12480
  s1*2/1
  f1*1/2 % LMMS tick 12960
  s1*9/4
  c'1*3/4 % LMMS tick 13488
  s1*9/4
  ees'1*1/2 % LMMS tick 14064
  s1*5/4
  aes1*1/2 % LMMS tick 14400
  s1*3/4
  f1*3/4 % LMMS tick 14640
  s1*3/4
  aes1*1/2 % LMMS tick 14928
  s1*1/2
  f1*3/4 % LMMS tick 15120
  s1*2/1
  c'1*1/2 % LMMS tick 15648
  c'1*1/2 % LMMS tick 15744
  s1*1/2
  f'1*1/2 % LMMS tick 15936
  c''1*1/2 % LMMS tick 16032
  d'1*1/2 % LMMS tick 16128
  s1*9/2
  c''1*3/4 % LMMS tick 17088
  c''1*3/4 % LMMS tick 17232
  s1*11/1
  bes1*1/2 % LMMS tick 19488
  s1*39/4
  d''1*1/4 % LMMS tick 21456
  bes'1*3/8 % LMMS tick 21504
  c''1*1/8 % LMMS tick 21576
  c''1*1/2 % LMMS tick 21600
  s1*11/4
  ees''1*1/4 % LMMS tick 22224
  d''1*3/8 % LMMS tick 22272
  bes'1*1/8 % LMMS tick 22344
  c''1*1/2 % LMMS tick 22368
  s1*57/4
  c'''1*1/8 % LMMS tick 25200
  bes''1*1/8 % LMMS tick 25224
  g'''1*1/8 % LMMS tick 25248
  f'''1*1/16 % LMMS tick 25272
  ees'''1*1/16 % LMMS tick 25284
  d'''1*1/8 % LMMS tick 25296
  d'''1*1/16 % LMMS tick 25320
  d'''1*1/16 % LMMS tick 25332
  s1*9/4
  c'''1*1/8 % LMMS tick 25776
  g''1*1/8 % LMMS tick 25800
  ees'''1*1/8 % LMMS tick 25824
  d'''1*1/16 % LMMS tick 25848
  c'''1*1/16 % LMMS tick 25860
  bes''1*1/8 % LMMS tick 25872
  bes''1*1/16 % LMMS tick 25896
  bes''1*1/16 % LMMS tick 25908
  s1*3/4
  aes''1*1/8 % LMMS tick 26064
  f''1*1/8 % LMMS tick 26088
  aes''1*1/8 % LMMS tick 26112
  g''1*1/16 % LMMS tick 26136
  f''1*1/16 % LMMS tick 26148
  s1*3/4
  g'1*1/1 % LMMS tick 26304
  s1*35/8
  g'1*3/8 % LMMS tick 27336
  s1*1/1
  c'''1*1/8 % LMMS tick 27600
  c'''1*1/8 % LMMS tick 27624
  s1*7/4
  bes''1*1/8 % LMMS tick 27984
  aes''1*1/8 % LMMS tick 28008
  s1*3/8
  g'1*3/8 % LMMS tick 28104
  s1*1/1
  c'''1*1/8 % LMMS tick 28368
  ees'''1*1/8 % LMMS tick 28392
  bes''1*3/4 % LMMS tick 28416
  s1*11/8
  c'1*1/16 % LMMS tick 28824
  g'1*1/16 % LMMS tick 28836
  bes'1*1/16 % LMMS tick 28848
  d''1*13/192 % LMMS tick 28860
  s1*11/192
  bes'1*1/16 % LMMS tick 28884
  c''1*1/16 % LMMS tick 28896
  bes'1*1/16 % LMMS tick 28908
  aes'1*1/16 % LMMS tick 28920
  g'1*1/16 % LMMS tick 28932
  f'1*1/16 % LMMS tick 28944
  ees'1*1/16 % LMMS tick 28956
  d'1*1/16 % LMMS tick 28968
  c'1*1/16 % LMMS tick 28980
  s1*27/2
  c'1*1/2 % LMMS tick 31584
  c'1*1/2 % LMMS tick 31680
  s1*1/2
  f'1*1/2 % LMMS tick 31872
  c''1*1/2 % LMMS tick 31968
  d'1*1/2 % LMMS tick 32064
  s1*9/2
  c''1*3/4 % LMMS tick 33024
  c''1*3/4 % LMMS tick 33168
}

staffAvoiceC = \absolute {
  s1*69/2
  g'1*1/1 % LMMS tick 6624
  s1*1/1
  f'1*1/1 % LMMS tick 7008
  s1*44/1
  g'1*1/1 % LMMS tick 15648
  s1*1/1
  f'1*1/1 % LMMS tick 16032
  s1*211/4
  f''1*1/8 % LMMS tick 26352
  ees''1*1/8 % LMMS tick 26376
  f''1*1/8 % LMMS tick 26400
  s1*51/4
  c''1*1/16 % LMMS tick 28872
  s1*225/16
  g'1*1/1 % LMMS tick 31584
  s1*1/1
  f'1*1/1 % LMMS tick 31968
}

staffBvoiceA = \absolute {
  s1*15/4
  c1*9/4 % LMMS tick 720
  s1*3/4
  g1*9/4 % LMMS tick 1296
  <d g>1*1/1 % LMMS tick 1728
  <d a>1*1/1 % LMMS tick 1920
  <bes, bes>1*1/1 % LMMS tick 2112
  <c g>1*1/1 % LMMS tick 2304
  c1*1/4 % LMMS tick 2496
  g1*1/4 % LMMS tick 2544
  c1*1/4 % LMMS tick 2592
  g1*1/4 % LMMS tick 2640
  c1*1/4 % LMMS tick 2688
  f1*1/4 % LMMS tick 2736
  c1*1/4 % LMMS tick 2784
  f1*1/4 % LMMS tick 2832
  c1*3/8 % LMMS tick 2880
  g1*1/8 % LMMS tick 2952
  c1*1/4 % LMMS tick 2976
  ees1*1/4 % LMMS tick 3024
  c1*1/4 % LMMS tick 3072
  f1*1/4 % LMMS tick 3120
  c1*1/4 % LMMS tick 3168
  d1*1/4 % LMMS tick 3216
  c1*1/4 % LMMS tick 3264
  g1*1/4 % LMMS tick 3312
  c1*1/4 % LMMS tick 3360
  f1*1/4 % LMMS tick 3408
  c1*1/4 % LMMS tick 3456
  ees1*1/4 % LMMS tick 3504
  c1*1/4 % LMMS tick 3552
  d1*1/4 % LMMS tick 3600
  c1*1/4 % LMMS tick 3648
  g1*1/4 % LMMS tick 3696
  c1*1/4 % LMMS tick 3744
  ees1*1/4 % LMMS tick 3792
  c1*1/4 % LMMS tick 3840
  ees1*1/4 % LMMS tick 3888
  c1*1/4 % LMMS tick 3936
  ees1*1/4 % LMMS tick 3984
  c1*1/4 % LMMS tick 4032
  g1*1/4 % LMMS tick 4080
  c1*1/4 % LMMS tick 4128
  ees1*1/4 % LMMS tick 4176
  c1*1/2 % LMMS tick 4224
  g1*1/4 % LMMS tick 4320
  c1*1/4 % LMMS tick 4368
  c1*1/2 % LMMS tick 4416
  g1*1/4 % LMMS tick 4512
  c1*1/4 % LMMS tick 4560
  c1*1/2 % LMMS tick 4608
  g1*1/4 % LMMS tick 4704
  c1*1/4 % LMMS tick 4752
  c1*1/2 % LMMS tick 4800
  aes1*1/4 % LMMS tick 4896
  c1*1/4 % LMMS tick 4944
  c1*1/2 % LMMS tick 4992
  f1*1/4 % LMMS tick 5088
  c1*1/4 % LMMS tick 5136
  c1*1/2 % LMMS tick 5184
  d1*1/4 % LMMS tick 5280
  c1*1/4 % LMMS tick 5328
  g1*1/2 % LMMS tick 5376
  c'1*1/4 % LMMS tick 5472
  g1*1/4 % LMMS tick 5520
  g1*1/2 % LMMS tick 5568
  s1*1/4
  g1*1/4 % LMMS tick 5712
  g1*1/2 % LMMS tick 5760
  c'1*1/4 % LMMS tick 5856
  g1*1/4 % LMMS tick 5904
  g1*1/4 % LMMS tick 5952
  g1*1/4 % LMMS tick 6000
  g1*1/2 % LMMS tick 6048
  aes1*1/2 % LMMS tick 6144
  bes1*1/4 % LMMS tick 6240
  bes1*1/4 % LMMS tick 6288
  bes1*1/4 % LMMS tick 6336
  bes1*1/4 % LMMS tick 6384
  bes1*1/4 % LMMS tick 6432
  b1*1/4 % LMMS tick 6480
  c1*1/4 % LMMS tick 6528
  g1*1/4 % LMMS tick 6576
  c1*1/4 % LMMS tick 6624
  g1*1/4 % LMMS tick 6672
  c1*1/4 % LMMS tick 6720
  f1*1/4 % LMMS tick 6768
  c1*1/4 % LMMS tick 6816
  f1*1/4 % LMMS tick 6864
  c1*3/8 % LMMS tick 6912
  g1*1/8 % LMMS tick 6984
  c1*1/4 % LMMS tick 7008
  aes1*1/4 % LMMS tick 7056
  c1*1/4 % LMMS tick 7104
  f1*1/4 % LMMS tick 7152
  c1*1/4 % LMMS tick 7200
  d1*1/4 % LMMS tick 7248
  c1*1/4 % LMMS tick 7296
  g1*1/4 % LMMS tick 7344
  c1*1/4 % LMMS tick 7392
  g1*1/4 % LMMS tick 7440
  <c g>1*1/1 % LMMS tick 7488
  <ees bes>1*1/1 % LMMS tick 7680
  <g c'>1*1/1 % LMMS tick 7872
  c'1*3/4 % LMMS tick 8064
  c'1*1/4 % LMMS tick 8208
  c'1*1/4 % LMMS tick 8256
  c'1*1/4 % LMMS tick 8304
  g1*1/4 % LMMS tick 8352
  g1*1/4 % LMMS tick 8400
  ees'1*1/4 % LMMS tick 8448
  ees'1*1/4 % LMMS tick 8496
  ees'1*1/4 % LMMS tick 8544
  ees'1*1/4 % LMMS tick 8592
  d'1*1/4 % LMMS tick 8640
  d'1*1/4 % LMMS tick 8688
  d'1*1/4 % LMMS tick 8736
  d'1*1/4 % LMMS tick 8784
  c'1*1/4 % LMMS tick 8832
  c'1*1/4 % LMMS tick 8880
  c'1*1/4 % LMMS tick 8928
  c'1*1/4 % LMMS tick 8976
  c'1*1/2 % LMMS tick 9024
  c'1*1/2 % LMMS tick 9120
  c,1*1/8 % LMMS tick 9216
  s1*1/8
  c,1*1/8 % LMMS tick 9264
  s1*1/8
  c,1*1/8 % LMMS tick 9312
  s1*1/8
  c,1*1/8 % LMMS tick 9360
  s1*1/8
  c,1*1/8 % LMMS tick 9408
  s1*1/8
  c,1*1/8 % LMMS tick 9456
  s1*1/8
  c,1*1/8 % LMMS tick 9504
  s1*1/8
  c,1*1/8 % LMMS tick 9552
  g,1*1/4 % LMMS tick 9576
  g,1*1/4 % LMMS tick 9624
  g,1*1/4 % LMMS tick 9672
  g,1*1/4 % LMMS tick 9720
  s1*1/8
  g,1*1/8 % LMMS tick 9792
  s1*1/8
  g,1*1/8 % LMMS tick 9840
  s1*1/8
  g,1*1/8 % LMMS tick 9888
  s1*1/8
  <g, c>1*1/8 % LMMS tick 9936
  s1*1/8
  <g, c>1*1/8 % LMMS tick 9984
  s1*1/8
  <g, c>1*1/8 % LMMS tick 10032
  s1*1/8
  <g, c>1*1/8 % LMMS tick 10080
  s1*1/8
  <g, d>1*1/8 % LMMS tick 10128
  s1*1/8
  d1*1/8 % LMMS tick 10176
  d1*1/8 % LMMS tick 10200
  d1*1/8 % LMMS tick 10224
  d1*1/8 % LMMS tick 10248
  d1*1/8 % LMMS tick 10272
  d1*1/8 % LMMS tick 10296
  d1*1/8 % LMMS tick 10320
  d1*1/8 % LMMS tick 10344
  d1*1/8 % LMMS tick 10368
  d1*1/8 % LMMS tick 10392
  d1*1/8 % LMMS tick 10416
  d1*1/8 % LMMS tick 10440
  g,1*1/8 % LMMS tick 10464
  g,1*1/8 % LMMS tick 10488
  f,1*1/8 % LMMS tick 10512
  f,1*1/8 % LMMS tick 10536
  bes,1*1/8 % LMMS tick 10560
  bes,1*1/8 % LMMS tick 10584
  aes,1*1/8 % LMMS tick 10608
  aes,1*1/8 % LMMS tick 10632
  c1*1/8 % LMMS tick 10656
  c1*1/8 % LMMS tick 10680
  c1*1/8 % LMMS tick 10704
  c1*1/8 % LMMS tick 10728
  d,1*1/8 % LMMS tick 10752
  g,1*1/8 % LMMS tick 10776
  d,1*1/8 % LMMS tick 10800
  g,1*1/8 % LMMS tick 10824
  c,1*1/8 % LMMS tick 10848
  g,1*1/8 % LMMS tick 10872
  c,1*1/8 % LMMS tick 10896
  g,1*1/8 % LMMS tick 10920
  d,1*1/8 % LMMS tick 10944
  a,1*1/8 % LMMS tick 10968
  c,1*1/8 % LMMS tick 10992
  a,1*1/8 % LMMS tick 11016
  d,1*1/8 % LMMS tick 11040
  a,1*1/8 % LMMS tick 11064
  c,1*1/8 % LMMS tick 11088
  a,1*1/8 % LMMS tick 11112
  bes,,1*1/8 % LMMS tick 11136
  f,1*1/8 % LMMS tick 11160
  bes,,1*1/8 % LMMS tick 11184
  f,1*1/8 % LMMS tick 11208
  bes,,1*1/8 % LMMS tick 11232
  ees,1*1/8 % LMMS tick 11256
  bes,,1*1/8 % LMMS tick 11280
  ees,1*1/8 % LMMS tick 11304
  <c, g,>1*1/1 % LMMS tick 11328
  <c,, c,>1*1/2 % LMMS tick 11520
  <g,, g,>1*1/2 % LMMS tick 11616
  <c,, c,>1*1/2 % LMMS tick 11712
  <g,, g,>1*1/2 % LMMS tick 11808
  <f,, f,>1*1/2 % LMMS tick 11904
  <f,, f,>1*1/2 % LMMS tick 12000
  <d,, d,>1*1/2 % LMMS tick 12096
  <bes,,, bes,,>1*1/2 % LMMS tick 12192
  <bes,,, bes,,>1*1/2 % LMMS tick 12288
  <g,, g,>1*1/2 % LMMS tick 12384
  <c,, c,>1*1/2 % LMMS tick 12480
  <c, c>1*1/2 % LMMS tick 12576
  <bes,, bes,>1*1/2 % LMMS tick 12672
  <bes,, bes,>1*1/2 % LMMS tick 12768
  <g,, g,>1*1/2 % LMMS tick 12864
  <f,, f,>1*1/2 % LMMS tick 12960
  <g,, g,>1*1/2 % LMMS tick 13056
  c,1*1/2 % LMMS tick 13152
  c,1*1/2 % LMMS tick 13248
  c,1*1/2 % LMMS tick 13344
  <g,, g,>1*1/2 % LMMS tick 13440
  c,1*1/2 % LMMS tick 13536
  <g,, g,>1*1/2 % LMMS tick 13632
  c,1*1/2 % LMMS tick 13728
  c,1*1/2 % LMMS tick 13824
  c,1*1/2 % LMMS tick 13920
  <aes,, aes,>1*1/2 % LMMS tick 14016
  c,1*1/2 % LMMS tick 14112
  c,1*1/2 % LMMS tick 14208
  c,1*1/2 % LMMS tick 14304
  aes,,1*1/2 % LMMS tick 14400
  c,1*1/2 % LMMS tick 14496
  c,1*1/2 % LMMS tick 14592
  aes,1*1/2 % LMMS tick 14688
  g,1*1/2 % LMMS tick 14784
  g,1*1/2 % LMMS tick 14880
  f,1*1/2 % LMMS tick 14976
  f,1*1/2 % LMMS tick 15072
  f,1*1/2 % LMMS tick 15168
  aes,1*1/2 % LMMS tick 15264
  d1*1/2 % LMMS tick 15360
  g1*1/4 % LMMS tick 15456
  g1*1/4 % LMMS tick 15504
  c1*1/4 % LMMS tick 15552
  g1*1/4 % LMMS tick 15600
  c1*1/4 % LMMS tick 15648
  g1*1/4 % LMMS tick 15696
  c1*1/4 % LMMS tick 15744
  f1*1/4 % LMMS tick 15792
  c1*1/4 % LMMS tick 15840
  f1*1/4 % LMMS tick 15888
  c1*3/8 % LMMS tick 15936
  g1*1/8 % LMMS tick 16008
  c1*1/4 % LMMS tick 16032
  aes1*1/4 % LMMS tick 16080
  c1*1/4 % LMMS tick 16128
  f1*1/4 % LMMS tick 16176
  c1*1/4 % LMMS tick 16224
  d1*1/4 % LMMS tick 16272
  c1*1/4 % LMMS tick 16320
  g1*1/4 % LMMS tick 16368
  c1*1/4 % LMMS tick 16416
  g1*1/4 % LMMS tick 16464
  <c g>1*1/1 % LMMS tick 16512
  <ees bes>1*1/1 % LMMS tick 16704
  <g c'>1*1/1 % LMMS tick 16896
  c'1*3/4 % LMMS tick 17088
  c'1*1/4 % LMMS tick 17232
  c'1*1/4 % LMMS tick 17280
  c'1*1/4 % LMMS tick 17328
  g1*1/4 % LMMS tick 17376
  g1*1/4 % LMMS tick 17424
  ees'1*1/4 % LMMS tick 17472
  ees'1*1/4 % LMMS tick 17520
  ees'1*1/4 % LMMS tick 17568
  ees'1*1/4 % LMMS tick 17616
  d'1*1/4 % LMMS tick 17664
  d'1*1/4 % LMMS tick 17712
  d'1*1/4 % LMMS tick 17760
  d'1*1/4 % LMMS tick 17808
  <c c'>1*2/1 % LMMS tick 17856
  c1*1/2 % LMMS tick 18240
  <ees g>1*1/1 % LMMS tick 18336
  <ees g>1*1/2 % LMMS tick 18528
  <ees f>1*1/2 % LMMS tick 18624
  <c ees g>1*1/1 % LMMS tick 18720
  c1*1/2 % LMMS tick 18912
  <c aes>1*3/4 % LMMS tick 19008
  <f aes>1*3/4 % LMMS tick 19152
  <c g>1*1/1 % LMMS tick 19296
  ees1*1/2 % LMMS tick 19488
  f1*3/4 % LMMS tick 19584
  <aes, c>1*3/4 % LMMS tick 19728
  <ees g>1*1/1 % LMMS tick 19872
  <c f>1*1/2 % LMMS tick 20064
  <aes, d>1*3/4 % LMMS tick 20160
  <g, d>1*1/4 % LMMS tick 20304
  <c ees g>1*1/2 % LMMS tick 20352
  <aes, d>1*1/2 % LMMS tick 20448
  <c g>1*3/2 % LMMS tick 20544
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 20928
  <c, g,>1*1/8 % LMMS tick 21000
  <c, g,>1*1/4 % LMMS tick 21024
  <c, g,>1*1/4 % LMMS tick 21072
  <c, g,>1*1/4 % LMMS tick 21120
  <c, g,>1*1/4 % LMMS tick 21168
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 21312
  <c, g,>1*1/8 % LMMS tick 21384
  <c, g,>1*1/4 % LMMS tick 21408
  <c, g,>1*1/4 % LMMS tick 21456
  <c, g,>1*1/4 % LMMS tick 21504
  <c, g,>1*1/4 % LMMS tick 21552
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 21696
  <c, g,>1*1/8 % LMMS tick 21768
  <c, g,>1*1/4 % LMMS tick 21792
  <c, g,>1*1/4 % LMMS tick 21840
  <c, g,>1*1/4 % LMMS tick 21888
  <c, g,>1*1/4 % LMMS tick 21936
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 22080
  <c, g,>1*1/8 % LMMS tick 22152
  <c, g,>1*1/4 % LMMS tick 22176
  <c, g,>1*1/4 % LMMS tick 22224
  <c, g,>1*1/4 % LMMS tick 22272
  <c, g,>1*1/4 % LMMS tick 22320
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 22464
  <c, g,>1*1/8 % LMMS tick 22536
  <c, g,>1*1/4 % LMMS tick 22560
  <c, g,>1*1/4 % LMMS tick 22608
  <c, g,>1*1/4 % LMMS tick 22656
  <c, g,>1*1/4 % LMMS tick 22704
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 22848
  <c, g,>1*1/8 % LMMS tick 22920
  <c, g,>1*1/4 % LMMS tick 22944
  <c, g,>1*1/4 % LMMS tick 22992
  <c, g,>1*1/4 % LMMS tick 23040
  <c, g,>1*1/4 % LMMS tick 23088
  s1*1/2
  <c, g,>1*3/8 % LMMS tick 23232
  <c, g,>1*1/8 % LMMS tick 23304
  <c, g,>1*1/4 % LMMS tick 23328
  <c, g,>1*1/4 % LMMS tick 23376
  <c, g,>1*1/8 % LMMS tick 23424
  g,1*1/8 % LMMS tick 23448
  g,1*1/8 % LMMS tick 23472
  g,1*1/8 % LMMS tick 23496
  g,1*1/8 % LMMS tick 23520
  c1*1/8 % LMMS tick 23544
  ees1*1/8 % LMMS tick 23568
  g1*1/8 % LMMS tick 23592
  g,1*1/1 % LMMS tick 23616
  c1*1/1 % LMMS tick 23808
  d1*1/2 % LMMS tick 24000
  bes,1*1/2 % LMMS tick 24096
  c1*1/1 % LMMS tick 24192
  s1*2/1
  g,,1*1/16 % LMMS tick 24768
  g,1*1/16 % LMMS tick 24780
  g,,1*1/16 % LMMS tick 24792
  g,1*1/16 % LMMS tick 24804
  g,,1*1/16 % LMMS tick 24816
  g,1*1/16 % LMMS tick 24828
  g,,1*1/8 % LMMS tick 24840
  c1*1/8 % LMMS tick 24864
  g,1*1/8 % LMMS tick 24888
  c1*1/8 % LMMS tick 24912
  g,1*1/8 % LMMS tick 24936
  d1*1/8 % LMMS tick 24960
  g,1*1/8 % LMMS tick 24984
  <c, c>1*1/8 % LMMS tick 25008
  bes,1*1/8 % LMMS tick 25032
  <d, g,>1*1/2 % LMMS tick 25056
  <c, c>1*1/4 % LMMS tick 25152
  s1*1/8
  <c, c>1*1/8 % LMMS tick 25224
  s1*1/8
  <c, c>1*1/16 % LMMS tick 25272
  s1*1/16
  <c, c>1*1/16 % LMMS tick 25296
  s1*1/16
  <c, c>1*1/16 % LMMS tick 25320
  s1*1/16
  g,,1*1/16 % LMMS tick 25344
  g,1*1/16 % LMMS tick 25356
  g,,1*1/16 % LMMS tick 25368
  g,1*1/16 % LMMS tick 25380
  g,,1*1/16 % LMMS tick 25392
  g,1*1/16 % LMMS tick 25404
  g,,1*1/8 % LMMS tick 25416
  c1*1/8 % LMMS tick 25440
  g,1*1/8 % LMMS tick 25464
  c1*1/8 % LMMS tick 25488
  g,1*1/8 % LMMS tick 25512
  ees1*1/8 % LMMS tick 25536
  g,1*1/8 % LMMS tick 25560
  d1*1/8 % LMMS tick 25584
  c1*1/8 % LMMS tick 25608
  <d, g,>1*1/2 % LMMS tick 25632
  <g, g>1*1/4 % LMMS tick 25728
  s1*1/8
  <g, g>1*1/8 % LMMS tick 25800
  s1*1/8
  <g, g>1*1/16 % LMMS tick 25848
  s1*1/16
  <g, g>1*1/16 % LMMS tick 25872
  s1*1/16
  <g, g>1*1/16 % LMMS tick 25896
  s1*1/16
  <aes, ees aes>1*5/4 % LMMS tick 25920
  <f, c f>1*3/4 % LMMS tick 26160
  g1*1/4 % LMMS tick 26304
  c1*1/4 % LMMS tick 26352
  g1*1/4 % LMMS tick 26400
  g,1*1/4 % LMMS tick 26448
  d1*1/4 % LMMS tick 26496
  g,1*1/4 % LMMS tick 26544
  d1*1/4 % LMMS tick 26592
  d,1*1/4 % LMMS tick 26640
  bes,1*1/4 % LMMS tick 26688
  ees,1*1/4 % LMMS tick 26736
  bes,1*1/4 % LMMS tick 26784
  bes,,1*1/4 % LMMS tick 26832
  c1*1/4 % LMMS tick 26880
  g,1*1/8 % LMMS tick 26928
  c1*1/8 % LMMS tick 26952
  f1*1/4 % LMMS tick 26976
  ees1*1/8 % LMMS tick 27024
  d1*1/8 % LMMS tick 27048
  c1*1/8 % LMMS tick 27072
  ees1*1/8 % LMMS tick 27096
  g1*1/8 % LMMS tick 27120
  c'1*1/8 % LMMS tick 27144
  c1*1/16 % LMMS tick 27168
  ees1*1/16 % LMMS tick 27180
  g1*1/16 % LMMS tick 27192
  c'1*1/16 % LMMS tick 27204
  s1*1/4
  <c, c>1*1/1 % LMMS tick 27264
  c1*1/1 % LMMS tick 27456
  <f, f>1*1/1 % LMMS tick 27648
  <d, d>1*1/2 % LMMS tick 27840
  <bes,, bes,>1*1/2 % LMMS tick 27936
  <c, c>1*1/1 % LMMS tick 28032
  c1*1/2 % LMMS tick 28224
  <g, g>1*1/2 % LMMS tick 28320
  <bes,, bes,>1*1/1 % LMMS tick 28416
  bes,1*1/2 % LMMS tick 28608
  c1*1/8 % LMMS tick 28704
  g,1*1/8 % LMMS tick 28728
  g1*1/8 % LMMS tick 28752
  ees1*1/8 % LMMS tick 28776
  <g, c>1*1/1 % LMMS tick 28800
  bes1*1/8 % LMMS tick 28992
  aes1*1/16 % LMMS tick 29016
  g1*1/16 % LMMS tick 29028
  f1*1/8 % LMMS tick 29040
  ees1*1/16 % LMMS tick 29064
  f1*1/16 % LMMS tick 29076
  g1*1/2 % LMMS tick 29088
  <g, c g>1*1/2 % LMMS tick 29184
  <c g c'>1*3/4 % LMMS tick 29280
  <c c'>1*1/4 % LMMS tick 29424
  <d d'>1*1/4 % LMMS tick 29472
  <bes, bes>1*1/4 % LMMS tick 29520
  <c g c'>1*1/1 % LMMS tick 29568
  <g, g>1*1/2 % LMMS tick 29760
  <c g c'>1*3/4 % LMMS tick 29856
  <ees ees'>1*1/4 % LMMS tick 30000
  <d d'>1*1/4 % LMMS tick 30048
  <bes, bes>1*1/4 % LMMS tick 30096
  <c g c'>1*1/1 % LMMS tick 30144
  <aes aes'>1*1/4 % LMMS tick 30336
  <g g'>1*1/4 % LMMS tick 30384
  <f c' f'>1*3/4 % LMMS tick 30432
  <f f'>1*1/4 % LMMS tick 30576
  <aes aes'>1*1/4 % LMMS tick 30624
  <c' c''>1*1/4 % LMMS tick 30672
  <g g'>1*3/4 % LMMS tick 30720
  <aes aes'>1*1/4 % LMMS tick 30864
  <g g'>1*1/4 % LMMS tick 30912
  <f f'>1*1/2 % LMMS tick 30960
  <f f'>1*1/4 % LMMS tick 31056
  <f f'>1*1/2 % LMMS tick 31104
  aes1*1/4 % LMMS tick 31200
  <c' c''>1*1/4 % LMMS tick 31248
  d'1*1/4 % LMMS tick 31296
  c'1*1/4 % LMMS tick 31344
  d'1*1/8 % LMMS tick 31392
  d'1*1/8 % LMMS tick 31416
  d'1*1/8 % LMMS tick 31440
  d'1*1/8 % LMMS tick 31464
  c,1*1/8 % LMMS tick 31488
  g,1*1/8 % LMMS tick 31512
  c1*1/8 % LMMS tick 31536
  bes,1*1/16 % LMMS tick 31560
  g,1*1/16 % LMMS tick 31572
  c,1*1/8 % LMMS tick 31584
  g,1*1/8 % LMMS tick 31608
  c1*1/8 % LMMS tick 31632
  bes,1*1/16 % LMMS tick 31656
  g,1*1/16 % LMMS tick 31668
  g,1*1/8 % LMMS tick 31680
  c1*1/8 % LMMS tick 31704
  ees1*1/8 % LMMS tick 31728
  f1*1/16 % LMMS tick 31752
  ees1*1/16 % LMMS tick 31764
  g1*1/8 % LMMS tick 31776
  c'1*1/8 % LMMS tick 31800
  g1*1/8 % LMMS tick 31824
  f1*1/16 % LMMS tick 31848
  g1*1/16 % LMMS tick 31860
  f1*1/8 % LMMS tick 31872
  ees1*1/8 % LMMS tick 31896
  f1*1/8 % LMMS tick 31920
  g1*1/16 % LMMS tick 31944
  f1*1/16 % LMMS tick 31956
  f1*1/8 % LMMS tick 31968
  g1*1/8 % LMMS tick 31992
  f1*1/8 % LMMS tick 32016
  ees1*1/16 % LMMS tick 32040
  f1*1/16 % LMMS tick 32052
  d1*1/8 % LMMS tick 32064
  bes,1*1/8 % LMMS tick 32088
  d1*1/8 % LMMS tick 32112
  c1*1/16 % LMMS tick 32136
  d1*1/16 % LMMS tick 32148
  bes,1*1/8 % LMMS tick 32160
  f,1*1/8 % LMMS tick 32184
  bes,1*1/8 % LMMS tick 32208
  c1*1/16 % LMMS tick 32232
  bes,1*1/16 % LMMS tick 32244
  c,1*1/8 % LMMS tick 32256
  g,1*1/8 % LMMS tick 32280
  c1*1/8 % LMMS tick 32304
  g,1*1/16 % LMMS tick 32328
  c1*1/16 % LMMS tick 32340
  ees1*1/8 % LMMS tick 32352
  ees,1*1/8 % LMMS tick 32376
  ees1*1/8 % LMMS tick 32400
  d1*1/16 % LMMS tick 32424
  c1*1/16 % LMMS tick 32436
  d1*1/8 % LMMS tick 32448
  d,1*1/8 % LMMS tick 32472
  d1*1/8 % LMMS tick 32496
  ees1*1/16 % LMMS tick 32520
  d1*1/16 % LMMS tick 32532
  d1*1/8 % LMMS tick 32544
  c1*1/8 % LMMS tick 32568
  bes,1*1/8 % LMMS tick 32592
  c1*1/16 % LMMS tick 32616
  d1*1/16 % LMMS tick 32628
  ees1*1/8 % LMMS tick 32640
  bes1*1/8 % LMMS tick 32664
  g1*1/8 % LMMS tick 32688
  ees1*1/16 % LMMS tick 32712
  g1*1/16 % LMMS tick 32724
  aes1*1/8 % LMMS tick 32736
  ees1*1/8 % LMMS tick 32760
  aes1*1/8 % LMMS tick 32784
  g1*1/16 % LMMS tick 32808
  aes1*1/16 % LMMS tick 32820
  g1*1/8 % LMMS tick 32832
  g1*1/8 % LMMS tick 32856
  d1*1/8 % LMMS tick 32880
  g1*1/16 % LMMS tick 32904
  g1*1/16 % LMMS tick 32916
  g1*1/8 % LMMS tick 32928
  g1*1/8 % LMMS tick 32952
  g1*1/8 % LMMS tick 32976
  g1*1/8 % LMMS tick 33000
  <c c'>1*1/4 % LMMS tick 33024
  g1*1/8 % LMMS tick 33072
  g1*1/8 % LMMS tick 33096
  <c c'>1*1/4 % LMMS tick 33120
  <d g d'>1*1/4 % LMMS tick 33168
  c1*1/8 % LMMS tick 33216
  ees1*1/8 % LMMS tick 33240
  g1*1/8 % LMMS tick 33264
  bes1*1/8 % LMMS tick 33288
  c'1*1/8 % LMMS tick 33312
  ees'1*1/8 % LMMS tick 33336
  g'1*1/8 % LMMS tick 33360
  c''1*1/8 % LMMS tick 33384
  ees,1*1/8 % LMMS tick 33408
  g,1*1/8 % LMMS tick 33432
  bes,1*1/8 % LMMS tick 33456
  c1*1/8 % LMMS tick 33480
  ees1*1/8 % LMMS tick 33504
  g1*1/8 % LMMS tick 33528
  c'1*1/8 % LMMS tick 33552
  ees'1*1/8 % LMMS tick 33576
  d,1*1/8 % LMMS tick 33600
  f,1*1/8 % LMMS tick 33624
  aes,1*1/8 % LMMS tick 33648
  bes,1*1/8 % LMMS tick 33672
  d1*1/8 % LMMS tick 33696
  f1*1/8 % LMMS tick 33720
  bes1*1/8 % LMMS tick 33744
  d'1*1/8 % LMMS tick 33768
  c,1*1/8 % LMMS tick 33792
  ees,1*1/8 % LMMS tick 33816
  g,1*1/8 % LMMS tick 33840
  c1*1/8 % LMMS tick 33864
  ees1*1/8 % LMMS tick 33888
  g1*1/8 % LMMS tick 33912
  bes1*1/4 % LMMS tick 33936
  c'1*1/1 % LMMS tick 33984
  c'1*1/16 % LMMS tick 34176
  c'1*1/16 % LMMS tick 34188
  c'1*1/8 % LMMS tick 34200
  c'1*1/8 % LMMS tick 34224
  c'1*1/8 % LMMS tick 34248
}

staffBvoiceB = \absolute {
  s1*4/1
  g1*1/2 % LMMS tick 768
  s1*19/8
  d'1*17/8 % LMMS tick 1320
  s1*23/2
  f1*1/2 % LMMS tick 3936
  g1*1/1 % LMMS tick 4032
  s1*179/24
  c'1*1/4 % LMMS tick 5656
  s1*241/24
  bes1*1/4 % LMMS tick 7632
  s1*7/2
  g'1*1/2 % LMMS tick 8352
  ees1*1/2 % LMMS tick 8448
  ees1*1/2 % LMMS tick 8544
  d1*1/1 % LMMS tick 8640
  c1*2/1 % LMMS tick 8832
  s1*2/1
  c,1*1/4 % LMMS tick 9600
  c,1*1/4 % LMMS tick 9648
  c,1*1/4 % LMMS tick 9696
  c,1*1/4 % LMMS tick 9744
  g,1*1/2 % LMMS tick 9792
  c1*3/2 % LMMS tick 9888
  g,1*1/4 % LMMS tick 10176
  g,1*1/4 % LMMS tick 10224
  g,1*1/4 % LMMS tick 10272
  g,1*1/4 % LMMS tick 10320
  g,1*1/4 % LMMS tick 10368
  s1*105/4
  d1*1/2 % LMMS tick 15456
  s1*19/2
  g'1*1/2 % LMMS tick 17376
  ees1*1/2 % LMMS tick 17472
  ees1*1/2 % LMMS tick 17568
  d1*1/1 % LMMS tick 17664
  s1*10/1
  c1*1/4 % LMMS tick 19776
  s1*105/4
  c,1*1/2 % LMMS tick 24864
  s1*5/2
  c,1*1/2 % LMMS tick 25440
  s1*5/2
  f1*3/4 % LMMS tick 26016
  s1*3/4
  g,1*1/1 % LMMS tick 26304
  d,1*1/1 % LMMS tick 26496
  bes,,1*1/1 % LMMS tick 26688
  c,1*1/1 % LMMS tick 26880
  s1*9/8
  g,1*1/8 % LMMS tick 27288
  g1*1/8 % LMMS tick 27312
  c1*1/8 % LMMS tick 27336
  s1*1/8
  g,1*1/8 % LMMS tick 27384
  g1*1/8 % LMMS tick 27408
  c1*1/8 % LMMS tick 27432
  s1*1/8
  g,1*1/8 % LMMS tick 27480
  ees1*1/8 % LMMS tick 27504
  c1*1/8 % LMMS tick 27528
  <g, g>1*1/8 % LMMS tick 27552
  g,1*1/8 % LMMS tick 27576
  c1*1/8 % LMMS tick 27600
  g1*1/8 % LMMS tick 27624
  s1*1/8
  bes,1*1/8 % LMMS tick 27672
  bes1*1/8 % LMMS tick 27696
  f1*1/8 % LMMS tick 27720
  bes,1*1/8 % LMMS tick 27744
  ees1*1/8 % LMMS tick 27768
  aes1*1/8 % LMMS tick 27792
  ees1*1/8 % LMMS tick 27816
  s1*1/8
  aes,1*1/8 % LMMS tick 27864
  g1*1/8 % LMMS tick 27888
  d1*1/8 % LMMS tick 27912
  s1*1/8
  f,1*1/8 % LMMS tick 27960
  f1*1/8 % LMMS tick 27984
  bes,1*1/8 % LMMS tick 28008
  s1*1/8
  g,1*1/8 % LMMS tick 28056
  g1*1/8 % LMMS tick 28080
  c1*1/8 % LMMS tick 28104
  s1*1/8
  g,1*1/8 % LMMS tick 28152
  g1*1/8 % LMMS tick 28176
  c1*1/8 % LMMS tick 28200
  s1*1/8
  c1*1/8 % LMMS tick 28248
  bes,1*1/8 % LMMS tick 28272
  bes1*1/8 % LMMS tick 28296
  s1*1/8
  c1*1/8 % LMMS tick 28344
  c'1*1/8 % LMMS tick 28368
  g1*1/8 % LMMS tick 28392
  s1*1/8
  f,1*1/8 % LMMS tick 28440
  f1*1/8 % LMMS tick 28464
  bes,1*1/8 % LMMS tick 28488
  s1*1/8
  f,1*1/8 % LMMS tick 28536
  g1*1/8 % LMMS tick 28560
  c1*1/8 % LMMS tick 28584
  s1*1/8
  f,1*1/8 % LMMS tick 28632
  f1*1/8 % LMMS tick 28656
  bes,1*1/8 % LMMS tick 28680
  s1*13/1
  aes'1*1/2 % LMMS tick 31200
  <g' d''>1*1/1 % LMMS tick 31296
}

\score {
  <<
    \new StaffGroup \with { instrumentName = "Right" } << \new Staff = "staff0_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \tempo 4 = 160 \staffAvoiceA } \new Staff = "staff0_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \tempo 4 = 160 \staffAvoiceB } \new Staff = "staff0_2" \with { midiInstrument = "acoustic grand" } { \time 4/4 \tempo 4 = 160 \staffAvoiceC } >>
    \new StaffGroup \with { instrumentName = "Left" } << \new Staff = "staff1_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \tempo 4 = 160 \staffBvoiceA } \new Staff = "staff1_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \tempo 4 = 160 \staffBvoiceB } >>
  >>
  \midi { \context { \Score midiChannelMapping = #'staff } }
}
