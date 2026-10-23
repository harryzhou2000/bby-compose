\version "2.26.0"

\language "nederlands"

% bby_a1_x continuous-v8: melody and inner figures interleave at bars 158-165.
% Scale 166 starts in their shared register over a continuing bass line.
% RH holds G5; LH receives the descending run on beat 4 without losing support.

% Note velocities and track gain curves live in the sibling performance JSON.

% MIDI only; PDF layout can be added later.

\header {
  title = "BBY A1 X"
  subtitle = "Cantabile — a delicate piano variation"
  composer = "Themes: Hiroshi Miyagawa / BBY A1 source arrangement"
  arranger = "BBY A1 X variation"
}

tempoMap = {
  \tempo 4 = 108
  s1*3/1
  \tempo 4 = 112
  s1*4/1
  \tempo 4 = 116
  s1*3/1
  \tempo 4 = 108
  s1*2/1
  \tempo 4 = 102
  s1*2/1
  \tempo 4 = 96
  s1*1/1
  \tempo 4 = 156
  s1*11/4
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 148
  s1*1/8
  \tempo 4 = 156
  s1*35/4
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 148
  s1*1/8
  \tempo 4 = 164
  s1*35/4
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 164
  s1*11/4
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 164
  s1*35/4
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 168
  s1*31/4
  \tempo 4 = 164
  s1*1/8
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 168
  s1*2/1
  \tempo 4 = 160
  s1*7/4
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 148
  s1*1/1
  \tempo 4 = 132
  s1*1/1
  \tempo 4 = 156
  s1*11/4
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 148
  s1*1/8
  \tempo 4 = 156
  s1*35/4
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 148
  s1*1/8
  \tempo 4 = 162
  s1*35/4
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 154
  s1*1/8
  \tempo 4 = 160
  s1*11/4
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 160
  s1*35/4
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 168
  s1*31/4
  \tempo 4 = 164
  s1*1/8
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 168
  s1*2/1
  \tempo 4 = 160
  s1*7/4
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 152
  s1*1/8
  \tempo 4 = 144
  s1*1/1
  \tempo 4 = 132
  s1*1/1
  \tempo 4 = 120
  s1*1/1
  \tempo 4 = 116
  s1*15/4
  \tempo 4 = 114
  s1*1/8
  \tempo 4 = 112
  s1*1/8
  \tempo 4 = 118
  s1*15/4
  \tempo 4 = 112
  s1*1/8
  \tempo 4 = 110
  s1*1/8
  \tempo 4 = 116
  s1*15/4
  \tempo 4 = 114
  s1*1/8
  \tempo 4 = 110
  s1*1/8
  \tempo 4 = 108
  s1*1/1
  \tempo 4 = 104
  s1*3/4
  \tempo 4 = 100
  s1*1/8
  \tempo 4 = 96
  s1*1/8
  \tempo 4 = 116
  s1*2/1
  \tempo 4 = 114
  s1*1/1
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 116
  s1*2/1
  \tempo 4 = 114
  s1*1/1
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 118
  s1*3/1
  \tempo 4 = 116
  s1*2/1
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 132
  s1*1/1
  \tempo 4 = 140
  s1*1/1
  \tempo 4 = 148
  s1*1/1
  \tempo 4 = 156
  s1*1/1
  \tempo 4 = 160
  s1*1/1
  \tempo 4 = 164
  s1*1/1
  \tempo 4 = 166
  s1*11/4
  \tempo 4 = 162
  s1*1/8
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 166
  s1*11/4
  \tempo 4 = 162
  s1*1/8
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 166
  s1*3/1
  \tempo 4 = 158
  s1*2/1
  \tempo 4 = 148
  s1*3/4
  \tempo 4 = 144
  s1*1/8
  \tempo 4 = 140
  s1*1/8
  \tempo 4 = 136
  s1*1/1
  \tempo 4 = 164
  s1*15/4
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 164
  s1*15/4
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 156
  s1*1/8
  \tempo 4 = 152
  s1*1/1
  \tempo 4 = 136
  s1*1/1
  \tempo 4 = 158
  s1*11/4
  \tempo 4 = 154
  s1*1/8
  \tempo 4 = 150
  s1*1/8
  \tempo 4 = 158
  s1*11/4
  \tempo 4 = 154
  s1*1/8
  \tempo 4 = 150
  s1*1/8
  \tempo 4 = 162
  s1*23/4
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 154
  s1*1/8
  \tempo 4 = 166
  s1*15/4
  \tempo 4 = 162
  s1*1/8
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 166
  s1*2/1
  \tempo 4 = 162
  s1*7/4
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 154
  s1*17/8
  \tempo 4 = 142
  s1*3/4
  \tempo 4 = 138
  s1*1/8
  \tempo 4 = 134
  s1*1/8
  \tempo 4 = 132
  s1*1/1
  \tempo 4 = 120
  s1*1/1
  \tempo 4 = 104
  s1*1/1
  \tempo 4 = 96
  s1*7/4
  \tempo 4 = 92
  s1*1/8
  \tempo 4 = 88
  s1*1/8
  \tempo 4 = 96
  s1*1/1
  \tempo 4 = 94
  s1*7/4
  \tempo 4 = 90
  s1*1/8
  \tempo 4 = 86
  s1*1/8
  \tempo 4 = 88
  s1*1/1
  \tempo 4 = 80
  s1*3/4
  \tempo 4 = 76
  s1*1/8
  \tempo 4 = 72
  s1*1/8
  \tempo 4 = 68
  s1*1/1
  \tempo 4 = 60
}

staffAvoiceA = \absolute {
  s1*1/2
  g'1*1/4 % bar 1, beat 3; tick 96
  g'1*1/4 % bar 1, beat 4; tick 144
  c''1*3/4 % bar 2, beat 1; tick 192
  d''1*1/4 % bar 2, beat 4; tick 336
  ees''1*1/2 % bar 3, beat 1; tick 384
  d''1*1/4 % bar 3, beat 3; tick 480
  bes'1*1/4 % bar 3, beat 4; tick 528
  c''1*1/1 % bar 4, beat 1; tick 576
  g'1*1/2 % bar 5, beat 1; tick 768
  c''1*1/2 % bar 5, beat 3; tick 864
  ees''1*3/4 % bar 6, beat 1; tick 960
  d''1*1/4 % bar 6, beat 4; tick 1104
  c''1*1/2 % bar 7, beat 1; tick 1152
  g''1*1/2 % bar 7, beat 3; tick 1248
  aes''1*1/4 % bar 8, beat 1; tick 1344
  g''1*1/4 % bar 8, beat 2; tick 1392
  f''1*1/2 % bar 8, beat 3; tick 1440
  f''1*1/2 % bar 9, beat 1; tick 1536
  ees''1*1/4 % bar 9, beat 3; tick 1632
  f''1*1/4 % bar 9, beat 4; tick 1680
  g''1*1/1 % bar 10, beat 1; tick 1728
  d''1*1/1 % bar 11, beat 1; tick 1920
  bes'1*1/1 % bar 12, beat 1; tick 2112
  c''1*1/1 % bar 13, beat 1; tick 2304
  c''1*1/2 % bar 14, beat 1; tick 2496
  g'1*1/4 % bar 14, beat 3; tick 2592
  ees'1*1/4 % bar 14, beat 4; tick 2640
  d'1*1/2 % bar 15, beat 1; tick 2688
  b1*3/16 % bar 15, beat 3; tick 2784
  s1*5/16
  g'1*1/4 % bar 16, beat 1; tick 2880
  g'1*1/4 % bar 16, beat 2; tick 2928
  c''1*3/4 % bar 16, beat 3; tick 2976
  c''1*1/4 % bar 17, beat 2; tick 3120
  d''1*1/4 % bar 17, beat 3; tick 3168
  bes'1*1/4 % bar 17, beat 4; tick 3216
  c''1*1/1 % bar 18, beat 1; tick 3264
  g'1*1/4 % bar 19, beat 1; tick 3456
  g'1*1/4 % bar 19, beat 2; tick 3504
  c''1*3/4 % bar 19, beat 3; tick 3552
  d''1*1/4 % bar 20, beat 2; tick 3696
  ees''1*1/4 % bar 20, beat 3; tick 3744
  c''1*1/4 % bar 20, beat 4; tick 3792
  g''1*1/1 % bar 21, beat 1; tick 3840
  aes''1*1/4 % bar 22, beat 1; tick 4032
  g''1*1/4 % bar 22, beat 2; tick 4080
  f''1*3/4 % bar 22, beat 3; tick 4128
  f''1*1/4 % bar 23, beat 2; tick 4272
  ees''1*1/4 % bar 23, beat 3; tick 4320
  f''1*1/4 % bar 23, beat 4; tick 4368
  g''1*1/1 % bar 24, beat 1; tick 4416
  d''1*1/1 % bar 25, beat 1; tick 4608
  bes'1*1/1 % bar 26, beat 1; tick 4800
  c''1*1/1 % bar 27, beat 1; tick 4992
  c'1*3/8 % bar 28, beat 1; tick 5184
  c'1*1/8 % bar 28, beat 2.5; tick 5256
  c'1*1/4 % bar 28, beat 3; tick 5280
  c'1*1/4 % bar 28, beat 4; tick 5328
  c'1*1/4 % bar 29, beat 1; tick 5376
  ees'1*1/4 % bar 29, beat 2; tick 5424
  g'1*1/2 % bar 29, beat 3; tick 5472
  f'1*3/8 % bar 30, beat 1; tick 5568
  g'1*1/8 % bar 30, beat 2.5; tick 5640
  f'1*1/4 % bar 30, beat 3; tick 5664
  ees'1*1/4 % bar 30, beat 4; tick 5712
  d'1*1/4 % bar 31, beat 1; tick 5760
  d'1*1/4 % bar 31, beat 2; tick 5808
  bes1*1/2 % bar 31, beat 3; tick 5856
  c'1*3/8 % bar 32, beat 1; tick 5952
  c'1*1/8 % bar 32, beat 2.5; tick 6024
  c'1*1/4 % bar 32, beat 3; tick 6048
  c'1*1/4 % bar 32, beat 4; tick 6096
  c'1*1/4 % bar 33, beat 1; tick 6144
  ees'1*1/4 % bar 33, beat 2; tick 6192
  g'1*1/2 % bar 33, beat 3; tick 6240
  bes'1*1/4 % bar 34, beat 1; tick 6336
  bes'1*1/2 % bar 34, beat 2; tick 6384
  c''1*1/4 % bar 34, beat 4; tick 6480
  bes'1*1/2 % bar 35, beat 1; tick 6528
  f'1*1/4 % bar 35, beat 3; tick 6624
  aes'1*1/4 % bar 35, beat 4; tick 6672
  g'1*1/1 % bar 36, beat 1; tick 6720
  g'1*1/2 % bar 37, beat 1; tick 6912
  c''1*3/4 % bar 37, beat 3; tick 7008
  c''1*1/4 % bar 38, beat 2; tick 7152
  d''1*1/4 % bar 38, beat 3; tick 7200
  bes'1*1/4 % bar 38, beat 4; tick 7248
  c''1*1/1 % bar 39, beat 1; tick 7296
  g'1*1/2 % bar 40, beat 1; tick 7488
  c''1*3/4 % bar 40, beat 3; tick 7584
  ees''1*1/4 % bar 41, beat 2; tick 7728
  d''1*1/4 % bar 41, beat 3; tick 7776
  bes'1*1/4 % bar 41, beat 4; tick 7824
  c''1*1/1 % bar 42, beat 1; tick 7872
  aes'1*1/4 % bar 43, beat 1; tick 8064
  g'1*1/4 % bar 43, beat 2; tick 8112
  f'1*3/4 % bar 43, beat 3; tick 8160
  f'1*1/4 % bar 44, beat 2; tick 8304
  aes'1*1/4 % bar 44, beat 3; tick 8352
  c''1*1/4 % bar 44, beat 4; tick 8400
  g'1*3/4 % bar 45, beat 1; tick 8448
  aes'1*1/4 % bar 45, beat 4; tick 8592
  g'1*1/4 % bar 46, beat 1; tick 8640
  f'1*1/2 % bar 46, beat 2; tick 8688
  f'1*1/4 % bar 46, beat 4; tick 8784
  f'1*1/2 % bar 47, beat 1; tick 8832
  aes'1*1/4 % bar 47, beat 3; tick 8928
  c''1*1/4 % bar 47, beat 4; tick 8976
  d''1*1/1 % bar 48, beat 1; tick 9024
  c''1*1/2 % bar 49, beat 1; tick 9216
  c''1*1/4 % bar 49, beat 3; tick 9312
  c''1*1/4 % bar 49, beat 4; tick 9360
  c''1*1/4 % bar 50, beat 1; tick 9408
  ees''1*1/4 % bar 50, beat 2; tick 9456
  g''1*1/2 % bar 50, beat 3; tick 9504
  f''1*3/8 % bar 51, beat 1; tick 9600
  g''1*1/8 % bar 51, beat 2.5; tick 9672
  f''1*1/4 % bar 51, beat 3; tick 9696
  ees''1*1/4 % bar 51, beat 4; tick 9744
  d''1*1/4 % bar 52, beat 1; tick 9792
  d''1*1/4 % bar 52, beat 2; tick 9840
  bes'1*1/2 % bar 52, beat 3; tick 9888
  c''1*1/2 % bar 53, beat 1; tick 9984
  ees''1*1/2 % bar 53, beat 3; tick 10080
  d''1*3/4 % bar 54, beat 1; tick 10176
  bes'1*1/4 % bar 54, beat 4; tick 10320
  ees''1*1/2 % bar 55, beat 1; tick 10368
  aes''1*1/2 % bar 55, beat 3; tick 10464
  g''1*1/1 % bar 56, beat 1; tick 10560
  c'''1*1/4 % bar 57, beat 1; tick 10752
  c'''1*1/2 % bar 57, beat 2; tick 10800
  d'''1*1/4 % bar 57, beat 4; tick 10896
  c'''1*1/2 % bar 58, beat 1; tick 10944
  g''1*1/2 % bar 58, beat 3; tick 11040
  ees'''1*1/1 % bar 59, beat 1; tick 11136
  d'''1*1/1 % bar 60, beat 1; tick 11328
  c'''1*2/1 % bar 61, beat 1; tick 11520
  g1*1/4 % bar 63, beat 1; tick 11904
  g1*1/4 % bar 63, beat 2; tick 11952
  c'1*3/4 % bar 63, beat 3; tick 12000
  c'1*1/4 % bar 64, beat 2; tick 12144
  d'1*1/4 % bar 64, beat 3; tick 12192
  bes1*1/4 % bar 64, beat 4; tick 12240
  c'1*1/1 % bar 65, beat 1; tick 12288
  g1*1/4 % bar 66, beat 1; tick 12480
  g1*1/4 % bar 66, beat 2; tick 12528
  c'1*3/4 % bar 66, beat 3; tick 12576
  d'1*1/4 % bar 67, beat 2; tick 12720
  ees'1*1/4 % bar 67, beat 3; tick 12768
  c'1*1/4 % bar 67, beat 4; tick 12816
  g'1*1/1 % bar 68, beat 1; tick 12864
  aes'1*1/4 % bar 69, beat 1; tick 13056
  g'1*1/4 % bar 69, beat 2; tick 13104
  f'1*3/4 % bar 69, beat 3; tick 13152
  f'1*1/4 % bar 70, beat 2; tick 13296
  ees'1*1/4 % bar 70, beat 3; tick 13344
  f'1*1/4 % bar 70, beat 4; tick 13392
  g'1*1/1 % bar 71, beat 1; tick 13440
  d'1*1/1 % bar 72, beat 1; tick 13632
  bes1*1/1 % bar 73, beat 1; tick 13824
  c'1*1/1 % bar 74, beat 1; tick 14016
  c'1*3/8 % bar 75, beat 1; tick 14208
  c'1*1/8 % bar 75, beat 2.5; tick 14280
  c'1*1/4 % bar 75, beat 3; tick 14304
  c'1*1/4 % bar 75, beat 4; tick 14352
  c'1*1/4 % bar 76, beat 1; tick 14400
  ees'1*1/4 % bar 76, beat 2; tick 14448
  g'1*1/2 % bar 76, beat 3; tick 14496
  f'1*3/8 % bar 77, beat 1; tick 14592
  g'1*1/8 % bar 77, beat 2.5; tick 14664
  f'1*1/4 % bar 77, beat 3; tick 14688
  ees'1*1/4 % bar 77, beat 4; tick 14736
  d'1*1/4 % bar 78, beat 1; tick 14784
  d'1*1/4 % bar 78, beat 2; tick 14832
  bes1*1/2 % bar 78, beat 3; tick 14880
  c'1*3/8 % bar 79, beat 1; tick 14976
  c'1*1/8 % bar 79, beat 2.5; tick 15048
  c'1*1/4 % bar 79, beat 3; tick 15072
  c'1*1/4 % bar 79, beat 4; tick 15120
  c'1*1/4 % bar 80, beat 1; tick 15168
  ees'1*1/4 % bar 80, beat 2; tick 15216
  g'1*1/2 % bar 80, beat 3; tick 15264
  bes'1*1/4 % bar 81, beat 1; tick 15360
  bes'1*1/2 % bar 81, beat 2; tick 15408
  c''1*1/4 % bar 81, beat 4; tick 15504
  bes'1*1/2 % bar 82, beat 1; tick 15552
  f'1*1/4 % bar 82, beat 3; tick 15648
  aes'1*1/4 % bar 82, beat 4; tick 15696
  g'1*1/1 % bar 83, beat 1; tick 15744
  g'1*1/2 % bar 84, beat 1; tick 15936
  c''1*3/4 % bar 84, beat 3; tick 16032
  c''1*1/4 % bar 85, beat 2; tick 16176
  d''1*1/4 % bar 85, beat 3; tick 16224
  bes'1*1/4 % bar 85, beat 4; tick 16272
  c''1*1/1 % bar 86, beat 1; tick 16320
  g'1*1/2 % bar 87, beat 1; tick 16512
  c''1*3/4 % bar 87, beat 3; tick 16608
  ees''1*1/4 % bar 88, beat 2; tick 16752
  d''1*1/4 % bar 88, beat 3; tick 16800
  bes'1*1/4 % bar 88, beat 4; tick 16848
  c''1*1/1 % bar 89, beat 1; tick 16896
  aes'1*1/4 % bar 90, beat 1; tick 17088
  g'1*1/4 % bar 90, beat 2; tick 17136
  f'1*3/4 % bar 90, beat 3; tick 17184
  f'1*1/4 % bar 91, beat 2; tick 17328
  aes'1*1/4 % bar 91, beat 3; tick 17376
  c''1*1/4 % bar 91, beat 4; tick 17424
  g'1*3/4 % bar 92, beat 1; tick 17472
  aes'1*1/4 % bar 92, beat 4; tick 17616
  g'1*1/4 % bar 93, beat 1; tick 17664
  f'1*1/2 % bar 93, beat 2; tick 17712
  f'1*1/4 % bar 93, beat 4; tick 17808
  f'1*1/2 % bar 94, beat 1; tick 17856
  aes'1*1/4 % bar 94, beat 3; tick 17952
  c''1*1/4 % bar 94, beat 4; tick 18000
  d''1*1/1 % bar 95, beat 1; tick 18048
  c''1*1/2 % bar 96, beat 1; tick 18240
  c''1*1/4 % bar 96, beat 3; tick 18336
  c''1*1/4 % bar 96, beat 4; tick 18384
  c''1*1/4 % bar 97, beat 1; tick 18432
  ees''1*1/4 % bar 97, beat 2; tick 18480
  g''1*1/2 % bar 97, beat 3; tick 18528
  f''1*3/8 % bar 98, beat 1; tick 18624
  g''1*1/8 % bar 98, beat 2.5; tick 18696
  f''1*1/4 % bar 98, beat 3; tick 18720
  ees''1*1/4 % bar 98, beat 4; tick 18768
  d''1*1/4 % bar 99, beat 1; tick 18816
  d''1*1/4 % bar 99, beat 2; tick 18864
  bes'1*1/2 % bar 99, beat 3; tick 18912
  c''1*1/2 % bar 100, beat 1; tick 19008
  ees''1*1/2 % bar 100, beat 3; tick 19104
  d''1*3/4 % bar 101, beat 1; tick 19200
  bes'1*1/4 % bar 101, beat 4; tick 19344
  ees''1*1/2 % bar 102, beat 1; tick 19392
  aes''1*1/2 % bar 102, beat 3; tick 19488
  g''1*1/1 % bar 103, beat 1; tick 19584
  c'''1*1/4 % bar 104, beat 1; tick 19776
  c'''1*1/2 % bar 104, beat 2; tick 19824
  d'''1*1/4 % bar 104, beat 4; tick 19920
  c'''1*1/2 % bar 105, beat 1; tick 19968
  g''1*1/2 % bar 105, beat 3; tick 20064
  ees'''1*1/1 % bar 106, beat 1; tick 20160
  d'''1*1/1 % bar 107, beat 1; tick 20352
  c'''1*3/1 % bar 108, beat 1; tick 20544
  c'1*1/4 % bar 111, beat 1; tick 21120
  ees'1*1/4 % bar 111, beat 2; tick 21168
  ees''1*3/4 % bar 111, beat 3; tick 21216
  aes'1*1/4 % bar 112, beat 2; tick 21360
  ees''1*1/2 % bar 112, beat 3; tick 21408
  f'1*1/4 % bar 113, beat 1; tick 21504
  ees'1*1/4 % bar 113, beat 2; tick 21552
  c''1*1/1 % bar 113, beat 3; tick 21600
  c'1*1/2 % bar 114, beat 3; tick 21792
  c''1*3/4 % bar 115, beat 1; tick 21888
  bes'1*1/4 % bar 115, beat 4; tick 22032
  c''1*1/4 % bar 116, beat 1; tick 22080
  bes'1*1/4 % bar 116, beat 2; tick 22128
  g'1*1/1 % bar 116, beat 3; tick 22176
  aes'1*1/4 % bar 117, beat 3; tick 22368
  g'1*1/4 % bar 117, beat 4; tick 22416
  f'1*3/4 % bar 118, beat 1; tick 22464
  c'1*1/4 % bar 118, beat 4; tick 22608
  ees'1*1/4 % bar 119, beat 1; tick 22656
  aes'1*1/4 % bar 119, beat 2; tick 22704
  g'1*1/1 % bar 119, beat 3; tick 22752
  f'1*1/4 % bar 120, beat 3; tick 22944
  ees'1*1/4 % bar 120, beat 4; tick 22992
  d'1*3/4 % bar 121, beat 1; tick 23040
  d'1*1/4 % bar 121, beat 4; tick 23184
  g'1*1/2 % bar 122, beat 1; tick 23232
  d'1*1/4 % bar 122, beat 3; tick 23328
  ees'1*1/4 % bar 122, beat 4; tick 23376
  c'1*1/1 % bar 123, beat 1; tick 23424
  d'1*1/4 % bar 124, beat 1; tick 23616
  ees'1*1/4 % bar 124, beat 2; tick 23664
  bes1*1/2 % bar 124, beat 3; tick 23712
  g1*1/2 % bar 125, beat 1; tick 23808
  c'1*3/4 % bar 125, beat 3; tick 23904
  c'1*1/4 % bar 126, beat 2; tick 24048
  d'1*1/4 % bar 126, beat 3; tick 24096
  bes1*1/4 % bar 126, beat 4; tick 24144
  c'1*2/1 % bar 127, beat 1; tick 24192
  g1*1/2 % bar 129, beat 1; tick 24576
  c'1*3/4 % bar 129, beat 3; tick 24672
  ees'1*1/4 % bar 130, beat 2; tick 24816
  d'1*1/4 % bar 130, beat 3; tick 24864
  bes1*1/4 % bar 130, beat 4; tick 24912
  c'1*2/1 % bar 131, beat 1; tick 24960
  aes'1*1/4 % bar 133, beat 1; tick 25344
  g'1*1/4 % bar 133, beat 2; tick 25392
  f'1*3/4 % bar 133, beat 3; tick 25440
  f'1*1/4 % bar 134, beat 2; tick 25584
  aes'1*1/4 % bar 134, beat 3; tick 25632
  c''1*1/4 % bar 134, beat 4; tick 25680
  g'1*3/4 % bar 135, beat 1; tick 25728
  aes'1*1/4 % bar 135, beat 4; tick 25872
  g'1*1/4 % bar 136, beat 1; tick 25920
  f'1*1/2 % bar 136, beat 2; tick 25968
  f'1*1/4 % bar 136, beat 4; tick 26064
  f'1*1/2 % bar 137, beat 1; tick 26112
  aes'1*1/4 % bar 137, beat 3; tick 26208
  c''1*1/4 % bar 137, beat 4; tick 26256
  d''1*1/1 % bar 138, beat 1; tick 26304
  s1*6/1
  g'1*1/4 % bar 145, beat 1; tick 27648
  g'1*1/4 % bar 145, beat 2; tick 27696
  c''1*3/4 % bar 145, beat 3; tick 27744
  c''1*1/4 % bar 146, beat 2; tick 27888
  d''1*1/4 % bar 146, beat 3; tick 27936
  bes'1*1/4 % bar 146, beat 4; tick 27984
  c''1*1/1 % bar 147, beat 1; tick 28032
  g'1*1/4 % bar 148, beat 1; tick 28224
  g'1*1/4 % bar 148, beat 2; tick 28272
  c''1*3/4 % bar 148, beat 3; tick 28320
  d''1*1/4 % bar 149, beat 2; tick 28464
  ees''1*1/4 % bar 149, beat 3; tick 28512
  c''1*1/4 % bar 149, beat 4; tick 28560
  g''1*1/1 % bar 150, beat 1; tick 28608
  aes''1*1/4 % bar 151, beat 1; tick 28800
  g''1*1/4 % bar 151, beat 2; tick 28848
  f''1*3/4 % bar 151, beat 3; tick 28896
  f''1*1/4 % bar 152, beat 2; tick 29040
  ees''1*1/4 % bar 152, beat 3; tick 29088
  f''1*1/4 % bar 152, beat 4; tick 29136
  g''1*5/8 % bar 153, beat 1; tick 29184
  s1*3/8
  d''1*1/1 % bar 154, beat 1; tick 29376
  bes'1*1/1 % bar 155, beat 1; tick 29568
  c''1*1/1 % bar 156, beat 1; tick 29760
  s1*1/1
  c''1*3/8 % bar 158, beat 1; tick 30144
  c''1*1/8 % bar 158, beat 2.5; tick 30216
  c''1*1/4 % bar 158, beat 3; tick 30240
  c''1*1/4 % bar 158, beat 4; tick 30288
  c''1*1/4 % bar 159, beat 1; tick 30336
  ees''1*1/4 % bar 159, beat 2; tick 30384
  g''1*1/2 % bar 159, beat 3; tick 30432
  f''1*3/8 % bar 160, beat 1; tick 30528
  g''1*1/8 % bar 160, beat 2.5; tick 30600
  f''1*1/4 % bar 160, beat 3; tick 30624
  ees''1*1/4 % bar 160, beat 4; tick 30672
  d''1*1/4 % bar 161, beat 1; tick 30720
  d''1*1/4 % bar 161, beat 2; tick 30768
  bes'1*1/2 % bar 161, beat 3; tick 30816
  c''1*3/8 % bar 162, beat 1; tick 30912
  c''1*1/8 % bar 162, beat 2.5; tick 30984
  c''1*1/4 % bar 162, beat 3; tick 31008
  c''1*1/4 % bar 162, beat 4; tick 31056
  c''1*1/4 % bar 163, beat 1; tick 31104
  ees''1*1/4 % bar 163, beat 2; tick 31152
  g''1*1/2 % bar 163, beat 3; tick 31200
  bes''1*1/4 % bar 164, beat 1; tick 31296
  bes''1*1/2 % bar 164, beat 2; tick 31344
  c'''1*1/4 % bar 164, beat 4; tick 31440
  bes''1*1/2 % bar 165, beat 1; tick 31488
  f''1*1/4 % bar 165, beat 3; tick 31584
  aes''1*1/4 % bar 165, beat 4; tick 31632
  g''1*1/1 % bar 166, beat 1; tick 31680
  s1*1/1
  g1*1/2 % bar 168, beat 1; tick 32064
  c'1*3/4 % bar 168, beat 3; tick 32160
  c'1*1/4 % bar 169, beat 2; tick 32304
  d'1*1/4 % bar 169, beat 3; tick 32352
  bes1*1/4 % bar 169, beat 4; tick 32400
  c'1*1/1 % bar 170, beat 1; tick 32448
  g1*1/2 % bar 171, beat 1; tick 32640
  c'1*3/4 % bar 171, beat 3; tick 32736
  ees'1*1/4 % bar 172, beat 2; tick 32880
  d'1*1/4 % bar 172, beat 3; tick 32928
  bes1*1/4 % bar 172, beat 4; tick 32976
  c'1*1/1 % bar 173, beat 1; tick 33024
  aes'1*1/4 % bar 174, beat 1; tick 33216
  g'1*1/4 % bar 174, beat 2; tick 33264
  f'1*3/4 % bar 174, beat 3; tick 33312
  f'1*1/4 % bar 175, beat 2; tick 33456
  aes'1*1/4 % bar 175, beat 3; tick 33504
  c''1*1/4 % bar 175, beat 4; tick 33552
  g'1*3/4 % bar 176, beat 1; tick 33600
  aes'1*1/4 % bar 176, beat 4; tick 33744
  g'1*1/4 % bar 177, beat 1; tick 33792
  f'1*1/2 % bar 177, beat 2; tick 33840
  f'1*1/4 % bar 177, beat 4; tick 33936
  f'1*1/2 % bar 178, beat 1; tick 33984
  aes'1*1/2 % bar 178, beat 3; tick 34080
  d''1*1/1 % bar 179, beat 1; tick 34176
  c''1*1/2 % bar 180, beat 1; tick 34368
  c''1*1/4 % bar 180, beat 3; tick 34464
  c''1*1/4 % bar 180, beat 4; tick 34512
  c''1*1/4 % bar 181, beat 1; tick 34560
  ees''1*1/4 % bar 181, beat 2; tick 34608
  g''1*1/2 % bar 181, beat 3; tick 34656
  f''1*3/8 % bar 182, beat 1; tick 34752
  g''1*1/8 % bar 182, beat 2.5; tick 34824
  f''1*1/4 % bar 182, beat 3; tick 34848
  ees''1*1/4 % bar 182, beat 4; tick 34896
  d''1*1/4 % bar 183, beat 1; tick 34944
  d''1*1/4 % bar 183, beat 2; tick 34992
  bes'1*1/2 % bar 183, beat 3; tick 35040
  c''1*1/2 % bar 184, beat 1; tick 35136
  ees''1*1/2 % bar 184, beat 3; tick 35232
  d''1*3/4 % bar 185, beat 1; tick 35328
  bes'1*1/4 % bar 185, beat 4; tick 35472
  ees''1*1/2 % bar 186, beat 1; tick 35520
  aes''1*1/2 % bar 186, beat 3; tick 35616
  g''1*1/1 % bar 187, beat 1; tick 35712
  c'''1*1/4 % bar 188, beat 1; tick 35904
  c'''1*1/2 % bar 188, beat 2; tick 35952
  d'''1*1/4 % bar 188, beat 4; tick 36048
  c'''1*1/2 % bar 189, beat 1; tick 36096
  g''1*1/2 % bar 189, beat 3; tick 36192
  ees'''1*1/1 % bar 190, beat 1; tick 36288
  d'''1*1/1 % bar 191, beat 1; tick 36480
  c'''1*2/1 % bar 192, beat 1; tick 36672
  g'1*1/4 % bar 194, beat 1; tick 37056
  g'1*1/4 % bar 194, beat 2; tick 37104
  c''1*1/2 % bar 194, beat 3; tick 37152
  c''1*1/4 % bar 195, beat 1; tick 37248
  d''1*1/4 % bar 195, beat 2; tick 37296
  bes'1*1/2 % bar 195, beat 3; tick 37344
  c''1*1/1 % bar 196, beat 1; tick 37440
  g'1*1/2 % bar 197, beat 1; tick 37632
  ees''1*1/4 % bar 197, beat 3; tick 37728
  d''1*1/4 % bar 197, beat 4; tick 37776
  c''1*1/2 % bar 198, beat 1; tick 37824
  bes'1*1/2 % bar 198, beat 3; tick 37920
  aes'1*1/2 % bar 199, beat 1; tick 38016
  g'1*1/2 % bar 199, beat 3; tick 38112
  d''1*1/2 % bar 200, beat 1; tick 38208
  c''1*1/2 % bar 200, beat 3; tick 38304
  c''1*7/4 % bar 201, beat 1; tick 38400
}

staffAvoiceB = \absolute {
  s1*108/1
  c''1*1/2 % bar 109, beat 1; tick 20736
  g'1*1/2 % bar 109, beat 3; tick 20832
  ees'1*1/2 % bar 110, beat 1; tick 20928
  d'1*1/4 % bar 110, beat 3; tick 21024
  c'1*1/4 % bar 110, beat 4; tick 21072
  s1*67/4
  d''1*1/4 % bar 127, beat 4; tick 24336
  bes'1*3/8 % bar 128, beat 1; tick 24384
  c''1*1/8 % bar 128, beat 2.5; tick 24456
  c''1*1/2 % bar 128, beat 3; tick 24480
  s1*11/4
  ees''1*1/4 % bar 131, beat 4; tick 25104
  d''1*3/8 % bar 132, beat 1; tick 25152
  bes'1*1/8 % bar 132, beat 2.5; tick 25224
  c''1*1/2 % bar 132, beat 3; tick 25248
  s1*183/4
  c''1*1/4 % bar 178, beat 4; tick 34128
}

staffBvoiceA = \absolute {
  s1*121/8
  <g c'>1*23/32 % bar 16, beat 1.5; tick 2904
  s1*9/32
  <g c'>1*23/32 % bar 17, beat 1.5; tick 3096
  s1*9/32
  c'1*17/32 % bar 18, beat 1.5; tick 3288
  s1*3/32
  c'1*5/32 % bar 18, beat 4; tick 3408
  s1*3/32
  <g c'>1*23/32 % bar 19, beat 1; tick 3456
  s1*9/32
  g1*7/32 % bar 20, beat 1; tick 3648
  s1*1/32
  c'1*9/16 % bar 20, beat 2; tick 3696
  s1*3/16
  c'1*17/32 % bar 21, beat 1; tick 3840
  s1*7/32
  c'1*5/32 % bar 21, beat 4; tick 3984
  s1*3/32
  <aes, f>1*23/32 % bar 22, beat 1; tick 4032
  s1*9/32
  f1*7/32 % bar 23, beat 1; tick 4224
  s1*1/32
  aes1*9/16 % bar 23, beat 2; tick 4272
  s1*3/16
  <bes, g>1*23/32 % bar 24, beat 1; tick 4416
  s1*9/32
  <ges' a'>1*15/16 % bar 25, beat 1; tick 4608
  s1*1/16
  <d' f'>1*15/16 % bar 26, beat 1; tick 4800
  s1*1/16
  <ees' g'>1*15/16 % bar 27, beat 1; tick 4992
  s1*5/16
  <c ees>1*5/32 % bar 28, beat 2; tick 5232
  s1*11/32
  <c ees>1*5/32 % bar 28, beat 4; tick 5328
  s1*11/32
  <c ees>1*5/32 % bar 29, beat 2; tick 5424
  s1*11/32
  <c ees>1*5/32 % bar 29, beat 4; tick 5520
  s1*11/32
  <aes, c>1*5/32 % bar 30, beat 2; tick 5616
  s1*11/32
  <aes, c>1*5/32 % bar 30, beat 4; tick 5712
  s1*11/32
  <bes, d>1*5/32 % bar 31, beat 2; tick 5808
  s1*11/32
  <bes, d>1*5/32 % bar 31, beat 4; tick 5904
  s1*11/32
  <c ees>1*5/32 % bar 32, beat 2; tick 6000
  s1*11/32
  <c ees>1*5/32 % bar 32, beat 4; tick 6096
  s1*11/32
  <c ees>1*5/32 % bar 33, beat 2; tick 6192
  s1*11/32
  <c ees>1*5/32 % bar 33, beat 4; tick 6288
  s1*11/32
  <bes, d>1*5/32 % bar 34, beat 2; tick 6384
  s1*11/32
  <bes, d>1*5/32 % bar 34, beat 4; tick 6480
  s1*11/32
  <c ees>1*5/32 % bar 35, beat 2; tick 6576
  s1*11/32
  <c ees>1*5/32 % bar 35, beat 4; tick 6672
  s1*3/32
  c'1*11/32 % bar 36, beat 1; tick 6720
  s1*5/32
  b1*13/32 % bar 36, beat 3; tick 6816
  s1*75/32
  ees'1*3/32 % bar 39, beat 2; tick 7344
  s1*5/32
  d'1*5/32 % bar 39, beat 3; tick 7392
  s1*3/32
  c'1*3/32 % bar 39, beat 4; tick 7440
  s1*77/32
  ees'1*3/32 % bar 42, beat 2; tick 7920
  s1*5/32
  d'1*5/32 % bar 42, beat 3; tick 7968
  s1*3/32
  c'1*3/32 % bar 42, beat 4; tick 8016
  s1*165/32
  c'1*11/32 % bar 48, beat 1; tick 9024
  s1*5/32
  b1*11/32 % bar 48, beat 3; tick 9120
  s1*13/32
  <c' ees'>1*5/32 % bar 49, beat 2; tick 9264
  s1*11/32
  <c' ees'>1*5/32 % bar 49, beat 4; tick 9360
  s1*11/32
  <c' ees'>1*5/32 % bar 50, beat 2; tick 9456
  s1*11/32
  <c' ees'>1*5/32 % bar 50, beat 4; tick 9552
  s1*11/32
  <aes c'>1*5/32 % bar 51, beat 2; tick 9648
  s1*11/32
  <aes c'>1*5/32 % bar 51, beat 4; tick 9744
  s1*11/32
  <bes d'>1*5/32 % bar 52, beat 2; tick 9840
  s1*11/32
  <bes d'>1*5/32 % bar 52, beat 4; tick 9936
  s1*11/32
  <c' ees'>1*5/32 % bar 53, beat 2; tick 10032
  s1*11/32
  <bes ees'>1*5/32 % bar 53, beat 4; tick 10128
  s1*11/32
  <bes d'>1*5/32 % bar 54, beat 2; tick 10224
  s1*11/32
  <bes d'>1*5/32 % bar 54, beat 4; tick 10320
  s1*11/32
  <bes ees'>1*5/32 % bar 55, beat 2; tick 10416
  s1*11/32
  <c' ees'>1*5/32 % bar 55, beat 4; tick 10512
  s1*11/32
  <b d'>1*5/32 % bar 56, beat 2; tick 10608
  s1*11/32
  <b d'>1*5/32 % bar 56, beat 4; tick 10704
  s1*11/32
  <c' ees'>1*5/32 % bar 57, beat 2; tick 10800
  s1*11/32
  <c' ees'>1*5/32 % bar 57, beat 4; tick 10896
  s1*11/32
  <c' ees'>1*5/32 % bar 58, beat 2; tick 10992
  s1*11/32
  <c' ees'>1*5/32 % bar 58, beat 4; tick 11088
  s1*11/32
  <c' ees'>1*5/32 % bar 59, beat 2; tick 11184
  s1*11/32
  <c' ees'>1*5/32 % bar 59, beat 4; tick 11280
  s1*11/32
  <a d'>1*5/32 % bar 60, beat 2; tick 11376
  s1*11/32
  <a d'>1*5/32 % bar 60, beat 4; tick 11472
  s1*139/32
  ees1*3/32 % bar 65, beat 2; tick 12336
  s1*5/32
  d1*5/32 % bar 65, beat 3; tick 12384
  s1*3/32
  c1*3/32 % bar 65, beat 4; tick 12432
  s1*77/32
  ees1*3/32 % bar 68, beat 2; tick 12912
  s1*5/32
  d1*5/32 % bar 68, beat 3; tick 12960
  s1*3/32
  c1*3/32 % bar 68, beat 4; tick 13008
  s1*101/32
  <ges a>1*15/16 % bar 72, beat 1; tick 13632
  s1*1/16
  <d f>1*15/16 % bar 73, beat 1; tick 13824
  s1*1/16
  <ees g>1*15/16 % bar 74, beat 1; tick 14016
  s1*5/16
  <c ees>1*5/32 % bar 75, beat 2; tick 14256
  s1*11/32
  <c ees>1*5/32 % bar 75, beat 4; tick 14352
  s1*11/32
  <c ees>1*5/32 % bar 76, beat 2; tick 14448
  s1*11/32
  <c ees>1*5/32 % bar 76, beat 4; tick 14544
  s1*11/32
  <aes, c>1*5/32 % bar 77, beat 2; tick 14640
  s1*11/32
  <aes, c>1*5/32 % bar 77, beat 4; tick 14736
  s1*11/32
  <bes, d>1*5/32 % bar 78, beat 2; tick 14832
  s1*11/32
  <bes, d>1*5/32 % bar 78, beat 4; tick 14928
  s1*11/32
  <c ees>1*5/32 % bar 79, beat 2; tick 15024
  s1*11/32
  <c ees>1*5/32 % bar 79, beat 4; tick 15120
  s1*11/32
  <c ees>1*5/32 % bar 80, beat 2; tick 15216
  s1*11/32
  <c ees>1*5/32 % bar 80, beat 4; tick 15312
  s1*11/32
  <bes, d>1*5/32 % bar 81, beat 2; tick 15408
  s1*11/32
  <bes, d>1*5/32 % bar 81, beat 4; tick 15504
  s1*11/32
  <c ees>1*5/32 % bar 82, beat 2; tick 15600
  s1*11/32
  <c ees>1*5/32 % bar 82, beat 4; tick 15696
  s1*3/32
  c'1*11/32 % bar 83, beat 1; tick 15744
  s1*5/32
  b1*13/32 % bar 83, beat 3; tick 15840
  s1*7/32
  g1*23/32 % bar 84, beat 1.5; tick 15960
  s1*5/32
  g1*23/32 % bar 85, beat 1; tick 16128
  s1*9/32
  g1*23/32 % bar 86, beat 1; tick 16320
  s1*1/32
  c'1*7/32 % bar 86, beat 4; tick 16464
  s1*5/32
  g1*23/32 % bar 87, beat 1.5; tick 16536
  s1*5/32
  aes1*23/32 % bar 88, beat 1; tick 16704
  s1*9/32
  g1*23/32 % bar 89, beat 1; tick 16896
  s1*1/32
  c'1*7/32 % bar 89, beat 4; tick 17040
  s1*5/32
  f1*23/32 % bar 90, beat 1.5; tick 17112
  s1*5/32
  aes1*23/32 % bar 91, beat 1; tick 17280
  s1*9/32
  g1*23/32 % bar 92, beat 1; tick 17472
  s1*13/32
  aes1*23/32 % bar 93, beat 1.5; tick 17688
  s1*5/32
  f1*23/32 % bar 94, beat 1; tick 17856
  s1*9/32
  c'1*11/32 % bar 95, beat 1; tick 18048
  s1*5/32
  b1*7/32 % bar 95, beat 3; tick 18144
  s1*17/32
  <c' ees'>1*5/32 % bar 96, beat 2; tick 18288
  s1*11/32
  <c' ees'>1*5/32 % bar 96, beat 4; tick 18384
  s1*11/32
  <c' ees'>1*5/32 % bar 97, beat 2; tick 18480
  s1*11/32
  <c' ees'>1*5/32 % bar 97, beat 4; tick 18576
  s1*11/32
  <aes c'>1*5/32 % bar 98, beat 2; tick 18672
  s1*11/32
  <aes c'>1*5/32 % bar 98, beat 4; tick 18768
  s1*11/32
  <bes d'>1*5/32 % bar 99, beat 2; tick 18864
  s1*11/32
  <bes d'>1*5/32 % bar 99, beat 4; tick 18960
  s1*11/32
  <c' ees'>1*5/32 % bar 100, beat 2; tick 19056
  s1*11/32
  <bes ees'>1*5/32 % bar 100, beat 4; tick 19152
  s1*11/32
  <bes d'>1*5/32 % bar 101, beat 2; tick 19248
  s1*11/32
  <bes d'>1*5/32 % bar 101, beat 4; tick 19344
  s1*11/32
  <bes ees'>1*5/32 % bar 102, beat 2; tick 19440
  s1*11/32
  <c' ees'>1*5/32 % bar 102, beat 4; tick 19536
  s1*11/32
  <b d'>1*5/32 % bar 103, beat 2; tick 19632
  s1*11/32
  <b d'>1*5/32 % bar 103, beat 4; tick 19728
  s1*11/32
  <c' ees'>1*5/32 % bar 104, beat 2; tick 19824
  s1*11/32
  <c' ees'>1*5/32 % bar 104, beat 4; tick 19920
  s1*11/32
  <c' ees'>1*5/32 % bar 105, beat 2; tick 20016
  s1*11/32
  <c' ees'>1*5/32 % bar 105, beat 4; tick 20112
  s1*11/32
  <c' ees'>1*5/32 % bar 106, beat 2; tick 20208
  s1*11/32
  <c' ees'>1*5/32 % bar 106, beat 4; tick 20304
  s1*11/32
  <a d'>1*5/32 % bar 107, beat 2; tick 20400
  s1*11/32
  <a d'>1*5/32 % bar 107, beat 4; tick 20496
  s1*103/32
  g1*23/32 % bar 111, beat 1.5; tick 21144
  s1*5/32
  g1*23/32 % bar 112, beat 1; tick 21312
  s1*9/32
  aes1*23/32 % bar 113, beat 1; tick 21504
  s1*9/32
  g1*23/32 % bar 114, beat 1; tick 21696
  s1*9/32
  g1*23/32 % bar 115, beat 1; tick 21888
  s1*9/32
  aes,1*23/32 % bar 116, beat 1; tick 22080
  s1*9/32
  g1*23/32 % bar 117, beat 1; tick 22272
  s1*13/32
  aes1*23/32 % bar 118, beat 1.5; tick 22488
  s1*5/32
  g1*23/32 % bar 119, beat 1; tick 22656
  s1*9/32
  g1*23/32 % bar 120, beat 1; tick 22848
  s1*9/32
  f1*23/32 % bar 121, beat 1; tick 23040
  s1*9/32
  g1*23/32 % bar 122, beat 1; tick 23232
  s1*9/32
  g1*23/32 % bar 123, beat 1; tick 23424
  s1*9/32
  f1*23/32 % bar 124, beat 1; tick 23616
  s1*17/32
  <c ees>1*5/32 % bar 125, beat 2; tick 23856
  s1*11/32
  <c ees>1*5/32 % bar 125, beat 4; tick 23952
  s1*11/32
  <c ees>1*5/32 % bar 126, beat 2; tick 24048
  s1*11/32
  <c ees>1*5/32 % bar 126, beat 4; tick 24144
  s1*11/32
  <c ees>1*5/32 % bar 127, beat 2; tick 24240
  s1*3/32
  d1*5/32 % bar 127, beat 3; tick 24288
  s1*3/32
  <c ees>1*5/32 % bar 127, beat 4; tick 24336
  s1*11/32
  <c ees>1*5/32 % bar 128, beat 2; tick 24432
  s1*11/32
  <c ees>1*5/32 % bar 128, beat 4; tick 24528
  s1*11/32
  <c ees>1*5/32 % bar 129, beat 2; tick 24624
  s1*11/32
  <c ees>1*5/32 % bar 129, beat 4; tick 24720
  s1*11/32
  <c d>1*5/32 % bar 130, beat 2; tick 24816
  s1*11/32
  <c d>1*5/32 % bar 130, beat 4; tick 24912
  s1*11/32
  <c ees>1*5/32 % bar 131, beat 2; tick 25008
  s1*3/32
  d1*5/32 % bar 131, beat 3; tick 25056
  s1*3/32
  <c ees>1*5/32 % bar 131, beat 4; tick 25104
  s1*11/32
  <c ees>1*5/32 % bar 132, beat 2; tick 25200
  s1*11/32
  <c ees>1*5/32 % bar 132, beat 4; tick 25296
  s1*11/32
  <aes c'>1*5/32 % bar 133, beat 2; tick 25392
  s1*11/32
  <aes c'>1*5/32 % bar 133, beat 4; tick 25488
  s1*11/32
  <c' ees'>1*5/32 % bar 134, beat 2; tick 25584
  s1*11/32
  <c' ees'>1*5/32 % bar 134, beat 4; tick 25680
  s1*11/32
  <c' ees'>1*5/32 % bar 135, beat 2; tick 25776
  s1*11/32
  <c' ees'>1*5/32 % bar 135, beat 4; tick 25872
  s1*11/32
  <c' d'>1*5/32 % bar 136, beat 2; tick 25968
  s1*11/32
  <c' d'>1*5/32 % bar 136, beat 4; tick 26064
  s1*11/32
  <aes c'>1*5/32 % bar 137, beat 2; tick 26160
  s1*11/32
  <aes c'>1*5/32 % bar 137, beat 4; tick 26256
  s1*3/32
  c'1*11/32 % bar 138, beat 1; tick 26304
  s1*5/32
  b1*7/32 % bar 138, beat 3; tick 26400
  s1*1/32
  <b d'>1*5/32 % bar 138, beat 4; tick 26448
  s1*483/32
  <ges' a'>1*15/16 % bar 154, beat 1; tick 29376
  s1*1/16
  <d' f'>1*15/16 % bar 155, beat 1; tick 29568
  s1*1/16
  <ees' g'>1*15/16 % bar 156, beat 1; tick 29760
  s1*501/16
  <c' ees'>1*5/32 % bar 188, beat 2; tick 35952
  s1*11/32
  <c' ees'>1*5/32 % bar 188, beat 4; tick 36048
  s1*11/32
  <c' ees'>1*5/32 % bar 189, beat 2; tick 36144
  s1*11/32
  <c' ees'>1*5/32 % bar 189, beat 4; tick 36240
  s1*11/32
  <c' ees'>1*5/32 % bar 190, beat 2; tick 36336
  s1*11/32
  <c' ees'>1*5/32 % bar 190, beat 4; tick 36432
  s1*101/32
  g1*25/32 % bar 194, beat 1.25; tick 37068
  s1*7/32
  f1*25/32 % bar 195, beat 1.25; tick 37260
  s1*7/32
  g1*25/32 % bar 196, beat 1.25; tick 37452
  s1*7/32
  g1*25/32 % bar 197, beat 1.25; tick 37644
  s1*7/32
  aes1*25/32 % bar 198, beat 1.25; tick 37836
  s1*7/32
  aes1*25/32 % bar 199, beat 1.25; tick 38028
  s1*7/32
  f1*25/32 % bar 200, beat 1.25; tick 38220
  s1*7/32
  g1*31/16 % bar 201, beat 1.25; tick 38412
}

staffBvoiceB = \absolute {
  s1*137/8
  g1*23/32 % bar 18, beat 1.5; tick 3288
  s1*69/32
  g1*23/32 % bar 21, beat 1; tick 3840
  s1*465/32
  <b, d>1*5/32 % bar 36, beat 2; tick 6768
  s1*11/32
  <b, d>1*5/32 % bar 36, beat 4; tick 6864
  s1*1483/32
  <b, d>1*5/32 % bar 83, beat 2; tick 15792
  s1*11/32
  <b, d>1*5/32 % bar 83, beat 4; tick 15888
  s1*75/32
  ees'1*5/32 % bar 86, beat 2; tick 16368
  s1*3/32
  d'1*5/32 % bar 86, beat 3; tick 16416
  s1*83/32
  ees'1*5/32 % bar 89, beat 2; tick 16944
  s1*3/32
  d'1*5/32 % bar 89, beat 3; tick 16992
  s1*171/32
  f1*23/32 % bar 95, beat 1; tick 18048
  s1*1361/32
  <b d'>1*5/32 % bar 138, beat 2; tick 26352
  s1*1783/32
  d'1*25/32 % bar 194, beat 1.5; tick 37080
  s1*7/32
  bes1*25/32 % bar 195, beat 1.5; tick 37272
  s1*7/32
  c'1*25/32 % bar 196, beat 1.5; tick 37464
  s1*7/32
  c'1*25/32 % bar 197, beat 1.5; tick 37656
  s1*7/32
  c'1*25/32 % bar 198, beat 1.5; tick 37848
  s1*7/32
  c'1*25/32 % bar 199, beat 1.5; tick 38040
  s1*7/32
  b1*25/32 % bar 200, beat 1.5; tick 38232
  s1*7/32
  d'1*7/16 % bar 201, beat 1.5; tick 38424
}

staffBvoiceC = \absolute {
  s1*69/4
  ees'1*5/32 % bar 18, beat 2; tick 3312
  s1*3/32
  d'1*5/32 % bar 18, beat 3; tick 3360
  s1*83/32
  ees'1*5/32 % bar 21, beat 2; tick 3888
  s1*3/32
  d'1*5/32 % bar 21, beat 3; tick 3936
  s1*5521/32
  ees'1*25/32 % bar 194, beat 1.75; tick 37092
  s1*7/32
  d'1*25/32 % bar 195, beat 1.75; tick 37284
  s1*7/32
  ees'1*25/32 % bar 196, beat 1.75; tick 37476
  s1*7/32
  ees'1*25/32 % bar 197, beat 1.75; tick 37668
  s1*7/32
  ees'1*25/32 % bar 198, beat 1.75; tick 37860
  s1*7/32
  d'1*25/32 % bar 199, beat 1.75; tick 38052
  s1*7/32
  d'1*25/32 % bar 200, beat 1.75; tick 38244
  s1*7/32
  ees'1*29/16 % bar 201, beat 1.75; tick 38436
}

staffCvoiceA = \absolute {
  c1*13/16 % bar 1, beat 1; tick 0
  s1*3/16
  c1*13/16 % bar 2, beat 1; tick 192
  s1*3/16
  bes,1*13/16 % bar 3, beat 1; tick 384
  s1*3/16
  c1*13/16 % bar 4, beat 1; tick 576
  s1*3/16
  c1*13/16 % bar 5, beat 1; tick 768
  s1*3/16
  aes,1*13/16 % bar 6, beat 1; tick 960
  s1*3/16
  g,1*13/16 % bar 7, beat 1; tick 1152
  s1*3/16
  f,1*13/16 % bar 8, beat 1; tick 1344
  s1*3/16
  f,1*13/16 % bar 9, beat 1; tick 1536
  s1*3/16
  g,1*13/16 % bar 10, beat 1; tick 1728
  s1*3/16
  g,1*13/16 % bar 11, beat 1; tick 1920
  s1*3/16
  ees,1*13/16 % bar 12, beat 1; tick 2112
  s1*3/16
  c1*13/16 % bar 13, beat 1; tick 2304
  s1*3/16
  f,1*13/16 % bar 14, beat 1; tick 2496
  s1*3/16
  g,1*13/16 % bar 15, beat 1; tick 2688
  s1*3/16
  g,1*13/16 % bar 16, beat 1; tick 2880
  s1*3/16
  c1*13/16 % bar 17, beat 1; tick 3072
  s1*3/16
  c1*13/16 % bar 18, beat 1; tick 3264
  s1*3/16
  c1*13/16 % bar 19, beat 1; tick 3456
  s1*3/16
  bes,1*13/16 % bar 20, beat 1; tick 3648
  s1*3/16
  c1*13/16 % bar 21, beat 1; tick 3840
  s1*3/16
  f,1*13/16 % bar 22, beat 1; tick 4032
  s1*3/16
  f,1*13/16 % bar 23, beat 1; tick 4224
  s1*3/16
  g,1*13/16 % bar 24, beat 1; tick 4416
  s1*3/16
  d,1*15/16 % bar 25, beat 1; tick 4608
  s1*1/16
  bes,1*15/16 % bar 26, beat 1; tick 4800
  s1*1/16
  c1*15/16 % bar 27, beat 1; tick 4992
  s1*1/16
  c,1*13/32 % bar 28, beat 1; tick 5184
  s1*3/32
  g,1*13/32 % bar 28, beat 3; tick 5280
  s1*3/32
  c,1*13/32 % bar 29, beat 1; tick 5376
  s1*3/32
  g,1*13/32 % bar 29, beat 3; tick 5472
  s1*3/32
  f,,1*13/32 % bar 30, beat 1; tick 5568
  s1*3/32
  c,1*13/32 % bar 30, beat 3; tick 5664
  s1*3/32
  bes,,1*13/32 % bar 31, beat 1; tick 5760
  s1*3/32
  f,1*13/32 % bar 31, beat 3; tick 5856
  s1*3/32
  c,1*13/32 % bar 32, beat 1; tick 5952
  s1*3/32
  g,1*13/32 % bar 32, beat 3; tick 6048
  s1*3/32
  c,1*13/32 % bar 33, beat 1; tick 6144
  s1*3/32
  g,1*13/32 % bar 33, beat 3; tick 6240
  s1*3/32
  bes,,1*13/32 % bar 34, beat 1; tick 6336
  s1*3/32
  f,1*13/32 % bar 34, beat 3; tick 6432
  s1*3/32
  f,,1*13/32 % bar 35, beat 1; tick 6528
  s1*3/32
  c,1*13/32 % bar 35, beat 3; tick 6624
  s1*3/32
  g,,1*13/32 % bar 36, beat 1; tick 6720
  s1*3/32
  d,1*13/32 % bar 36, beat 3; tick 6816
  s1*3/32
  c1*13/16 % bar 37, beat 1; tick 6912
  s1*3/16
  bes,1*13/16 % bar 38, beat 1; tick 7104
  s1*3/16
  c1*13/16 % bar 39, beat 1; tick 7296
  s1*3/16
  aes,1*13/16 % bar 40, beat 1; tick 7488
  s1*3/16
  f,1*13/16 % bar 41, beat 1; tick 7680
  s1*3/16
  g,1*13/16 % bar 42, beat 1; tick 7872
  s1*3/16
  f,1*13/16 % bar 43, beat 1; tick 8064
  s1*3/16
  f,1*13/16 % bar 44, beat 1; tick 8256
  s1*3/16
  g,1*13/16 % bar 45, beat 1; tick 8448
  s1*3/16
  f,1*13/16 % bar 46, beat 1; tick 8640
  s1*3/16
  f,1*13/16 % bar 47, beat 1; tick 8832
  s1*3/16
  g,1*13/16 % bar 48, beat 1; tick 9024
  s1*3/16
  c1*13/32 % bar 49, beat 1; tick 9216
  s1*3/32
  g1*13/32 % bar 49, beat 3; tick 9312
  s1*3/32
  c1*13/32 % bar 50, beat 1; tick 9408
  s1*3/32
  g1*13/32 % bar 50, beat 3; tick 9504
  s1*3/32
  f,1*13/32 % bar 51, beat 1; tick 9600
  s1*3/32
  c1*13/32 % bar 51, beat 3; tick 9696
  s1*3/32
  bes,1*13/32 % bar 52, beat 1; tick 9792
  s1*3/32
  f1*13/32 % bar 52, beat 3; tick 9888
  s1*3/32
  c1*13/32 % bar 53, beat 1; tick 9984
  s1*3/32
  ees,1*13/32 % bar 53, beat 3; tick 10080
  s1*3/32
  d1*13/32 % bar 54, beat 1; tick 10176
  s1*3/32
  bes,1*13/32 % bar 54, beat 3; tick 10272
  s1*3/32
  ees,1*13/32 % bar 55, beat 1; tick 10368
  s1*3/32
  aes,1*13/32 % bar 55, beat 3; tick 10464
  s1*3/32
  g,1*13/32 % bar 56, beat 1; tick 10560
  s1*3/32
  d1*13/32 % bar 56, beat 3; tick 10656
  s1*3/32
  c1*13/32 % bar 57, beat 1; tick 10752
  s1*3/32
  g1*13/32 % bar 57, beat 3; tick 10848
  s1*3/32
  c1*13/32 % bar 58, beat 1; tick 10944
  s1*3/32
  g1*13/32 % bar 58, beat 3; tick 11040
  s1*3/32
  ees,1*13/32 % bar 59, beat 1; tick 11136
  s1*3/32
  aes,1*13/32 % bar 59, beat 3; tick 11232
  s1*3/32
  d,1*13/32 % bar 60, beat 1; tick 11328
  s1*3/32
  a,1*13/32 % bar 60, beat 3; tick 11424
  s1*3/32
  c1*15/32 % bar 61, beat 1; tick 11520
  s1*1/32
  c1*15/32 % bar 61, beat 3; tick 11616
  s1*1/32
  c1*15/32 % bar 62, beat 1; tick 11712
  s1*1/32
  c1*15/32 % bar 62, beat 3; tick 11808
  s1*1/32
  g,,1*13/16 % bar 63, beat 1; tick 11904
  s1*3/16
  c,1*13/16 % bar 64, beat 1; tick 12096
  s1*3/16
  c,1*13/16 % bar 65, beat 1; tick 12288
  s1*3/16
  c,1*13/16 % bar 66, beat 1; tick 12480
  s1*3/16
  bes,,1*13/16 % bar 67, beat 1; tick 12672
  s1*3/16
  c,1*13/16 % bar 68, beat 1; tick 12864
  s1*3/16
  f,,1*13/16 % bar 69, beat 1; tick 13056
  s1*3/16
  f,,1*13/16 % bar 70, beat 1; tick 13248
  s1*3/16
  g,,1*13/16 % bar 71, beat 1; tick 13440
  s1*3/16
  d,1*15/16 % bar 72, beat 1; tick 13632
  s1*1/16
  bes,,1*15/16 % bar 73, beat 1; tick 13824
  s1*1/16
  c,1*15/16 % bar 74, beat 1; tick 14016
  s1*1/16
  c,1*13/32 % bar 75, beat 1; tick 14208
  s1*3/32
  g,1*13/32 % bar 75, beat 3; tick 14304
  s1*3/32
  c,1*13/32 % bar 76, beat 1; tick 14400
  s1*3/32
  g,1*13/32 % bar 76, beat 3; tick 14496
  s1*3/32
  f,,1*13/32 % bar 77, beat 1; tick 14592
  s1*3/32
  c,1*13/32 % bar 77, beat 3; tick 14688
  s1*3/32
  bes,,1*13/32 % bar 78, beat 1; tick 14784
  s1*3/32
  f,1*13/32 % bar 78, beat 3; tick 14880
  s1*3/32
  c,1*13/32 % bar 79, beat 1; tick 14976
  s1*3/32
  g,1*13/32 % bar 79, beat 3; tick 15072
  s1*3/32
  c,1*13/32 % bar 80, beat 1; tick 15168
  s1*3/32
  g,1*13/32 % bar 80, beat 3; tick 15264
  s1*3/32
  bes,,1*13/32 % bar 81, beat 1; tick 15360
  s1*3/32
  f,1*13/32 % bar 81, beat 3; tick 15456
  s1*3/32
  f,,1*13/32 % bar 82, beat 1; tick 15552
  s1*3/32
  c,1*13/32 % bar 82, beat 3; tick 15648
  s1*3/32
  g,,1*13/32 % bar 83, beat 1; tick 15744
  s1*3/32
  d,1*13/32 % bar 83, beat 3; tick 15840
  s1*3/32
  c1*13/16 % bar 84, beat 1; tick 15936
  s1*3/16
  bes,1*13/16 % bar 85, beat 1; tick 16128
  s1*3/16
  c1*13/16 % bar 86, beat 1; tick 16320
  s1*3/16
  aes,1*13/16 % bar 87, beat 1; tick 16512
  s1*3/16
  f,1*13/16 % bar 88, beat 1; tick 16704
  s1*3/16
  g,1*13/16 % bar 89, beat 1; tick 16896
  s1*3/16
  f,1*13/16 % bar 90, beat 1; tick 17088
  s1*3/16
  f,1*13/16 % bar 91, beat 1; tick 17280
  s1*3/16
  g,1*13/16 % bar 92, beat 1; tick 17472
  s1*3/16
  f,1*13/16 % bar 93, beat 1; tick 17664
  s1*3/16
  f,1*13/16 % bar 94, beat 1; tick 17856
  s1*3/16
  g,1*13/16 % bar 95, beat 1; tick 18048
  s1*3/16
  c1*13/32 % bar 96, beat 1; tick 18240
  s1*3/32
  g1*13/32 % bar 96, beat 3; tick 18336
  s1*3/32
  c1*13/32 % bar 97, beat 1; tick 18432
  s1*3/32
  g1*13/32 % bar 97, beat 3; tick 18528
  s1*3/32
  f,1*13/32 % bar 98, beat 1; tick 18624
  s1*3/32
  c1*13/32 % bar 98, beat 3; tick 18720
  s1*3/32
  bes,1*13/32 % bar 99, beat 1; tick 18816
  s1*3/32
  f1*13/32 % bar 99, beat 3; tick 18912
  s1*3/32
  c1*13/32 % bar 100, beat 1; tick 19008
  s1*3/32
  ees,1*13/32 % bar 100, beat 3; tick 19104
  s1*3/32
  d1*13/32 % bar 101, beat 1; tick 19200
  s1*3/32
  bes,1*13/32 % bar 101, beat 3; tick 19296
  s1*3/32
  ees,1*13/32 % bar 102, beat 1; tick 19392
  s1*3/32
  aes,1*13/32 % bar 102, beat 3; tick 19488
  s1*3/32
  g,1*13/32 % bar 103, beat 1; tick 19584
  s1*3/32
  d1*13/32 % bar 103, beat 3; tick 19680
  s1*3/32
  c1*13/32 % bar 104, beat 1; tick 19776
  s1*3/32
  g1*13/32 % bar 104, beat 3; tick 19872
  s1*3/32
  c1*13/32 % bar 105, beat 1; tick 19968
  s1*3/32
  g1*13/32 % bar 105, beat 3; tick 20064
  s1*3/32
  ees,1*13/32 % bar 106, beat 1; tick 20160
  s1*3/32
  aes,1*13/32 % bar 106, beat 3; tick 20256
  s1*3/32
  d,1*13/32 % bar 107, beat 1; tick 20352
  s1*3/32
  a,1*13/32 % bar 107, beat 3; tick 20448
  s1*3/32
  c1*15/32 % bar 108, beat 1; tick 20544
  s1*1/32
  c1*15/32 % bar 108, beat 3; tick 20640
  s1*1/32
  c1*15/32 % bar 109, beat 1; tick 20736
  s1*1/32
  c1*15/32 % bar 109, beat 3; tick 20832
  s1*1/32
  c1*15/32 % bar 110, beat 1; tick 20928
  s1*1/32
  c1*15/32 % bar 110, beat 3; tick 21024
  s1*1/32
  c1*13/16 % bar 111, beat 1; tick 21120
  s1*3/16
  c1*13/16 % bar 112, beat 1; tick 21312
  s1*3/16
  f,1*13/16 % bar 113, beat 1; tick 21504
  s1*3/16
  c1*13/16 % bar 114, beat 1; tick 21696
  s1*3/16
  aes,1*13/16 % bar 115, beat 1; tick 21888
  s1*3/16
  f,1*13/16 % bar 116, beat 1; tick 22080
  s1*3/16
  g,1*13/16 % bar 117, beat 1; tick 22272
  s1*3/16
  f,1*13/16 % bar 118, beat 1; tick 22464
  s1*3/16
  aes,1*13/16 % bar 119, beat 1; tick 22656
  s1*3/16
  g,1*13/16 % bar 120, beat 1; tick 22848
  s1*3/16
  g,1*13/16 % bar 121, beat 1; tick 23040
  s1*3/16
  c1*13/16 % bar 122, beat 1; tick 23232
  s1*3/16
  c1*13/16 % bar 123, beat 1; tick 23424
  s1*3/16
  g,1*13/16 % bar 124, beat 1; tick 23616
  s1*3/16
  c,1*13/32 % bar 125, beat 1; tick 23808
  s1*3/32
  g,1*13/32 % bar 125, beat 3; tick 23904
  s1*3/32
  bes,,1*13/32 % bar 126, beat 1; tick 24000
  s1*3/32
  g,,1*13/32 % bar 126, beat 3; tick 24096
  s1*3/32
  c,1*13/32 % bar 127, beat 1; tick 24192
  s1*3/32
  g,1*13/32 % bar 127, beat 3; tick 24288
  s1*3/32
  c,1*13/32 % bar 128, beat 1; tick 24384
  s1*3/32
  g,1*13/32 % bar 128, beat 3; tick 24480
  s1*3/32
  aes,,1*13/32 % bar 129, beat 1; tick 24576
  s1*3/32
  ees,1*13/32 % bar 129, beat 3; tick 24672
  s1*3/32
  f,,1*13/32 % bar 130, beat 1; tick 24768
  s1*3/32
  c,1*13/32 % bar 130, beat 3; tick 24864
  s1*3/32
  g,,1*13/32 % bar 131, beat 1; tick 24960
  s1*3/32
  c,1*13/32 % bar 131, beat 3; tick 25056
  s1*3/32
  g,,1*13/32 % bar 132, beat 1; tick 25152
  s1*3/32
  c,1*13/32 % bar 132, beat 3; tick 25248
  s1*3/32
  f,1*13/32 % bar 133, beat 1; tick 25344
  s1*3/32
  c1*13/32 % bar 133, beat 3; tick 25440
  s1*3/32
  f,1*13/32 % bar 134, beat 1; tick 25536
  s1*3/32
  c1*13/32 % bar 134, beat 3; tick 25632
  s1*3/32
  g,1*13/32 % bar 135, beat 1; tick 25728
  s1*3/32
  c1*13/32 % bar 135, beat 3; tick 25824
  s1*3/32
  f,1*13/32 % bar 136, beat 1; tick 25920
  s1*3/32
  c1*13/32 % bar 136, beat 3; tick 26016
  s1*3/32
  f,1*13/32 % bar 137, beat 1; tick 26112
  s1*3/32
  c1*13/32 % bar 137, beat 3; tick 26208
  s1*3/32
  g,1*13/32 % bar 138, beat 1; tick 26304
  s1*3/32
  d1*13/32 % bar 138, beat 3; tick 26400
  s1*3/32
  g,1*13/16 % bar 139, beat 1; tick 26496
  s1*3/16
  c1*13/16 % bar 140, beat 1; tick 26688
  s1*3/16
  d1*13/16 % bar 141, beat 1; tick 26880
  s1*3/16
  c1*13/16 % bar 142, beat 1; tick 27072
  s1*3/16
  c1*7/16 % bar 143, beat 1; tick 27264
  s1*1/16
  f,1*7/16 % bar 143, beat 3; tick 27360
  s1*1/16
  c1*7/16 % bar 144, beat 1; tick 27456
  s1*1/16
  f,1*7/16 % bar 144, beat 3; tick 27552
  s1*1/16
  g,1*13/16 % bar 145, beat 1; tick 27648
  s1*3/16
  c1*13/16 % bar 146, beat 1; tick 27840
  s1*3/16
  c1*13/16 % bar 147, beat 1; tick 28032
  s1*3/16
  c1*13/16 % bar 148, beat 1; tick 28224
  s1*3/16
  bes,1*13/16 % bar 149, beat 1; tick 28416
  s1*3/16
  c1*13/16 % bar 150, beat 1; tick 28608
  s1*3/16
  f,1*13/16 % bar 151, beat 1; tick 28800
  s1*3/16
  f,1*13/16 % bar 152, beat 1; tick 28992
  s1*3/16
  g,1*13/16 % bar 153, beat 1; tick 29184
  s1*3/16
  d,1*15/16 % bar 154, beat 1; tick 29376
  s1*1/16
  bes,1*15/16 % bar 155, beat 1; tick 29568
  s1*1/16
  c1*15/16 % bar 156, beat 1; tick 29760
  s1*1/16
  c,1*15/32 % bar 157, beat 1; tick 29952
  s1*1/32
  g,1*15/32 % bar 157, beat 3; tick 30048
  s1*1/32
  c1*15/32 % bar 158, beat 1; tick 30144
  s1*1/32
  g,1*15/32 % bar 158, beat 3; tick 30240
  s1*1/32
  c1*15/32 % bar 159, beat 1; tick 30336
  s1*1/32
  g,1*15/32 % bar 159, beat 3; tick 30432
  s1*1/32
  f,1*15/32 % bar 160, beat 1; tick 30528
  s1*1/32
  c1*15/32 % bar 160, beat 3; tick 30624
  s1*1/32
  bes,1*15/32 % bar 161, beat 1; tick 30720
  s1*1/32
  f,1*15/32 % bar 161, beat 3; tick 30816
  s1*1/32
  c1*15/32 % bar 162, beat 1; tick 30912
  s1*1/32
  g,1*15/32 % bar 162, beat 3; tick 31008
  s1*1/32
  c1*15/32 % bar 163, beat 1; tick 31104
  s1*1/32
  g,1*15/32 % bar 163, beat 3; tick 31200
  s1*1/32
  bes,1*15/32 % bar 164, beat 1; tick 31296
  s1*1/32
  f,1*15/32 % bar 164, beat 3; tick 31392
  s1*1/32
  f,1*15/32 % bar 165, beat 1; tick 31488
  s1*1/32
  c1*11/32 % bar 165, beat 3; tick 31584
  s1*1/32
  d1*3/32 % bar 165, beat 4.5; tick 31656
  s1*1/32
  g,1*15/32 % bar 166, beat 1; tick 31680
  s1*1/32
  d1*7/32 % bar 166, beat 3; tick 31776
  s1*1/32
  g1*7/32 % bar 166, beat 4; tick 31824
  s1*1/32
  g,1*15/32 % bar 167, beat 1; tick 31872
  s1*1/32
  d1*7/32 % bar 167, beat 3; tick 31968
  s1*1/32
  b,1*7/32 % bar 167, beat 4; tick 32016
  s1*1/32
  c1*13/16 % bar 168, beat 1; tick 32064
  s1*3/16
  bes,1*13/16 % bar 169, beat 1; tick 32256
  s1*3/16
  c1*13/16 % bar 170, beat 1; tick 32448
  s1*3/16
  aes,1*13/16 % bar 171, beat 1; tick 32640
  s1*3/16
  f,1*13/16 % bar 172, beat 1; tick 32832
  s1*3/16
  g,1*13/16 % bar 173, beat 1; tick 33024
  s1*3/16
  f,1*13/16 % bar 174, beat 1; tick 33216
  s1*3/16
  f,1*13/16 % bar 175, beat 1; tick 33408
  s1*3/16
  g,1*13/16 % bar 176, beat 1; tick 33600
  s1*3/16
  f,1*13/16 % bar 177, beat 1; tick 33792
  s1*3/16
  f,1*13/16 % bar 178, beat 1; tick 33984
  s1*3/16
  g,1*13/16 % bar 179, beat 1; tick 34176
  s1*3/16
  c1*13/16 % bar 180, beat 1; tick 34368
  s1*3/16
  c1*13/16 % bar 181, beat 1; tick 34560
  s1*3/16
  f,1*13/16 % bar 182, beat 1; tick 34752
  s1*3/16
  bes,1*13/16 % bar 183, beat 1; tick 34944
  s1*3/16
  c1*7/16 % bar 184, beat 1; tick 35136
  s1*1/16
  ees,1*7/16 % bar 184, beat 3; tick 35232
  s1*1/16
  d1*13/16 % bar 185, beat 1; tick 35328
  s1*3/16
  ees,1*7/16 % bar 186, beat 1; tick 35520
  s1*1/16
  aes,1*7/16 % bar 186, beat 3; tick 35616
  s1*1/16
  g,1*13/16 % bar 187, beat 1; tick 35712
  s1*3/16
  c1*13/32 % bar 188, beat 1; tick 35904
  s1*3/32
  g1*13/32 % bar 188, beat 3; tick 36000
  s1*3/32
  c1*13/32 % bar 189, beat 1; tick 36096
  s1*3/32
  g1*13/32 % bar 189, beat 3; tick 36192
  s1*3/32
  ees,1*13/32 % bar 190, beat 1; tick 36288
  s1*3/32
  aes,1*13/32 % bar 190, beat 3; tick 36384
  s1*3/32
  d,1*15/32 % bar 191, beat 1; tick 36480
  s1*1/32
  d,1*15/32 % bar 191, beat 3; tick 36576
  s1*1/32
  c1*15/32 % bar 192, beat 1; tick 36672
  s1*1/32
  c1*15/32 % bar 192, beat 3; tick 36768
  s1*1/32
  c1*15/32 % bar 193, beat 1; tick 36864
  s1*1/32
  c1*15/32 % bar 193, beat 3; tick 36960
  s1*1/32
  c1*31/32 % bar 194, beat 1; tick 37056
  s1*1/32
  d1*31/32 % bar 195, beat 1; tick 37248
  s1*1/32
  aes,1*31/32 % bar 196, beat 1; tick 37440
  s1*1/32
  g,1*31/32 % bar 197, beat 1; tick 37632
  s1*1/32
  f,1*31/32 % bar 198, beat 1; tick 37824
  s1*1/32
  f,1*31/32 % bar 199, beat 1; tick 38016
  s1*1/32
  g,1*31/32 % bar 200, beat 1; tick 38208
  s1*1/32
  c1*2/1 % bar 201, beat 1; tick 38400
}

staffDvoiceA = \absolute {
  g1*1/8 % bar 1, beat 1; tick 0
  d'1*1/8 % bar 1, beat 1.5; tick 24
  ees'1*1/8 % bar 1, beat 2; tick 48
  d'1*1/8 % bar 1, beat 2.5; tick 72
  s1*5/8
  g1*1/8 % bar 2, beat 1.5; tick 216
  c'1*1/8 % bar 2, beat 2; tick 240
  ees'1*1/8 % bar 2, beat 2.5; tick 264
  s1*1/8
  c'1*1/8 % bar 2, beat 3.5; tick 312
  ees'1*1/8 % bar 2, beat 4; tick 336
  g1*1/8 % bar 2, beat 4.5; tick 360
  s1*1/8
  g1*1/8 % bar 3, beat 1.5; tick 408
  c'1*1/8 % bar 3, beat 2; tick 432
  ees'1*1/8 % bar 3, beat 2.5; tick 456
  s1*1/8
  c'1*1/8 % bar 3, beat 3.5; tick 504
  ees'1*1/8 % bar 3, beat 4; tick 528
  g1*1/8 % bar 3, beat 4.5; tick 552
  s1*1/8
  g1*1/8 % bar 4, beat 1.5; tick 600
  d'1*1/8 % bar 4, beat 2; tick 624
  ees'1*1/8 % bar 4, beat 2.5; tick 648
  s1*1/8
  d'1*1/8 % bar 4, beat 3.5; tick 696
  ees'1*1/8 % bar 4, beat 4; tick 720
  g1*1/8 % bar 4, beat 4.5; tick 744
  s1*1/8
  g1*1/8 % bar 5, beat 1.5; tick 792
  c'1*1/8 % bar 5, beat 2; tick 816
  ees'1*1/8 % bar 5, beat 2.5; tick 840
  s1*1/8
  c'1*1/8 % bar 5, beat 3.5; tick 888
  ees'1*1/8 % bar 5, beat 4; tick 912
  g1*1/8 % bar 5, beat 4.5; tick 936
  s1*1/8
  g1*1/8 % bar 6, beat 1.5; tick 984
  c'1*1/8 % bar 6, beat 2; tick 1008
  ees'1*1/8 % bar 6, beat 2.5; tick 1032
  s1*1/8
  c'1*1/8 % bar 6, beat 3.5; tick 1080
  ees'1*1/8 % bar 6, beat 4; tick 1104
  g1*1/8 % bar 6, beat 4.5; tick 1128
  s1*1/8
  g1*1/8 % bar 7, beat 1.5; tick 1176
  c'1*1/8 % bar 7, beat 2; tick 1200
  ees'1*1/8 % bar 7, beat 2.5; tick 1224
  s1*1/8
  c'1*1/8 % bar 7, beat 3.5; tick 1272
  ees'1*1/8 % bar 7, beat 4; tick 1296
  g1*1/8 % bar 7, beat 4.5; tick 1320
  s1*1/8
  f1*1/8 % bar 8, beat 1.5; tick 1368
  aes1*1/8 % bar 8, beat 2; tick 1392
  c'1*1/8 % bar 8, beat 2.5; tick 1416
  s1*1/8
  aes1*1/8 % bar 8, beat 3.5; tick 1464
  c'1*1/8 % bar 8, beat 4; tick 1488
  f1*1/8 % bar 8, beat 4.5; tick 1512
  s1*1/8
  aes1*1/8 % bar 9, beat 1.5; tick 1560
  c'1*1/8 % bar 9, beat 2; tick 1584
  ees'1*1/8 % bar 9, beat 2.5; tick 1608
  s1*1/8
  c'1*1/8 % bar 9, beat 3.5; tick 1656
  ees'1*1/8 % bar 9, beat 4; tick 1680
  aes1*1/8 % bar 9, beat 4.5; tick 1704
  s1*1/8
  g1*1/8 % bar 10, beat 1.5; tick 1752
  c'1*1/8 % bar 10, beat 2; tick 1776
  ees'1*1/8 % bar 10, beat 2.5; tick 1800
  s1*1/8
  c'1*1/8 % bar 10, beat 3.5; tick 1848
  ees'1*1/8 % bar 10, beat 4; tick 1872
  g1*1/8 % bar 10, beat 4.5; tick 1896
  s1*1/8
  f1*1/8 % bar 11, beat 1.5; tick 1944
  b1*1/8 % bar 11, beat 2; tick 1968
  d'1*1/8 % bar 11, beat 2.5; tick 1992
  s1*1/8
  b1*1/8 % bar 11, beat 3.5; tick 2040
  d'1*1/8 % bar 11, beat 4; tick 2064
  f1*1/8 % bar 11, beat 4.5; tick 2088
  s1*1/8
  g1*1/8 % bar 12, beat 1.5; tick 2136
  bes1*1/8 % bar 12, beat 2; tick 2160
  ees'1*1/8 % bar 12, beat 2.5; tick 2184
  s1*1/8
  bes1*1/8 % bar 12, beat 3.5; tick 2232
  ees'1*1/8 % bar 12, beat 4; tick 2256
  g1*1/8 % bar 12, beat 4.5; tick 2280
  s1*1/8
  g1*1/8 % bar 13, beat 1.5; tick 2328
  d'1*1/8 % bar 13, beat 2; tick 2352
  ees'1*1/8 % bar 13, beat 2.5; tick 2376
  s1*1/8
  d'1*1/8 % bar 13, beat 3.5; tick 2424
  ees'1*1/8 % bar 13, beat 4; tick 2448
  g1*1/8 % bar 13, beat 4.5; tick 2472
  s1*1/8
  aes1*1/8 % bar 14, beat 1.5; tick 2520
  c'1*1/8 % bar 14, beat 2; tick 2544
  d'1*1/8 % bar 14, beat 2.5; tick 2568
  s1*1/8
  c'1*1/8 % bar 14, beat 3.5; tick 2616
  d'1*1/8 % bar 14, beat 4; tick 2640
  aes1*1/8 % bar 14, beat 4.5; tick 2664
  s1*1/8
  f1*1/8 % bar 15, beat 1.5; tick 2712
  b1*1/8 % bar 15, beat 2; tick 2736
  s1*3/8
  d'1*1/8 % bar 15, beat 4; tick 2832
  f1*1/8 % bar 15, beat 4.5; tick 2856
  s1*1/2
  g'1*7/32 % bar 16, beat 3; tick 2976
  s1*1/32
  c1*7/32 % bar 16, beat 4; tick 3024
  s1*81/32
  g'1*7/32 % bar 19, beat 3; tick 3552
  s1*1/32
  c'1*7/32 % bar 19, beat 4; tick 3600
  s1*81/32
  c''1*7/32 % bar 22, beat 3; tick 4128
  s1*1/32
  f'1*7/32 % bar 22, beat 4; tick 4176
  s1*49/32
  d''1*7/32 % bar 24, beat 3; tick 4512
  s1*1/32
  g'1*7/32 % bar 24, beat 4; tick 4560
  s1*9/32
  a,1*7/32 % bar 25, beat 2; tick 4656
  s1*1/32
  d1*7/32 % bar 25, beat 3; tick 4704
  s1*1/32
  a,1*7/32 % bar 25, beat 4; tick 4752
  s1*9/32
  f1*7/32 % bar 26, beat 2; tick 4848
  s1*1/32
  bes1*7/32 % bar 26, beat 3; tick 4896
  s1*1/32
  f1*7/32 % bar 26, beat 4; tick 4944
  s1*9/32
  g1*7/32 % bar 27, beat 2; tick 5040
  s1*1/32
  c'1*7/32 % bar 27, beat 3; tick 5088
  s1*1/32
  g1*7/32 % bar 27, beat 4; tick 5136
  s1*293/32
  g1*1/8 % bar 37, beat 1.5; tick 6936
  c'1*1/8 % bar 37, beat 2; tick 6960
  ees'1*1/8 % bar 37, beat 2.5; tick 6984
  s1*1/8
  g1*1/8 % bar 37, beat 3.5; tick 7032
  ees'1*1/8 % bar 37, beat 4; tick 7056
  c'1*3/32 % bar 37, beat 4.5; tick 7080
  s1*5/32
  g1*1/8 % bar 38, beat 1.5; tick 7128
  c'1*1/8 % bar 38, beat 2; tick 7152
  ees'1*1/8 % bar 38, beat 2.5; tick 7176
  s1*1/8
  g1*1/8 % bar 38, beat 3.5; tick 7224
  ees'1*1/8 % bar 38, beat 4; tick 7248
  c'1*3/32 % bar 38, beat 4.5; tick 7272
  s1*5/32
  g1*1/8 % bar 39, beat 1.5; tick 7320
  c'1*1/8 % bar 39, beat 2; tick 7344
  ees'1*1/8 % bar 39, beat 2.5; tick 7368
  s1*1/8
  g1*1/8 % bar 39, beat 3.5; tick 7416
  ees'1*1/8 % bar 39, beat 4; tick 7440
  c'1*3/32 % bar 39, beat 4.5; tick 7464
  s1*5/32
  g1*1/8 % bar 40, beat 1.5; tick 7512
  c'1*1/8 % bar 40, beat 2; tick 7536
  ees'1*1/8 % bar 40, beat 2.5; tick 7560
  s1*1/8
  g1*1/8 % bar 40, beat 3.5; tick 7608
  ees'1*1/8 % bar 40, beat 4; tick 7632
  c'1*3/32 % bar 40, beat 4.5; tick 7656
  s1*5/32
  aes1*1/8 % bar 41, beat 1.5; tick 7704
  c'1*1/8 % bar 41, beat 2; tick 7728
  d'1*1/8 % bar 41, beat 2.5; tick 7752
  s1*1/8
  aes1*1/8 % bar 41, beat 3.5; tick 7800
  d'1*1/8 % bar 41, beat 4; tick 7824
  c'1*3/32 % bar 41, beat 4.5; tick 7848
  s1*5/32
  g1*1/8 % bar 42, beat 1.5; tick 7896
  c'1*1/8 % bar 42, beat 2; tick 7920
  ees'1*1/8 % bar 42, beat 2.5; tick 7944
  s1*1/8
  g1*1/8 % bar 42, beat 3.5; tick 7992
  ees'1*1/8 % bar 42, beat 4; tick 8016
  c'1*3/32 % bar 42, beat 4.5; tick 8040
  s1*5/32
  f1*1/8 % bar 43, beat 1.5; tick 8088
  aes1*1/8 % bar 43, beat 2; tick 8112
  c'1*1/8 % bar 43, beat 2.5; tick 8136
  s1*1/8
  f1*1/8 % bar 43, beat 3.5; tick 8184
  c'1*1/8 % bar 43, beat 4; tick 8208
  aes1*3/32 % bar 43, beat 4.5; tick 8232
  s1*5/32
  aes1*1/8 % bar 44, beat 1.5; tick 8280
  c'1*1/8 % bar 44, beat 2; tick 8304
  ees'1*1/8 % bar 44, beat 2.5; tick 8328
  s1*1/8
  aes1*1/8 % bar 44, beat 3.5; tick 8376
  ees'1*1/8 % bar 44, beat 4; tick 8400
  c'1*3/32 % bar 44, beat 4.5; tick 8424
  s1*5/32
  g1*1/8 % bar 45, beat 1.5; tick 8472
  c'1*1/8 % bar 45, beat 2; tick 8496
  ees'1*1/8 % bar 45, beat 2.5; tick 8520
  s1*1/8
  g1*1/8 % bar 45, beat 3.5; tick 8568
  ees'1*1/8 % bar 45, beat 4; tick 8592
  c'1*3/32 % bar 45, beat 4.5; tick 8616
  s1*5/32
  aes1*1/8 % bar 46, beat 1.5; tick 8664
  c'1*1/8 % bar 46, beat 2; tick 8688
  d'1*1/8 % bar 46, beat 2.5; tick 8712
  s1*1/8
  aes1*1/8 % bar 46, beat 3.5; tick 8760
  d'1*1/8 % bar 46, beat 4; tick 8784
  c'1*3/32 % bar 46, beat 4.5; tick 8808
  s1*5/32
  f1*1/8 % bar 47, beat 1.5; tick 8856
  aes1*1/8 % bar 47, beat 2; tick 8880
  c'1*1/8 % bar 47, beat 2.5; tick 8904
  s1*1/8
  f1*1/8 % bar 47, beat 3.5; tick 8952
  c'1*1/8 % bar 47, beat 4; tick 8976
  aes1*3/32 % bar 47, beat 4.5; tick 9000
  s1*5/32
  f1*1/8 % bar 48, beat 1.5; tick 9048
  b1*1/8 % bar 48, beat 2; tick 9072
  d'1*1/8 % bar 48, beat 2.5; tick 9096
  s1*1/8
  f1*1/8 % bar 48, beat 3.5; tick 9144
  d'1*1/8 % bar 48, beat 4; tick 9168
  b1*3/32 % bar 48, beat 4.5; tick 9192
  s1*385/32
  g1*7/32 % bar 61, beat 1; tick 11520
  s1*1/32
  c'1*7/32 % bar 61, beat 2; tick 11568
  s1*1/32
  g1*7/32 % bar 61, beat 3; tick 11616
  s1*1/32
  ees1*7/32 % bar 61, beat 4; tick 11664
  s1*1/32
  g1*7/32 % bar 62, beat 1; tick 11712
  s1*1/32
  ees1*7/32 % bar 62, beat 2; tick 11760
  s1*1/32
  g1*7/32 % bar 62, beat 3; tick 11808
  s1*1/32
  c'1*7/32 % bar 62, beat 4; tick 11856
  s1*5/32
  g,1*1/8 % bar 63, beat 1.5; tick 11928
  c1*1/8 % bar 63, beat 2; tick 11952
  ees1*1/8 % bar 63, beat 2.5; tick 11976
  s1*1/8
  g,1*1/8 % bar 63, beat 3.5; tick 12024
  ees1*1/8 % bar 63, beat 4; tick 12048
  c1*3/32 % bar 63, beat 4.5; tick 12072
  s1*5/32
  g,1*1/8 % bar 64, beat 1.5; tick 12120
  c1*1/8 % bar 64, beat 2; tick 12144
  ees1*1/8 % bar 64, beat 2.5; tick 12168
  s1*1/8
  g,1*1/8 % bar 64, beat 3.5; tick 12216
  ees1*1/8 % bar 64, beat 4; tick 12240
  c1*3/32 % bar 64, beat 4.5; tick 12264
  s1*5/32
  g,1*1/8 % bar 65, beat 1.5; tick 12312
  c1*1/8 % bar 65, beat 2; tick 12336
  ees1*1/8 % bar 65, beat 2.5; tick 12360
  s1*1/8
  g,1*1/8 % bar 65, beat 3.5; tick 12408
  ees1*1/8 % bar 65, beat 4; tick 12432
  c1*3/32 % bar 65, beat 4.5; tick 12456
  s1*5/32
  g,1*1/8 % bar 66, beat 1.5; tick 12504
  c1*1/8 % bar 66, beat 2; tick 12528
  ees1*1/8 % bar 66, beat 2.5; tick 12552
  s1*1/8
  g,1*1/8 % bar 66, beat 3.5; tick 12600
  ees1*1/8 % bar 66, beat 4; tick 12624
  c1*3/32 % bar 66, beat 4.5; tick 12648
  s1*5/32
  g,1*1/8 % bar 67, beat 1.5; tick 12696
  c1*1/8 % bar 67, beat 2; tick 12720
  ees1*1/8 % bar 67, beat 2.5; tick 12744
  s1*1/8
  g,1*1/8 % bar 67, beat 3.5; tick 12792
  ees1*1/8 % bar 67, beat 4; tick 12816
  c1*3/32 % bar 67, beat 4.5; tick 12840
  s1*5/32
  g,1*1/8 % bar 68, beat 1.5; tick 12888
  c1*1/8 % bar 68, beat 2; tick 12912
  ees1*1/8 % bar 68, beat 2.5; tick 12936
  s1*1/8
  g,1*1/8 % bar 68, beat 3.5; tick 12984
  ees1*1/8 % bar 68, beat 4; tick 13008
  c1*3/32 % bar 68, beat 4.5; tick 13032
  s1*5/32
  f,1*1/8 % bar 69, beat 1.5; tick 13080
  aes,1*1/8 % bar 69, beat 2; tick 13104
  c1*1/8 % bar 69, beat 2.5; tick 13128
  s1*1/8
  f,1*1/8 % bar 69, beat 3.5; tick 13176
  c1*1/8 % bar 69, beat 4; tick 13200
  aes,1*3/32 % bar 69, beat 4.5; tick 13224
  s1*5/32
  f,1*1/8 % bar 70, beat 1.5; tick 13272
  aes,1*1/8 % bar 70, beat 2; tick 13296
  c1*1/8 % bar 70, beat 2.5; tick 13320
  s1*1/8
  f,1*1/8 % bar 70, beat 3.5; tick 13368
  c1*1/8 % bar 70, beat 4; tick 13392
  aes,1*3/32 % bar 70, beat 4.5; tick 13416
  s1*5/32
  g,1*1/8 % bar 71, beat 1.5; tick 13464
  bes,1*1/8 % bar 71, beat 2; tick 13488
  d1*1/8 % bar 71, beat 2.5; tick 13512
  s1*1/8
  g,1*1/8 % bar 71, beat 3.5; tick 13560
  d1*1/8 % bar 71, beat 4; tick 13584
  bes,1*3/32 % bar 71, beat 4.5; tick 13608
  s1*9/32
  a,1*7/32 % bar 72, beat 2; tick 13680
  s1*1/32
  d1*7/32 % bar 72, beat 3; tick 13728
  s1*1/32
  a,1*7/32 % bar 72, beat 4; tick 13776
  s1*9/32
  f,1*7/32 % bar 73, beat 2; tick 13872
  s1*1/32
  bes,1*7/32 % bar 73, beat 3; tick 13920
  s1*1/32
  f,1*7/32 % bar 73, beat 4; tick 13968
  s1*9/32
  g,1*7/32 % bar 74, beat 2; tick 14064
  s1*1/32
  c1*7/32 % bar 74, beat 3; tick 14112
  s1*1/32
  g,1*7/32 % bar 74, beat 4; tick 14160
  s1*297/32
  c'1*7/32 % bar 84, beat 2; tick 15984
  s1*1/32
  ees'1*7/32 % bar 84, beat 3; tick 16032
  s1*1/32
  c'1*7/32 % bar 84, beat 4; tick 16080
  s1*9/32
  c'1*7/32 % bar 85, beat 2; tick 16176
  s1*1/32
  ees'1*7/32 % bar 85, beat 3; tick 16224
  s1*1/32
  c'1*7/32 % bar 85, beat 4; tick 16272
  s1*9/32
  c'1*7/32 % bar 86, beat 2; tick 16368
  s1*1/32
  ees'1*7/32 % bar 86, beat 3; tick 16416
  s1*17/32
  c'1*7/32 % bar 87, beat 2; tick 16560
  s1*1/32
  ees'1*7/32 % bar 87, beat 3; tick 16608
  s1*1/32
  c'1*7/32 % bar 87, beat 4; tick 16656
  s1*9/32
  c'1*7/32 % bar 88, beat 2; tick 16752
  s1*1/32
  d'1*7/32 % bar 88, beat 3; tick 16800
  s1*1/32
  c'1*7/32 % bar 88, beat 4; tick 16848
  s1*9/32
  c'1*7/32 % bar 89, beat 2; tick 16944
  s1*1/32
  ees'1*7/32 % bar 89, beat 3; tick 16992
  s1*17/32
  aes1*7/32 % bar 90, beat 2; tick 17136
  s1*1/32
  c'1*7/32 % bar 90, beat 3; tick 17184
  s1*1/32
  aes1*7/32 % bar 90, beat 4; tick 17232
  s1*9/32
  c'1*7/32 % bar 91, beat 2; tick 17328
  s1*1/32
  ees'1*7/32 % bar 91, beat 3; tick 17376
  s1*1/32
  c'1*7/32 % bar 91, beat 4; tick 17424
  s1*9/32
  c'1*7/32 % bar 92, beat 2; tick 17520
  s1*1/32
  ees'1*7/32 % bar 92, beat 3; tick 17568
  s1*1/32
  c'1*7/32 % bar 92, beat 4; tick 17616
  s1*9/32
  c'1*7/32 % bar 93, beat 2; tick 17712
  s1*1/32
  d'1*7/32 % bar 93, beat 3; tick 17760
  s1*1/32
  c'1*7/32 % bar 93, beat 4; tick 17808
  s1*9/32
  aes1*7/32 % bar 94, beat 2; tick 17904
  s1*1/32
  c'1*7/32 % bar 94, beat 3; tick 17952
  s1*1/32
  aes1*7/32 % bar 94, beat 4; tick 18000
  s1*9/32
  b1*7/32 % bar 95, beat 2; tick 18096
  s1*1/32
  d'1*7/32 % bar 95, beat 3; tick 18144
  s1*1/32
  b1*7/32 % bar 95, beat 4; tick 18192
  s1*385/32
  g1*7/32 % bar 108, beat 1; tick 20544
  s1*1/32
  c'1*7/32 % bar 108, beat 2; tick 20592
  s1*1/32
  g1*7/32 % bar 108, beat 3; tick 20640
  s1*1/32
  ees1*7/32 % bar 108, beat 4; tick 20688
  s1*1/32
  g1*7/32 % bar 109, beat 1; tick 20736
  s1*1/32
  ees1*7/32 % bar 109, beat 2; tick 20784
  s1*1/32
  g1*7/32 % bar 109, beat 3; tick 20832
  s1*1/32
  c'1*7/32 % bar 109, beat 4; tick 20880
  s1*1/32
  g1*7/32 % bar 110, beat 1; tick 20928
  s1*1/32
  ees1*7/32 % bar 110, beat 2; tick 20976
  s1*1/32
  g1*7/32 % bar 110, beat 3; tick 21024
  s1*1/32
  ees1*7/32 % bar 110, beat 4; tick 21072
  s1*9/32
  c'1*7/32 % bar 111, beat 2; tick 21168
  s1*1/32
  ees'1*7/32 % bar 111, beat 3; tick 21216
  s1*1/32
  c'1*7/32 % bar 111, beat 4; tick 21264
  s1*9/32
  d'1*7/32 % bar 112, beat 2; tick 21360
  s1*1/32
  ees'1*7/32 % bar 112, beat 3; tick 21408
  s1*1/32
  d'1*7/32 % bar 112, beat 4; tick 21456
  s1*9/32
  c'1*7/32 % bar 113, beat 2; tick 21552
  s1*1/32
  ees'1*7/32 % bar 113, beat 3; tick 21600
  s1*1/32
  c'1*7/32 % bar 113, beat 4; tick 21648
  s1*9/32
  c'1*7/32 % bar 114, beat 2; tick 21744
  s1*1/32
  ees'1*7/32 % bar 114, beat 3; tick 21792
  s1*17/32
  c'1*7/32 % bar 115, beat 2; tick 21936
  s1*1/32
  ees'1*7/32 % bar 115, beat 3; tick 21984
  s1*1/32
  c'1*7/32 % bar 115, beat 4; tick 22032
  s1*9/32
  c'1*7/32 % bar 116, beat 2; tick 22128
  s1*1/32
  d'1*7/32 % bar 116, beat 3; tick 22176
  s1*1/32
  c'1*7/32 % bar 116, beat 4; tick 22224
  s1*9/32
  c'1*7/32 % bar 117, beat 2; tick 22320
  s1*1/32
  ees'1*7/32 % bar 117, beat 3; tick 22368
  s1*1/32
  c'1*7/32 % bar 117, beat 4; tick 22416
  s1*9/32
  c'1*7/32 % bar 118, beat 2; tick 22512
  s1*1/32
  ees'1*7/32 % bar 118, beat 3; tick 22560
  s1*17/32
  c'1*7/32 % bar 119, beat 2; tick 22704
  s1*1/32
  ees'1*7/32 % bar 119, beat 3; tick 22752
  s1*1/32
  c'1*7/32 % bar 119, beat 4; tick 22800
  s1*9/32
  c'1*7/32 % bar 120, beat 2; tick 22896
  s1*1/32
  ees'1*7/32 % bar 120, beat 3; tick 22944
  s1*1/32
  c'1*7/32 % bar 120, beat 4; tick 22992
  s1*9/32
  b1*7/32 % bar 121, beat 2; tick 23088
  s1*9/32
  b1*7/32 % bar 121, beat 4; tick 23184
  s1*9/32
  c'1*7/32 % bar 122, beat 2; tick 23280
  s1*1/32
  ees'1*7/32 % bar 122, beat 3; tick 23328
  s1*1/32
  c'1*7/32 % bar 122, beat 4; tick 23376
  s1*9/32
  d'1*7/32 % bar 123, beat 2; tick 23472
  s1*1/32
  ees'1*7/32 % bar 123, beat 3; tick 23520
  s1*1/32
  d'1*7/32 % bar 123, beat 4; tick 23568
  s1*9/32
  b1*7/32 % bar 124, beat 2; tick 23664
  s1*1/32
  d'1*7/32 % bar 124, beat 3; tick 23712
  s1*1/32
  b1*7/32 % bar 124, beat 4; tick 23760
  s1*449/32
  g'1*1/8 % bar 139, beat 1; tick 26496
  c''1*1/8 % bar 139, beat 1.5; tick 26520
  ees''1*1/8 % bar 139, beat 2; tick 26544
  c''1*1/8 % bar 139, beat 2.5; tick 26568
  ges'1*1/8 % bar 139, beat 3; tick 26592
  c''1*1/8 % bar 139, beat 3.5; tick 26616
  ees''1*1/8 % bar 139, beat 4; tick 26640
  c''1*1/8 % bar 139, beat 4.5; tick 26664
  g'1*1/8 % bar 140, beat 1; tick 26688
  c''1*1/8 % bar 140, beat 1.5; tick 26712
  ees''1*1/8 % bar 140, beat 2; tick 26736
  c''1*1/8 % bar 140, beat 2.5; tick 26760
  g''1*1/8 % bar 140, beat 3; tick 26784
  c''1*1/8 % bar 140, beat 3.5; tick 26808
  d''1*1/8 % bar 140, beat 4; tick 26832
  c''1*1/8 % bar 140, beat 4.5; tick 26856
  g'1*1/8 % bar 141, beat 1; tick 26880
  c''1*1/8 % bar 141, beat 1.5; tick 26904
  ees''1*1/8 % bar 141, beat 2; tick 26928
  c''1*1/8 % bar 141, beat 2.5; tick 26952
  bes'1*1/8 % bar 141, beat 3; tick 26976
  ees''1*1/8 % bar 141, beat 3.5; tick 27000
  g''1*1/8 % bar 141, beat 4; tick 27024
  ees''1*1/8 % bar 141, beat 4.5; tick 27048
  g'1*1/8 % bar 142, beat 1; tick 27072
  d''1*1/8 % bar 142, beat 1.5; tick 27096
  g''1*1/8 % bar 142, beat 2; tick 27120
  ees''1*1/8 % bar 142, beat 2.5; tick 27144
  c''1*1/8 % bar 142, beat 3; tick 27168
  bes'1*1/8 % bar 142, beat 3.5; tick 27192
  ees''1*1/8 % bar 142, beat 4; tick 27216
  c''1*1/8 % bar 142, beat 4.5; tick 27240
  c''1*1/16 % bar 143, beat 1; tick 27264
  ees''1*1/16 % bar 143, beat 1.25; tick 27276
  g''1*1/16 % bar 143, beat 1.5; tick 27288
  c'''1*1/16 % bar 143, beat 1.75; tick 27300
  ees'''1*1/16 % bar 143, beat 2; tick 27312
  c'''1*1/16 % bar 143, beat 2.25; tick 27324
  g''1*1/16 % bar 143, beat 2.5; tick 27336
  ees''1*1/16 % bar 143, beat 2.75; tick 27348
  f'1*1/16 % bar 143, beat 3; tick 27360
  aes'1*1/16 % bar 143, beat 3.25; tick 27372
  c''1*1/16 % bar 143, beat 3.5; tick 27384
  f''1*1/16 % bar 143, beat 3.75; tick 27396
  aes''1*1/16 % bar 143, beat 4; tick 27408
  f''1*1/16 % bar 143, beat 4.25; tick 27420
  c''1*1/16 % bar 143, beat 4.5; tick 27432
  aes'1*1/16 % bar 143, beat 4.75; tick 27444
  c'1*1/16 % bar 144, beat 1; tick 27456
  ees'1*1/16 % bar 144, beat 1.25; tick 27468
  g'1*1/16 % bar 144, beat 1.5; tick 27480
  c''1*1/16 % bar 144, beat 1.75; tick 27492
  ees''1*1/16 % bar 144, beat 2; tick 27504
  c''1*1/16 % bar 144, beat 2.25; tick 27516
  g'1*1/16 % bar 144, beat 2.5; tick 27528
  ees'1*1/16 % bar 144, beat 2.75; tick 27540
  f1*1/16 % bar 144, beat 3; tick 27552
  aes1*1/16 % bar 144, beat 3.25; tick 27564
  c'1*1/16 % bar 144, beat 3.5; tick 27576
  f'1*1/16 % bar 144, beat 3.75; tick 27588
  aes'1*1/16 % bar 144, beat 4; tick 27600
  f'1*1/16 % bar 144, beat 4.25; tick 27612
  c'1*1/16 % bar 144, beat 4.5; tick 27624
  aes1*1/16 % bar 144, beat 4.75; tick 27636
  s1*1/8
  g1*1/8 % bar 145, beat 1.5; tick 27672
  c'1*1/8 % bar 145, beat 2; tick 27696
  ees'1*1/8 % bar 145, beat 2.5; tick 27720
  s1*1/8
  g1*1/8 % bar 145, beat 3.5; tick 27768
  ees'1*1/8 % bar 145, beat 4; tick 27792
  c'1*3/32 % bar 145, beat 4.5; tick 27816
  s1*5/32
  g1*1/8 % bar 146, beat 1.5; tick 27864
  c'1*1/8 % bar 146, beat 2; tick 27888
  ees'1*1/8 % bar 146, beat 2.5; tick 27912
  s1*1/8
  g1*1/8 % bar 146, beat 3.5; tick 27960
  ees'1*1/8 % bar 146, beat 4; tick 27984
  c'1*3/32 % bar 146, beat 4.5; tick 28008
  s1*5/32
  g1*1/8 % bar 147, beat 1.5; tick 28056
  c'''1*3/32 % bar 147, beat 2; tick 28080
  s1*1/32
  bes''1*3/32 % bar 147, beat 2.5; tick 28104
  s1*1/32
  g'''1*3/32 % bar 147, beat 3; tick 28128
  s1*1/32
  f'''1*1/32 % bar 147, beat 3.5; tick 28152
  s1*1/32
  ees'''1*1/32 % bar 147, beat 3.75; tick 28164
  s1*1/32
  d'''1*3/32 % bar 147, beat 4; tick 28176
  s1*1/32
  d'''1*1/32 % bar 147, beat 4.5; tick 28200
  s1*1/32
  d'''1*1/32 % bar 147, beat 4.75; tick 28212
  s1*5/32
  g1*1/8 % bar 148, beat 1.5; tick 28248
  c'1*1/8 % bar 148, beat 2; tick 28272
  ees'1*1/8 % bar 148, beat 2.5; tick 28296
  s1*1/8
  g1*1/8 % bar 148, beat 3.5; tick 28344
  ees'1*1/8 % bar 148, beat 4; tick 28368
  c'1*3/32 % bar 148, beat 4.5; tick 28392
  s1*5/32
  g1*1/8 % bar 149, beat 1.5; tick 28440
  c'1*1/8 % bar 149, beat 2; tick 28464
  ees'1*1/8 % bar 149, beat 2.5; tick 28488
  s1*1/8
  g1*1/8 % bar 149, beat 3.5; tick 28536
  ees'1*1/8 % bar 149, beat 4; tick 28560
  c'1*3/32 % bar 149, beat 4.5; tick 28584
  s1*5/32
  g1*1/8 % bar 150, beat 1.5; tick 28632
  c'''1*3/32 % bar 150, beat 2; tick 28656
  s1*1/32
  ees'1*1/8 % bar 150, beat 2.5; tick 28680
  ees'''1*3/32 % bar 150, beat 3; tick 28704
  s1*1/32
  d'''1*1/32 % bar 150, beat 3.5; tick 28728
  s1*1/32
  c'''1*1/32 % bar 150, beat 3.75; tick 28740
  s1*1/32
  bes''1*3/32 % bar 150, beat 4; tick 28752
  s1*1/32
  bes''1*1/32 % bar 150, beat 4.5; tick 28776
  s1*1/32
  bes''1*1/32 % bar 150, beat 4.75; tick 28788
  s1*5/32
  f1*1/8 % bar 151, beat 1.5; tick 28824
  aes1*1/8 % bar 151, beat 2; tick 28848
  c'1*1/8 % bar 151, beat 2.5; tick 28872
  s1*1/8
  f1*1/8 % bar 151, beat 3.5; tick 28920
  aes''1*3/32 % bar 151, beat 4; tick 28944
  s1*1/32
  aes1*3/32 % bar 151, beat 4.5; tick 28968
  s1*1/32
  aes''1*3/32 % bar 152, beat 1; tick 28992
  s1*1/32
  g''1*1/32 % bar 152, beat 1.5; tick 29016
  s1*3/32
  aes1*1/8 % bar 152, beat 2; tick 29040
  c'1*1/8 % bar 152, beat 2.5; tick 29064
  s1*1/8
  f1*1/8 % bar 152, beat 3.5; tick 29112
  c'1*1/8 % bar 152, beat 4; tick 29136
  aes1*3/32 % bar 152, beat 4.5; tick 29160
  s1*5/32
  g1*1/8 % bar 153, beat 1.5; tick 29208
  f''1*3/32 % bar 153, beat 2; tick 29232
  s1*1/32
  ees''1*3/32 % bar 153, beat 2.5; tick 29256
  s1*1/32
  f''1*3/32 % bar 153, beat 3; tick 29280
  s1*1/32
  g''1*3/32 % bar 153, beat 3.5; tick 29304
  s1*1/32
  g''1*3/32 % bar 153, beat 4; tick 29328
  s1*1/32
  g''1*1/32 % bar 153, beat 4.5; tick 29352
  s1*1/32
  g''1*1/32 % bar 153, beat 4.75; tick 29364
  s1*9/32
  a,1*7/32 % bar 154, beat 2; tick 29424
  s1*1/32
  d1*7/32 % bar 154, beat 3; tick 29472
  s1*1/32
  a,1*7/32 % bar 154, beat 4; tick 29520
  s1*9/32
  f1*7/32 % bar 155, beat 2; tick 29616
  s1*1/32
  bes1*7/32 % bar 155, beat 3; tick 29664
  s1*1/32
  f1*7/32 % bar 155, beat 4; tick 29712
  s1*9/32
  g1*7/32 % bar 156, beat 2; tick 29808
  s1*1/32
  c'1*7/32 % bar 156, beat 3; tick 29856
  s1*1/32
  g1*7/32 % bar 156, beat 4; tick 29904
  s1*1/32
  c1*1/8 % bar 157, beat 1; tick 29952
  ees1*1/8 % bar 157, beat 1.5; tick 29976
  g1*1/8 % bar 157, beat 2; tick 30000
  c'1*1/8 % bar 157, beat 2.5; tick 30024
  c1*1/16 % bar 157, beat 3; tick 30048
  ees1*1/16 % bar 157, beat 3.25; tick 30060
  g1*1/16 % bar 157, beat 3.5; tick 30072
  c'1*1/16 % bar 157, beat 3.75; tick 30084
  ees'1*1/16 % bar 157, beat 4; tick 30096
  g'1*1/16 % bar 157, beat 4.25; tick 30108
  c''1*1/16 % bar 157, beat 4.5; tick 30120
  g''1*1/16 % bar 157, beat 4.75; tick 30132
  s1*1/8
  g'1*1/8 % bar 158, beat 1.5; tick 30168
  ees'1*1/8 % bar 158, beat 2; tick 30192
  s1*1/4
  g'1*1/8 % bar 158, beat 3.5; tick 30264
  s1*1/8
  ees''1*1/8 % bar 158, beat 4.5; tick 30312
  s1*1/8
  g'1*1/8 % bar 159, beat 1.5; tick 30360
  s1*1/8
  c''1*1/8 % bar 159, beat 2.5; tick 30408
  s1*1/8
  ees''1*1/8 % bar 159, beat 3.5; tick 30456
  c''1*1/8 % bar 159, beat 4; tick 30480
  c''1*1/8 % bar 159, beat 4.5; tick 30504
  s1*1/8
  c''1*1/8 % bar 160, beat 1.5; tick 30552
  aes'1*1/8 % bar 160, beat 2; tick 30576
  s1*1/4
  c''1*1/8 % bar 160, beat 3.5; tick 30648
  s1*1/8
  f''1*1/8 % bar 160, beat 4.5; tick 30696
  s1*1/8
  bes'1*1/8 % bar 161, beat 1.5; tick 30744
  s1*1/8
  f'1*1/8 % bar 161, beat 2.5; tick 30792
  s1*1/8
  f'1*1/8 % bar 161, beat 3.5; tick 30840
  d''1*1/8 % bar 161, beat 4; tick 30864
  f''1*1/8 % bar 161, beat 4.5; tick 30888
  s1*1/8
  g'1*1/8 % bar 162, beat 1.5; tick 30936
  ees'1*1/8 % bar 162, beat 2; tick 30960
  s1*1/4
  g'1*1/8 % bar 162, beat 3.5; tick 31032
  s1*1/8
  ees''1*1/8 % bar 162, beat 4.5; tick 31080
  s1*1/8
  g'1*1/8 % bar 163, beat 1.5; tick 31128
  s1*1/8
  c''1*1/8 % bar 163, beat 2.5; tick 31176
  s1*1/8
  ees''1*1/8 % bar 163, beat 3.5; tick 31224
  c''1*1/8 % bar 163, beat 4; tick 31248
  ees''1*1/8 % bar 163, beat 4.5; tick 31272
  s1*1/8
  f''1*1/8 % bar 164, beat 1.5; tick 31320
  s1*1/8
  d''1*1/8 % bar 164, beat 2.5; tick 31368
  f''1*1/8 % bar 164, beat 3; tick 31392
  bes'1*1/8 % bar 164, beat 3.5; tick 31416
  s1*1/8
  g''1*1/8 % bar 164, beat 4.5; tick 31464
  s1*1/8
  f''1*1/8 % bar 165, beat 1.5; tick 31512
  ees''1*1/8 % bar 165, beat 2; tick 31536
  c''1*1/8 % bar 165, beat 2.5; tick 31560
  s1*1/8
  aes'1*1/8 % bar 165, beat 3.5; tick 31608
  s1*1/8
  g''1*1/16 % bar 165, beat 4.5; tick 31656
  f''1*1/16 % bar 165, beat 4.75; tick 31668
  s1*1/8
  g'1*1/16 % bar 166, beat 1.5; tick 31704
  bes'1*1/16 % bar 166, beat 1.75; tick 31716
  d''1*1/16 % bar 166, beat 2; tick 31728
  f''1*1/16 % bar 166, beat 2.25; tick 31740
  ees''1*1/16 % bar 166, beat 2.5; tick 31752
  d''1*1/16 % bar 166, beat 2.75; tick 31764
  c''1*1/16 % bar 166, beat 3; tick 31776
  bes'1*1/16 % bar 166, beat 3.25; tick 31788
  aes'1*1/16 % bar 166, beat 3.5; tick 31800
  g'1*1/16 % bar 166, beat 3.75; tick 31812
  f'1*1/16 % bar 166, beat 4; tick 31824
  ees'1*1/16 % bar 166, beat 4.25; tick 31836
  d'1*1/16 % bar 166, beat 4.5; tick 31848
  c'1*1/16 % bar 166, beat 4.75; tick 31860
  bes1*1/8 % bar 167, beat 1; tick 31872
  aes1*1/16 % bar 167, beat 1.5; tick 31896
  g1*1/16 % bar 167, beat 1.75; tick 31908
  f1*1/8 % bar 167, beat 2; tick 31920
  ees1*1/16 % bar 167, beat 2.5; tick 31944
  f1*1/16 % bar 167, beat 2.75; tick 31956
  g1*1/2 % bar 167, beat 3; tick 31968
  c''1*3/32 % bar 168, beat 1; tick 32064
  s1*1/32
  g''1*3/32 % bar 168, beat 1.5; tick 32088
  s1*1/32
  c''1*3/32 % bar 168, beat 2; tick 32112
  s1*1/32
  g''1*3/32 % bar 168, beat 2.5; tick 32136
  s1*1/32
  c''1*3/32 % bar 168, beat 3; tick 32160
  s1*1/32
  g''1*3/32 % bar 168, beat 3.5; tick 32184
  s1*1/32
  c'''1*3/32 % bar 168, beat 4; tick 32208
  s1*1/32
  g''1*3/32 % bar 168, beat 4.5; tick 32232
  s1*1/32
  g''1*3/32 % bar 169, beat 1; tick 32256
  s1*1/32
  c'''1*3/32 % bar 169, beat 1.5; tick 32280
  s1*1/32
  g''1*3/32 % bar 169, beat 2; tick 32304
  s1*1/32
  c''1*3/32 % bar 169, beat 2.5; tick 32328
  s1*1/32
  d''1*3/32 % bar 169, beat 3; tick 32352
  s1*1/32
  g''1*3/32 % bar 169, beat 3.5; tick 32376
  s1*1/32
  f'1*3/32 % bar 169, beat 4; tick 32400
  s1*1/32
  bes'1*3/32 % bar 169, beat 4.5; tick 32424
  s1*1/32
  g''1*3/32 % bar 170, beat 1; tick 32448
  s1*1/32
  c''1*3/32 % bar 170, beat 1.5; tick 32472
  s1*1/32
  g'1*3/32 % bar 170, beat 2; tick 32496
  s1*1/32
  c''1*3/32 % bar 170, beat 2.5; tick 32520
  s1*1/32
  g''1*3/32 % bar 170, beat 3; tick 32544
  s1*1/32
  g'1*3/32 % bar 170, beat 3.5; tick 32568
  s1*1/32
  ees''1*3/32 % bar 170, beat 4; tick 32592
  s1*1/32
  c''1*3/32 % bar 170, beat 4.5; tick 32616
  s1*1/32
  c''1*3/32 % bar 171, beat 1; tick 32640
  s1*1/32
  g''1*3/32 % bar 171, beat 1.5; tick 32664
  s1*1/32
  c''1*3/32 % bar 171, beat 2; tick 32688
  s1*1/32
  g''1*3/32 % bar 171, beat 2.5; tick 32712
  s1*1/32
  c''1*3/32 % bar 171, beat 3; tick 32736
  s1*1/32
  c'''1*3/32 % bar 171, beat 3.5; tick 32760
  s1*1/32
  bes''1*3/32 % bar 171, beat 4; tick 32784
  s1*1/32
  c''1*3/32 % bar 171, beat 4.5; tick 32808
  s1*1/32
  g''1*3/32 % bar 172, beat 1; tick 32832
  s1*1/32
  f''1*3/32 % bar 172, beat 1.5; tick 32856
  s1*1/32
  ees''1*3/32 % bar 172, beat 2; tick 32880
  s1*1/32
  bes'1*3/32 % bar 172, beat 2.5; tick 32904
  s1*1/32
  d''1*3/32 % bar 172, beat 3; tick 32928
  s1*1/32
  c''1*3/32 % bar 172, beat 3.5; tick 32952
  s1*1/32
  bes'1*3/32 % bar 172, beat 4; tick 32976
  s1*1/32
  f''1*3/32 % bar 172, beat 4.5; tick 33000
  s1*1/32
  c''1*3/32 % bar 173, beat 1; tick 33024
  s1*1/32
  g'1*3/32 % bar 173, beat 1.5; tick 33048
  s1*1/32
  c''1*3/32 % bar 173, beat 2; tick 33072
  s1*1/32
  g''1*3/32 % bar 173, beat 2.5; tick 33096
  s1*1/32
  c''1*3/32 % bar 173, beat 3; tick 33120
  s1*1/32
  g'1*3/32 % bar 173, beat 3.5; tick 33144
  s1*1/32
  c''1*3/32 % bar 173, beat 4; tick 33168
  s1*1/32
  c''1*3/32 % bar 173, beat 4.5; tick 33192
  s1*1/32
  aes''1*3/32 % bar 174, beat 1; tick 33216
  s1*1/32
  c'''1*3/32 % bar 174, beat 1.5; tick 33240
  s1*1/32
  g''1*3/32 % bar 174, beat 2; tick 33264
  s1*1/32
  ees''1*3/32 % bar 174, beat 2.5; tick 33288
  s1*1/32
  f''1*3/32 % bar 174, beat 3; tick 33312
  s1*1/32
  c''1*3/32 % bar 174, beat 3.5; tick 33336
  s1*1/32
  f''1*3/32 % bar 174, beat 4; tick 33360
  s1*1/32
  aes''1*3/32 % bar 174, beat 4.5; tick 33384
  s1*1/32
  f''1*3/32 % bar 175, beat 1; tick 33408
  s1*1/32
  ees''1*3/32 % bar 175, beat 1.5; tick 33432
  s1*1/32
  f''1*3/32 % bar 175, beat 2; tick 33456
  s1*1/32
  d''1*3/32 % bar 175, beat 2.5; tick 33480
  s1*1/32
  aes''1*3/32 % bar 175, beat 3; tick 33504
  s1*1/32
  d''1*3/32 % bar 175, beat 3.5; tick 33528
  s1*1/32
  c'''1*3/32 % bar 175, beat 4; tick 33552
  s1*1/32
  f''1*3/32 % bar 175, beat 4.5; tick 33576
  s1*1/32
  g''1*3/32 % bar 176, beat 1; tick 33600
  s1*1/32
  f''1*3/32 % bar 176, beat 1.5; tick 33624
  s1*1/32
  g''1*3/32 % bar 176, beat 2; tick 33648
  s1*1/32
  c'''1*3/32 % bar 176, beat 2.5; tick 33672
  s1*1/32
  g''1*3/32 % bar 176, beat 3; tick 33696
  s1*1/32
  g''1*3/32 % bar 176, beat 3.5; tick 33720
  s1*1/32
  aes''1*3/32 % bar 176, beat 4; tick 33744
  s1*1/32
  g''1*1/32 % bar 176, beat 4.5; tick 33768
  s1*1/32
  aes''1*1/32 % bar 176, beat 4.75; tick 33780
  s1*1/32
  g''1*3/32 % bar 177, beat 1; tick 33792
  s1*1/32
  ees''1*3/32 % bar 177, beat 1.5; tick 33816
  s1*1/32
  f''1*3/32 % bar 177, beat 2; tick 33840
  s1*1/32
  d''1*3/32 % bar 177, beat 2.5; tick 33864
  s1*1/32
  f''1*3/32 % bar 177, beat 3; tick 33888
  s1*1/32
  f''1*3/32 % bar 177, beat 3.5; tick 33912
  s1*1/32
  f''1*3/32 % bar 177, beat 4; tick 33936
  s1*1/32
  d''1*3/32 % bar 177, beat 4.5; tick 33960
  s1*1/32
  f''1*3/32 % bar 178, beat 1; tick 33984
  s1*1/32
  f''1*3/32 % bar 178, beat 1.5; tick 34008
  s1*1/32
  f''1*3/32 % bar 178, beat 2; tick 34032
  s1*1/32
  g''1*3/32 % bar 178, beat 2.5; tick 34056
  s1*1/32
  aes''1*3/32 % bar 178, beat 3; tick 34080
  s1*1/32
  bes''1*3/32 % bar 178, beat 3.5; tick 34104
  s1*1/32
  c'''1*3/32 % bar 178, beat 4; tick 34128
  s1*1/32
  bes''1*1/32 % bar 178, beat 4.5; tick 34152
  s1*1/32
  c'''1*1/32 % bar 178, beat 4.75; tick 34164
  s1*1/32
  g''1*3/32 % bar 179, beat 1; tick 34176
  s1*1/32
  b''1*3/32 % bar 179, beat 1.5; tick 34200
  s1*1/32
  d'''1*3/32 % bar 179, beat 2; tick 34224
  s1*1/32
  b''1*3/32 % bar 179, beat 2.5; tick 34248
  s1*1/32
  g''1*3/32 % bar 179, beat 3; tick 34272
  s1*1/32
  f''1*3/32 % bar 179, beat 3.5; tick 34296
  s1*5/32
  b'1*3/32 % bar 179, beat 4.5; tick 34344
  s1*5/32
  g1*1/8 % bar 180, beat 1.5; tick 34392
  c'1*1/8 % bar 180, beat 2; tick 34416
  ees'1*1/8 % bar 180, beat 2.5; tick 34440
  s1*1/8
  g1*1/8 % bar 180, beat 3.5; tick 34488
  ees'1*1/8 % bar 180, beat 4; tick 34512
  c'1*3/32 % bar 180, beat 4.5; tick 34536
  s1*5/32
  g1*1/8 % bar 181, beat 1.5; tick 34584
  c'1*1/8 % bar 181, beat 2; tick 34608
  ees'1*1/8 % bar 181, beat 2.5; tick 34632
  s1*1/8
  g1*1/8 % bar 181, beat 3.5; tick 34680
  ees'1*1/8 % bar 181, beat 4; tick 34704
  c'1*3/32 % bar 181, beat 4.5; tick 34728
  s1*5/32
  f1*1/8 % bar 182, beat 1.5; tick 34776
  aes1*1/8 % bar 182, beat 2; tick 34800
  c'1*1/8 % bar 182, beat 2.5; tick 34824
  s1*1/8
  f1*1/8 % bar 182, beat 3.5; tick 34872
  c'1*1/8 % bar 182, beat 4; tick 34896
  aes1*3/32 % bar 182, beat 4.5; tick 34920
  s1*5/32
  f1*1/8 % bar 183, beat 1.5; tick 34968
  bes1*1/8 % bar 183, beat 2; tick 34992
  d'1*1/8 % bar 183, beat 2.5; tick 35016
  s1*1/8
  f1*1/8 % bar 183, beat 3.5; tick 35064
  d'1*1/8 % bar 183, beat 4; tick 35088
  bes1*3/32 % bar 183, beat 4.5; tick 35112
  s1*5/32
  g1*1/8 % bar 184, beat 1.5; tick 35160
  c'1*1/8 % bar 184, beat 2; tick 35184
  ees'1*3/32 % bar 184, beat 2.5; tick 35208
  s1*5/32
  g1*1/8 % bar 184, beat 3.5; tick 35256
  bes1*1/8 % bar 184, beat 4; tick 35280
  ees'1*3/32 % bar 184, beat 4.5; tick 35304
  s1*5/32
  f1*1/8 % bar 185, beat 1.5; tick 35352
  bes1*1/8 % bar 185, beat 2; tick 35376
  d'1*1/8 % bar 185, beat 2.5; tick 35400
  s1*1/8
  f1*1/8 % bar 185, beat 3.5; tick 35448
  d'1*1/8 % bar 185, beat 4; tick 35472
  bes1*3/32 % bar 185, beat 4.5; tick 35496
  s1*5/32
  g1*1/8 % bar 186, beat 1.5; tick 35544
  bes1*1/8 % bar 186, beat 2; tick 35568
  ees'1*3/32 % bar 186, beat 2.5; tick 35592
  s1*5/32
  g1*1/8 % bar 186, beat 3.5; tick 35640
  c'1*1/8 % bar 186, beat 4; tick 35664
  ees'1*3/32 % bar 186, beat 4.5; tick 35688
  s1*5/32
  f1*1/8 % bar 187, beat 1.5; tick 35736
  b1*1/8 % bar 187, beat 2; tick 35760
  d'1*1/8 % bar 187, beat 2.5; tick 35784
  s1*1/8
  f1*1/8 % bar 187, beat 3.5; tick 35832
  d'1*1/8 % bar 187, beat 4; tick 35856
  b1*3/32 % bar 187, beat 4.5; tick 35880
  s1*97/32
  a,1*7/32 % bar 191, beat 1; tick 36480
  s1*1/32
  d1*7/32 % bar 191, beat 2; tick 36528
  s1*1/32
  ges1*7/32 % bar 191, beat 3; tick 36576
  s1*1/32
  a1*7/32 % bar 191, beat 4; tick 36624
  s1*1/32
  g1*7/32 % bar 192, beat 1; tick 36672
  s1*1/32
  c'1*7/32 % bar 192, beat 2; tick 36720
  s1*1/32
  g1*7/32 % bar 192, beat 3; tick 36768
  s1*1/32
  ees1*7/32 % bar 192, beat 4; tick 36816
  s1*1/32
  g1*7/32 % bar 193, beat 1; tick 36864
  s1*1/32
  ees1*7/32 % bar 193, beat 2; tick 36912
  s1*1/32
  g1*7/32 % bar 193, beat 3; tick 36960
  s1*1/32
  c'1*7/32 % bar 193, beat 4; tick 37008
}

staffDvoiceB = \absolute {
  s1*585/4
  c'1*1/8 % bar 147, beat 2; tick 28080
  ees'1*1/8 % bar 147, beat 2.5; tick 28104
  s1*1/8
  g1*1/8 % bar 147, beat 3.5; tick 28152
  ees'1*1/8 % bar 147, beat 4; tick 28176
  c'1*3/32 % bar 147, beat 4.5; tick 28200
  s1*73/32
  c'1*1/8 % bar 150, beat 2; tick 28656
  s1*1/4
  g1*1/8 % bar 150, beat 3.5; tick 28728
  ees'1*1/8 % bar 150, beat 4; tick 28752
  c'1*3/32 % bar 150, beat 4.5; tick 28776
  s1*25/32
  c'1*1/8 % bar 151, beat 4; tick 28944
  s1*1/4
  f1*1/8 % bar 152, beat 1.5; tick 29016
  s1*1/1
  bes1*1/8 % bar 153, beat 2; tick 29232
  d'1*1/8 % bar 153, beat 2.5; tick 29256
  s1*1/8
  g1*1/8 % bar 153, beat 3.5; tick 29304
  d'1*1/8 % bar 153, beat 4; tick 29328
  bes1*3/32 % bar 153, beat 4.5; tick 29352
}

\score {
  <<
    \new StaffGroup \with { instrumentName = "Cantabile" } << \new Staff = "staff0_0" \with { midiInstrument = "acoustic grand" } << { \time 4/4 \key c \minor \staffAvoiceA } { \tempoMap } >> \new Staff = "staff0_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffAvoiceB } >>
    \new StaffGroup \with { instrumentName = "Inner voice" } << \new Staff = "staff1_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffBvoiceA } \new Staff = "staff1_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffBvoiceB } \new Staff = "staff1_2" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffBvoiceC } >>
    \new StaffGroup \with { instrumentName = "Bass" } << \new Staff = "staff2_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffCvoiceA } >>
    \new StaffGroup \with { instrumentName = "Filigree" } << \new Staff = "staff3_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffDvoiceA } \new Staff = "staff3_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \key c \minor \staffDvoiceB } >>
  >>
  \midi { \context { \Score midiChannelMapping = #'staff } }
}
