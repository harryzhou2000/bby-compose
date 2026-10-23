\version "2.26.0"

\language "nederlands"

% BBY A1 X1 hybrid v2: march, lyrical song and metal-inspired piano riffing.
% Editable pitch/rhythm/tempo authority; sidecar supplies touch and voice mapping.
% Five named parts are layers of one piano, not a band or extra performers.
% Melody hand: voiced chords and octave reinforcement; top line clearly projected.
% Later bass: dry gallops, open fifths and 3+3+2 accents; never blanket pedal.
% Third return (bar 145, formerly around 3:40): broader at 152 BPM.

% Note velocities and track gain curves live in the sibling performance JSON.

% Audio-oriented score; conventional two-staff fingering/engraving deferred.

\header {
  title = "BBY A1 X1"
  subtitle = "Marcia ibrida — chordal song and heavy piano riffs"
  composer = "Themes: Hiroshi Miyagawa / BBY A1 source arrangement"
  arranger = "BBY A1 X1 hybrid variation"
}

tempoMap = {
  \tempo 4 = 120
  s1*3/1
  \tempo 4 = 124
  s1*4/1
  \tempo 4 = 128
  s1*3/1
  \tempo 4 = 120
  s1*2/1
  \tempo 4 = 116
  s1*2/1
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 172
  s1*95/8
  \tempo 4 = 166
  s1*1/8
  \tempo 4 = 180
  s1*71/8
  \tempo 4 = 174
  s1*1/8
  \tempo 4 = 176
  s1*95/8
  \tempo 4 = 170
  s1*1/8
  \tempo 4 = 180
  s1*10/1
  \tempo 4 = 176
  s1*15/8
  \tempo 4 = 170
  s1*1/8
  \tempo 4 = 160
  s1*1/1
  \tempo 4 = 144
  s1*1/1
  \tempo 4 = 168
  s1*95/8
  \tempo 4 = 162
  s1*1/8
  \tempo 4 = 176
  s1*71/8
  \tempo 4 = 170
  s1*1/8
  \tempo 4 = 172
  s1*95/8
  \tempo 4 = 166
  s1*1/8
  \tempo 4 = 180
  s1*10/1
  \tempo 4 = 176
  s1*15/8
  \tempo 4 = 170
  s1*1/8
  \tempo 4 = 160
  s1*1/1
  \tempo 4 = 144
  s1*1/1
  \tempo 4 = 128
  s1*1/1
  \tempo 4 = 118
  s1*31/8
  \tempo 4 = 114
  s1*1/8
  \tempo 4 = 118
  s1*31/8
  \tempo 4 = 114
  s1*1/8
  \tempo 4 = 120
  s1*31/8
  \tempo 4 = 116
  s1*1/8
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 108
  s1*7/8
  \tempo 4 = 104
  s1*1/8
  \tempo 4 = 168
  s1*8/1
  \tempo 4 = 172
  s1*47/8
  \tempo 4 = 166
  s1*1/8
  \tempo 4 = 164
  s1*6/1
  \tempo 4 = 152
  s1*9/1
  \tempo 4 = 149
  s1*2/1
  \tempo 4 = 142
  s1*7/8
  \tempo 4 = 137
  s1*1/8
  \tempo 4 = 128
  s1*1/1
  \tempo 4 = 156
  s1*63/8
  \tempo 4 = 151
  s1*1/8
  \tempo 4 = 149
  s1*1/1
  \tempo 4 = 132
  s1*7/8
  \tempo 4 = 127
  s1*1/8
  \tempo 4 = 160
  s1*6/1
  \tempo 4 = 164
  s1*47/8
  \tempo 4 = 158
  s1*1/8
  \tempo 4 = 166
  s1*63/8
  \tempo 4 = 160
  s1*1/8
  \tempo 4 = 162
  s1*2/1
  \tempo 4 = 151
  s1*7/8
  \tempo 4 = 146
  s1*1/8
  \tempo 4 = 148
  s1*1/1
  \tempo 4 = 132
  s1*1/1
  \tempo 4 = 112
  s1*1/1
  \tempo 4 = 100
  s1*15/8
  \tempo 4 = 96
  s1*1/8
  \tempo 4 = 100
  s1*1/1
  \tempo 4 = 96
  s1*15/8
  \tempo 4 = 92
  s1*1/8
  \tempo 4 = 88
  s1*1/1
  \tempo 4 = 80
  s1*7/8
  \tempo 4 = 76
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
  % First call: chordal, clearly projected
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
  % March: firm bass, buoyant answers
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
  % Chorus: open, flowing above the pulse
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
  % First crest: selective octave weight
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
  % Second statement: tenor in bright octaves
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
  % Metal-inspired gallop: short chugs and open fifths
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
  % Chorus: widening colour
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
  % Second crest: 3+3+2 accents under chordal song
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
  % Scarlet Scarf: warm, singing inner harmony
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
  % The call returns: regain the tread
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
  % Third return: broad hybrid riff, 152 BPM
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
  % Upper melody: full chords, measured tread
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
  % Hand exchange: reinforced tenor and treble ostinato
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
  % Final statement: heavy riff with broad singing chords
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
  % Final crest: strongest pulse
  c'''1*1/4 % bar 188, beat 1; tick 35904
  c'''1*1/2 % bar 188, beat 2; tick 35952
  d'''1*1/4 % bar 188, beat 4; tick 36048
  c'''1*1/2 % bar 189, beat 1; tick 36096
  g''1*1/2 % bar 189, beat 3; tick 36192
  ees'''1*1/1 % bar 190, beat 1; tick 36288
  d'''1*1/1 % bar 191, beat 1; tick 36480
  c'''1*2/1 % bar 192, beat 1; tick 36672
  % Coda: receding warmth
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
  % Morendo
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
  s1*1/1
  g'1*3/8 % bar 2, beat 1; tick 192
  s1*5/8
  c''1*3/8 % bar 3, beat 1; tick 384
  s1*5/8
  g'1*3/8 % bar 4, beat 1; tick 576
  s1*5/8
  ees'1*3/8 % bar 5, beat 1; tick 768
  s1*1/8
  g'1*3/8 % bar 5, beat 3; tick 864
  s1*1/8
  c''1*3/8 % bar 6, beat 1; tick 960
  s1*5/8
  g'1*3/8 % bar 7, beat 1; tick 1152
  s1*1/8
  ees''1*3/8 % bar 7, beat 3; tick 1248
  s1*5/8
  c''1*3/8 % bar 8, beat 3; tick 1440
  s1*1/8
  c''1*3/8 % bar 9, beat 1; tick 1536
  s1*5/8
  ees''1*3/8 % bar 10, beat 1; tick 1728
  s1*5/8
  b'1*3/8 % bar 11, beat 1; tick 1920
  s1*5/8
  g'1*3/8 % bar 12, beat 1; tick 2112
  s1*5/8
  g'1*3/8 % bar 13, beat 1; tick 2304
  s1*5/8
  aes'1*3/8 % bar 14, beat 1; tick 2496
  s1*5/8
  b1*3/8 % bar 15, beat 1; tick 2688
  s1*5/8
  % First call: chordal, clearly projected
  <c' ees'>1*7/32 % bar 16, beat 1; tick 2880
  s1*1/32
  <c' ees'>1*7/32 % bar 16, beat 2; tick 2928
  s1*1/32
  <ees' g'>1*3/8 % bar 16, beat 3; tick 2976
  s1*3/8
  <ees' g'>1*7/32 % bar 17, beat 2; tick 3120
  s1*1/32
  <ees' g'>1*7/32 % bar 17, beat 3; tick 3168
  s1*1/32
  <ees' g'>1*7/32 % bar 17, beat 4; tick 3216
  s1*1/32
  <ees' g'>1*3/8 % bar 18, beat 1; tick 3264
  s1*5/8
  <c' ees'>1*7/32 % bar 19, beat 1; tick 3456
  s1*1/32
  <c' ees'>1*7/32 % bar 19, beat 2; tick 3504
  s1*1/32
  <ees' g'>1*3/8 % bar 19, beat 3; tick 3552
  s1*1/8
  <ees' g'>1*1/8 % bar 20, beat 1; tick 3648
  s1*1/8
  <g' bes'>1*7/32 % bar 20, beat 2; tick 3696
  s1*1/32
  <g' c''>1*7/32 % bar 20, beat 3; tick 3744
  s1*1/32
  <ees' g'>1*7/32 % bar 20, beat 4; tick 3792
  s1*1/32
  <c'' ees''>1*3/8 % bar 21, beat 1; tick 3840
  s1*5/8
  <c'' f''>1*7/32 % bar 22, beat 1; tick 4032
  s1*1/32
  <aes' c''>1*7/32 % bar 22, beat 2; tick 4080
  s1*1/32
  <aes' c''>1*3/8 % bar 22, beat 3; tick 4128
  s1*3/8
  <aes' c''>1*7/32 % bar 23, beat 2; tick 4272
  s1*1/32
  <aes' c''>1*7/32 % bar 23, beat 3; tick 4320
  s1*1/32
  <aes' c''>1*7/32 % bar 23, beat 4; tick 4368
  s1*1/32
  <bes' d''>1*3/8 % bar 24, beat 1; tick 4416
  s1*5/8
  <ges' a'>1*3/8 % bar 25, beat 1; tick 4608
  s1*5/8
  <d' f'>1*3/8 % bar 26, beat 1; tick 4800
  s1*5/8
  <ees' g'>1*3/8 % bar 27, beat 1; tick 4992
  s1*5/8
  % March: firm bass, buoyant answers
  <ees g>1*11/32 % bar 28, beat 1; tick 5184
  s1*5/32
  <ees g>1*7/32 % bar 28, beat 3; tick 5280
  s1*1/32
  <ees g>1*7/32 % bar 28, beat 4; tick 5328
  s1*1/32
  <ees g>1*7/32 % bar 29, beat 1; tick 5376
  s1*1/32
  <g c'>1*7/32 % bar 29, beat 2; tick 5424
  s1*1/32
  <c' ees'>1*3/8 % bar 29, beat 3; tick 5472
  s1*1/8
  <aes c'>1*11/32 % bar 30, beat 1; tick 5568
  s1*5/32
  <aes c'>1*7/32 % bar 30, beat 3; tick 5664
  s1*1/32
  <aes c'>1*7/32 % bar 30, beat 4; tick 5712
  s1*1/32
  <f bes>1*7/32 % bar 31, beat 1; tick 5760
  s1*1/32
  <f bes>1*7/32 % bar 31, beat 2; tick 5808
  s1*1/32
  <d f>1*3/8 % bar 31, beat 3; tick 5856
  s1*1/8
  <ees g>1*11/32 % bar 32, beat 1; tick 5952
  s1*5/32
  <ees g>1*7/32 % bar 32, beat 3; tick 6048
  s1*1/32
  <ees g>1*7/32 % bar 32, beat 4; tick 6096
  s1*1/32
  <ees g>1*7/32 % bar 33, beat 1; tick 6144
  s1*1/32
  <g c'>1*7/32 % bar 33, beat 2; tick 6192
  s1*1/32
  <c' ees'>1*3/8 % bar 33, beat 3; tick 6240
  s1*1/8
  <d' f'>1*7/32 % bar 34, beat 1; tick 6336
  s1*1/32
  <d' f'>1*3/8 % bar 34, beat 2; tick 6384
  s1*1/8
  <d' f'>1*7/32 % bar 34, beat 4; tick 6480
  s1*1/32
  <c' f'>1*3/8 % bar 35, beat 1; tick 6528
  s1*1/8
  <aes c'>1*7/32 % bar 35, beat 3; tick 6624
  s1*1/32
  <c' f'>1*7/32 % bar 35, beat 4; tick 6672
  s1*1/32
  <b d'>1*3/8 % bar 36, beat 1; tick 6720
  s1*5/8
  % Chorus: open, flowing above the pulse
  <c' ees'>1*3/8 % bar 37, beat 1; tick 6912
  s1*1/8
  <ees' g'>1*3/8 % bar 37, beat 3; tick 7008
  s1*3/8
  <ees' g'>1*7/32 % bar 38, beat 2; tick 7152
  s1*1/32
  <g' bes'>1*7/32 % bar 38, beat 3; tick 7200
  s1*1/32
  <ees' g'>1*7/32 % bar 38, beat 4; tick 7248
  s1*1/32
  <ees' g'>1*3/8 % bar 39, beat 1; tick 7296
  s1*1/8
  <ees' g'>1*1/8 % bar 39, beat 3; tick 7392
  s1*3/8
  <c' ees'>1*3/8 % bar 40, beat 1; tick 7488
  s1*1/8
  <ees' aes'>1*3/8 % bar 40, beat 3; tick 7584
  s1*3/8
  <aes' c''>1*7/32 % bar 41, beat 2; tick 7728
  s1*1/32
  <f' aes'>1*7/32 % bar 41, beat 3; tick 7776
  s1*1/32
  <d' f'>1*7/32 % bar 41, beat 4; tick 7824
  s1*1/32
  <ees' g'>1*3/8 % bar 42, beat 1; tick 7872
  s1*5/8
  <c' f'>1*7/32 % bar 43, beat 1; tick 8064
  s1*1/32
  <aes c'>1*7/32 % bar 43, beat 2; tick 8112
  s1*1/32
  <aes c'>1*3/8 % bar 43, beat 3; tick 8160
  s1*3/8
  <aes c'>1*7/32 % bar 44, beat 2; tick 8304
  s1*1/32
  <c' f'>1*7/32 % bar 44, beat 3; tick 8352
  s1*1/32
  <f' aes'>1*7/32 % bar 44, beat 4; tick 8400
  s1*1/32
  <c' ees'>1*3/8 % bar 45, beat 1; tick 8448
  s1*3/8
  <c' ees'>1*7/32 % bar 45, beat 4; tick 8592
  s1*1/32
  <aes d'>1*7/32 % bar 46, beat 1; tick 8640
  s1*1/32
  <aes d'>1*3/8 % bar 46, beat 2; tick 8688
  s1*1/8
  <aes d'>1*7/32 % bar 46, beat 4; tick 8784
  s1*1/32
  <aes c'>1*3/8 % bar 47, beat 1; tick 8832
  s1*1/8
  <c' f'>1*7/32 % bar 47, beat 3; tick 8928
  s1*1/32
  <f' aes'>1*7/32 % bar 47, beat 4; tick 8976
  s1*1/32
  <g' b'>1*3/8 % bar 48, beat 1; tick 9024
  s1*5/8
  % First crest: selective octave weight
  <c' ees' g'>1*3/8 % bar 49, beat 1; tick 9216
  s1*1/8
  <c' ees' g'>1*7/32 % bar 49, beat 3; tick 9312
  s1*1/32
  <ees' g'>1*7/32 % bar 49, beat 4; tick 9360
  s1*1/32
  <c' ees' g'>1*7/32 % bar 50, beat 1; tick 9408
  s1*1/32
  <g' c''>1*7/32 % bar 50, beat 2; tick 9456
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 50, beat 3; tick 9504
  s1*1/8
  <f' aes' c''>1*11/32 % bar 51, beat 1; tick 9600
  s1*5/32
  <f' aes' c''>1*7/32 % bar 51, beat 3; tick 9696
  s1*1/32
  <aes' c''>1*7/32 % bar 51, beat 4; tick 9744
  s1*1/32
  <d' f' bes'>1*7/32 % bar 52, beat 1; tick 9792
  s1*1/32
  <f' bes'>1*7/32 % bar 52, beat 2; tick 9840
  s1*1/32
  <bes d' f'>1*3/8 % bar 52, beat 3; tick 9888
  s1*1/8
  <c' ees' g'>1*3/8 % bar 53, beat 1; tick 9984
  s1*1/8
  <ees' g' bes'>1*3/8 % bar 53, beat 3; tick 10080
  s1*1/8
  <d' f' bes'>1*3/8 % bar 54, beat 1; tick 10176
  s1*3/8
  <d' f'>1*7/32 % bar 54, beat 4; tick 10320
  s1*1/32
  <ees' g' bes'>1*3/8 % bar 55, beat 1; tick 10368
  s1*1/8
  <aes' c'' ees''>1*3/8 % bar 55, beat 3; tick 10464
  s1*1/8
  <g' b' d''>1*3/8 % bar 56, beat 1; tick 10560
  s1*5/8
  <c'' ees'' g''>1*7/32 % bar 57, beat 1; tick 10752
  s1*1/32
  <ees'' g''>1*3/8 % bar 57, beat 2; tick 10800
  s1*1/8
  <ees'' g''>1*7/32 % bar 57, beat 4; tick 10896
  s1*1/32
  <c'' ees'' g''>1*3/8 % bar 58, beat 1; tick 10944
  s1*1/8
  <g' c'' ees''>1*3/8 % bar 58, beat 3; tick 11040
  s1*1/8
  <ees'' aes'' c'''>1*3/8 % bar 59, beat 1; tick 11136
  s1*5/8
  <d'' ges'' a''>1*3/8 % bar 60, beat 1; tick 11328
  s1*5/8
  <ees'' g''>1*3/8 % bar 61, beat 1; tick 11520
  s1*13/8
  % Second statement: tenor in bright octaves
  <ees' g'>1*7/32 % bar 63, beat 1; tick 11904
  s1*1/32
  g'1*7/32 % bar 63, beat 2; tick 11952
  s1*1/32
  <g' c''>1*3/8 % bar 63, beat 3; tick 12000
  s1*3/8
  c''1*7/32 % bar 64, beat 2; tick 12144
  s1*1/32
  <g' d''>1*7/32 % bar 64, beat 3; tick 12192
  s1*1/32
  bes'1*7/32 % bar 64, beat 4; tick 12240
  s1*1/32
  <g' c''>1*3/8 % bar 65, beat 1; tick 12288
  s1*1/8
  <ees' g'>1*1/8 % bar 65, beat 3; tick 12384
  s1*3/8
  <ees' g'>1*7/32 % bar 66, beat 1; tick 12480
  s1*1/32
  g'1*7/32 % bar 66, beat 2; tick 12528
  s1*1/32
  <g' c''>1*3/8 % bar 66, beat 3; tick 12576
  s1*3/8
  d''1*7/32 % bar 67, beat 2; tick 12720
  s1*1/32
  <bes' ees''>1*7/32 % bar 67, beat 3; tick 12768
  s1*1/32
  c''1*7/32 % bar 67, beat 4; tick 12816
  s1*1/32
  <ees'' g''>1*3/8 % bar 68, beat 1; tick 12864
  s1*5/8
  <c' f'>1*7/32 % bar 69, beat 1; tick 13056
  s1*1/32
  g''1*7/32 % bar 69, beat 2; tick 13104
  s1*1/32
  <c'' f''>1*3/8 % bar 69, beat 3; tick 13152
  s1*3/8
  f''1*7/32 % bar 70, beat 2; tick 13296
  s1*1/32
  <c'' ees''>1*7/32 % bar 70, beat 3; tick 13344
  s1*1/32
  f''1*7/32 % bar 70, beat 4; tick 13392
  s1*1/32
  <d'' g''>1*3/8 % bar 71, beat 1; tick 13440
  s1*5/8
  <a' d''>1*3/8 % bar 72, beat 1; tick 13632
  s1*5/8
  <f' bes'>1*3/8 % bar 73, beat 1; tick 13824
  s1*5/8
  <g' c''>1*3/8 % bar 74, beat 1; tick 14016
  s1*5/8
  % Metal-inspired gallop: short chugs and open fifths
  <g' c''>1*11/32 % bar 75, beat 1; tick 14208
  s1*5/32
  <g' c''>1*7/32 % bar 75, beat 3; tick 14304
  s1*1/32
  c''1*7/32 % bar 75, beat 4; tick 14352
  s1*1/32
  <g' c''>1*7/32 % bar 76, beat 1; tick 14400
  s1*1/32
  ees''1*7/32 % bar 76, beat 2; tick 14448
  s1*1/32
  <ees'' g''>1*3/8 % bar 76, beat 3; tick 14496
  s1*1/8
  <c'' f''>1*11/32 % bar 77, beat 1; tick 14592
  s1*5/32
  <c'' f''>1*7/32 % bar 77, beat 3; tick 14688
  s1*1/32
  ees''1*7/32 % bar 77, beat 4; tick 14736
  s1*1/32
  <bes' d''>1*7/32 % bar 78, beat 1; tick 14784
  s1*1/32
  d''1*7/32 % bar 78, beat 2; tick 14832
  s1*1/32
  <f' bes'>1*3/8 % bar 78, beat 3; tick 14880
  s1*1/8
  <g' c''>1*11/32 % bar 79, beat 1; tick 14976
  s1*5/32
  <g' c''>1*7/32 % bar 79, beat 3; tick 15072
  s1*1/32
  c''1*7/32 % bar 79, beat 4; tick 15120
  s1*1/32
  <g' c''>1*7/32 % bar 80, beat 1; tick 15168
  s1*1/32
  ees''1*7/32 % bar 80, beat 2; tick 15216
  s1*1/32
  <ees'' g''>1*3/8 % bar 80, beat 3; tick 15264
  s1*1/8
  <d' f'>1*7/32 % bar 81, beat 1; tick 15360
  s1*1/32
  <d' f'>1*3/8 % bar 81, beat 2; tick 15408
  s1*1/8
  <d' f'>1*7/32 % bar 81, beat 4; tick 15504
  s1*1/32
  <c' f'>1*3/8 % bar 82, beat 1; tick 15552
  s1*1/8
  <c'' f''>1*7/32 % bar 82, beat 3; tick 15648
  s1*1/32
  <c' f'>1*7/32 % bar 82, beat 4; tick 15696
  s1*1/32
  <d'' g''>1*3/8 % bar 83, beat 1; tick 15744
  s1*5/8
  % Chorus: widening colour
  <ees'' g''>1*3/8 % bar 84, beat 1; tick 15936
  s1*1/8
  <ees' g'>1*3/8 % bar 84, beat 3; tick 16032
  s1*3/8
  <ees' g'>1*7/32 % bar 85, beat 2; tick 16176
  s1*1/32
  <g' bes'>1*7/32 % bar 85, beat 3; tick 16224
  s1*1/32
  <ees' g'>1*7/32 % bar 85, beat 4; tick 16272
  s1*1/32
  <ees' g'>1*3/8 % bar 86, beat 1; tick 16320
  s1*1/8
  <ees' g'>1*1/8 % bar 86, beat 3; tick 16416
  s1*3/8
  <ees'' g''>1*3/8 % bar 87, beat 1; tick 16512
  s1*1/8
  <ees' aes'>1*3/8 % bar 87, beat 3; tick 16608
  s1*3/8
  <aes' c''>1*7/32 % bar 88, beat 2; tick 16752
  s1*1/32
  <f' aes'>1*7/32 % bar 88, beat 3; tick 16800
  s1*1/32
  <d' f'>1*7/32 % bar 88, beat 4; tick 16848
  s1*1/32
  <ees' g'>1*3/8 % bar 89, beat 1; tick 16896
  s1*5/8
  <c' f'>1*7/32 % bar 90, beat 1; tick 17088
  s1*1/32
  g''1*7/32 % bar 90, beat 2; tick 17136
  s1*1/32
  <c'' f''>1*3/8 % bar 90, beat 3; tick 17184
  s1*3/8
  f''1*7/32 % bar 91, beat 2; tick 17328
  s1*1/32
  <c' f'>1*7/32 % bar 91, beat 3; tick 17376
  s1*1/32
  <f' aes'>1*7/32 % bar 91, beat 4; tick 17424
  s1*1/32
  <ees'' g''>1*3/8 % bar 92, beat 1; tick 17472
  s1*3/8
  <c' ees'>1*7/32 % bar 92, beat 4; tick 17616
  s1*1/32
  <d'' g''>1*7/32 % bar 93, beat 1; tick 17664
  s1*1/32
  f''1*3/8 % bar 93, beat 2; tick 17712
  s1*1/8
  f''1*7/32 % bar 93, beat 4; tick 17808
  s1*1/32
  <c'' f''>1*3/8 % bar 94, beat 1; tick 17856
  s1*1/8
  <c' f'>1*7/32 % bar 94, beat 3; tick 17952
  s1*1/32
  <f' aes'>1*7/32 % bar 94, beat 4; tick 18000
  s1*1/32
  <g' b'>1*3/8 % bar 95, beat 1; tick 18048
  s1*5/8
  % Second crest: 3+3+2 accents under chordal song
  <c' ees' g'>1*3/8 % bar 96, beat 1; tick 18240
  s1*1/8
  <c' ees' g'>1*7/32 % bar 96, beat 3; tick 18336
  s1*1/32
  <ees' g'>1*7/32 % bar 96, beat 4; tick 18384
  s1*1/32
  <c' ees' g'>1*7/32 % bar 97, beat 1; tick 18432
  s1*1/32
  <g' c''>1*7/32 % bar 97, beat 2; tick 18480
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 97, beat 3; tick 18528
  s1*1/8
  <f' aes' c''>1*11/32 % bar 98, beat 1; tick 18624
  s1*5/32
  <f' aes' c''>1*7/32 % bar 98, beat 3; tick 18720
  s1*1/32
  <aes' c''>1*7/32 % bar 98, beat 4; tick 18768
  s1*1/32
  <d' f' bes'>1*7/32 % bar 99, beat 1; tick 18816
  s1*1/32
  <f' bes'>1*7/32 % bar 99, beat 2; tick 18864
  s1*1/32
  <bes d' f'>1*3/8 % bar 99, beat 3; tick 18912
  s1*1/8
  <c' ees' g'>1*3/8 % bar 100, beat 1; tick 19008
  s1*1/8
  <ees' g' bes'>1*3/8 % bar 100, beat 3; tick 19104
  s1*1/8
  <d' f' bes'>1*3/8 % bar 101, beat 1; tick 19200
  s1*3/8
  <d' f'>1*7/32 % bar 101, beat 4; tick 19344
  s1*1/32
  <ees' g' bes'>1*3/8 % bar 102, beat 1; tick 19392
  s1*1/8
  <aes' c'' ees''>1*3/8 % bar 102, beat 3; tick 19488
  s1*1/8
  <g' b' d''>1*3/8 % bar 103, beat 1; tick 19584
  s1*5/8
  <c'' ees'' g''>1*7/32 % bar 104, beat 1; tick 19776
  s1*1/32
  <ees'' g''>1*3/8 % bar 104, beat 2; tick 19824
  s1*1/8
  <ees'' g''>1*7/32 % bar 104, beat 4; tick 19920
  s1*1/32
  <c'' ees'' g''>1*3/8 % bar 105, beat 1; tick 19968
  s1*1/8
  <g' c'' ees''>1*3/8 % bar 105, beat 3; tick 20064
  s1*1/8
  <ees'' aes'' c'''>1*3/8 % bar 106, beat 1; tick 20160
  s1*5/8
  <d'' ges'' a''>1*3/8 % bar 107, beat 1; tick 20352
  s1*5/8
  <ees'' g''>1*3/8 % bar 108, beat 1; tick 20544
  s1*5/8
  <ees' g'>1*3/8 % bar 109, beat 1; tick 20736
  s1*1/8
  <c' ees'>1*3/8 % bar 109, beat 3; tick 20832
  s1*1/8
  <g c'>1*3/8 % bar 110, beat 1; tick 20928
  s1*1/8
  <ees g>1*7/32 % bar 110, beat 3; tick 21024
  s1*1/32
  <ees g>1*7/32 % bar 110, beat 4; tick 21072
  s1*1/32
  % Scarlet Scarf: warm, singing inner harmony
  g1*7/32 % bar 111, beat 1; tick 21120
  s1*1/32
  c'1*7/32 % bar 111, beat 2; tick 21168
  s1*1/32
  c''1*5/16 % bar 111, beat 3; tick 21216
  s1*7/16
  ees'1*7/32 % bar 112, beat 2; tick 21360
  s1*1/32
  c''1*5/16 % bar 112, beat 3; tick 21408
  s1*3/16
  c'1*7/32 % bar 113, beat 1; tick 21504
  s1*1/32
  c'1*7/32 % bar 113, beat 2; tick 21552
  s1*1/32
  aes'1*5/16 % bar 113, beat 3; tick 21600
  s1*11/16
  g1*5/16 % bar 114, beat 3; tick 21792
  s1*3/16
  aes'1*5/16 % bar 115, beat 1; tick 21888
  s1*7/16
  g'1*7/32 % bar 115, beat 4; tick 22032
  s1*1/32
  aes'1*7/32 % bar 116, beat 1; tick 22080
  s1*1/32
  f'1*7/32 % bar 116, beat 2; tick 22128
  s1*1/32
  d'1*5/16 % bar 116, beat 3; tick 22176
  s1*11/16
  ees'1*7/32 % bar 117, beat 3; tick 22368
  s1*1/32
  ees'1*7/32 % bar 117, beat 4; tick 22416
  s1*1/32
  c'1*5/16 % bar 118, beat 1; tick 22464
  s1*7/16
  aes1*7/32 % bar 118, beat 4; tick 22608
  s1*1/32
  c'1*7/32 % bar 119, beat 1; tick 22656
  s1*1/32
  ees'1*7/32 % bar 119, beat 2; tick 22704
  s1*1/32
  ees'1*5/16 % bar 119, beat 3; tick 22752
  s1*11/16
  c'1*7/32 % bar 120, beat 3; tick 22944
  s1*1/32
  c'1*7/32 % bar 120, beat 4; tick 22992
  s1*1/32
  b1*5/16 % bar 121, beat 1; tick 23040
  s1*7/16
  b1*7/32 % bar 121, beat 4; tick 23184
  s1*1/32
  ees'1*5/16 % bar 122, beat 1; tick 23232
  s1*3/16
  g1*7/32 % bar 122, beat 3; tick 23328
  s1*1/32
  c'1*7/32 % bar 122, beat 4; tick 23376
  s1*1/32
  g1*5/16 % bar 123, beat 1; tick 23424
  s1*11/16
  b1*7/32 % bar 124, beat 1; tick 23616
  s1*1/32
  b1*7/32 % bar 124, beat 2; tick 23664
  s1*1/32
  g1*5/16 % bar 124, beat 3; tick 23712
  s1*3/16
  % The call returns: regain the tread
  <ees' g'>1*3/8 % bar 125, beat 1; tick 23808
  s1*1/8
  <g' c''>1*3/8 % bar 125, beat 3; tick 23904
  s1*3/8
  c''1*7/32 % bar 126, beat 2; tick 24048
  s1*1/32
  <bes' d''>1*7/32 % bar 126, beat 3; tick 24096
  s1*1/32
  bes'1*7/32 % bar 126, beat 4; tick 24144
  s1*1/32
  <g' c''>1*3/8 % bar 127, beat 1; tick 24192
  s1*1/8
  <ees' g'>1*1/8 % bar 127, beat 3; tick 24288
  s1*1/8
  <ees' g'>1*7/32 % bar 127, beat 4; tick 24336
  s1*1/32
  <ees' g'>1*11/32 % bar 128, beat 1; tick 24384
  s1*5/32
  <ees' g'>1*3/8 % bar 128, beat 3; tick 24480
  s1*1/8
  <ees' g'>1*3/8 % bar 129, beat 1; tick 24576
  s1*1/8
  <g' c''>1*3/8 % bar 129, beat 3; tick 24672
  s1*3/8
  ees''1*7/32 % bar 130, beat 2; tick 24816
  s1*1/32
  <aes' d''>1*7/32 % bar 130, beat 3; tick 24864
  s1*1/32
  bes'1*7/32 % bar 130, beat 4; tick 24912
  s1*1/32
  <g' c''>1*3/8 % bar 131, beat 1; tick 24960
  s1*3/8
  <g' c''>1*7/32 % bar 131, beat 4; tick 25104
  s1*1/32
  <ees' g'>1*11/32 % bar 132, beat 1; tick 25152
  s1*5/32
  <ees' g'>1*3/8 % bar 132, beat 3; tick 25248
  s1*1/8
  <c' f'>1*7/32 % bar 133, beat 1; tick 25344
  s1*1/32
  <aes c'>1*7/32 % bar 133, beat 2; tick 25392
  s1*1/32
  <aes c'>1*3/8 % bar 133, beat 3; tick 25440
  s1*3/8
  <aes c'>1*7/32 % bar 134, beat 2; tick 25584
  s1*1/32
  <c' f'>1*7/32 % bar 134, beat 3; tick 25632
  s1*1/32
  <f' aes'>1*7/32 % bar 134, beat 4; tick 25680
  s1*1/32
  <c' ees'>1*3/8 % bar 135, beat 1; tick 25728
  s1*3/8
  <c' ees'>1*7/32 % bar 135, beat 4; tick 25872
  s1*1/32
  <aes d'>1*7/32 % bar 136, beat 1; tick 25920
  s1*1/32
  <aes d'>1*3/8 % bar 136, beat 2; tick 25968
  s1*1/8
  <aes d'>1*7/32 % bar 136, beat 4; tick 26064
  s1*1/32
  <aes c'>1*3/8 % bar 137, beat 1; tick 26112
  s1*1/8
  <c' f'>1*7/32 % bar 137, beat 3; tick 26208
  s1*1/32
  <f' aes'>1*7/32 % bar 137, beat 4; tick 26256
  s1*1/32
  <g' b'>1*3/8 % bar 138, beat 1; tick 26304
  s1*53/8
  % Third return: broad hybrid riff, 152 BPM
  <g c' ees'>1*7/32 % bar 145, beat 1; tick 27648
  s1*1/32
  <c' ees'>1*7/32 % bar 145, beat 2; tick 27696
  s1*1/32
  <c' ees' g'>1*3/8 % bar 145, beat 3; tick 27744
  s1*3/8
  <ees' g'>1*7/32 % bar 146, beat 2; tick 27888
  s1*1/32
  <d' ees' g'>1*7/32 % bar 146, beat 3; tick 27936
  s1*1/32
  <ees' g'>1*7/32 % bar 146, beat 4; tick 27984
  s1*1/32
  <c' ees' g'>1*3/8 % bar 147, beat 1; tick 28032
  s1*5/8
  <g c' ees'>1*7/32 % bar 148, beat 1; tick 28224
  s1*1/32
  <c' ees'>1*7/32 % bar 148, beat 2; tick 28272
  s1*1/32
  <c' ees' g'>1*3/8 % bar 148, beat 3; tick 28320
  s1*3/8
  <g' bes'>1*7/32 % bar 149, beat 2; tick 28464
  s1*1/32
  <ees' g' c''>1*7/32 % bar 149, beat 3; tick 28512
  s1*1/32
  <ees' g'>1*7/32 % bar 149, beat 4; tick 28560
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 150, beat 1; tick 28608
  s1*1/8
  ees''1*1/8 % bar 150, beat 3; tick 28704
  s1*3/8
  <aes' c'' f''>1*7/32 % bar 151, beat 1; tick 28800
  s1*1/32
  <aes' c''>1*7/32 % bar 151, beat 2; tick 28848
  s1*1/32
  <f' aes' c''>1*3/8 % bar 151, beat 3; tick 28896
  s1*3/8
  <aes' c''>1*7/32 % bar 152, beat 2; tick 29040
  s1*1/32
  <ees' aes' c''>1*7/32 % bar 152, beat 3; tick 29088
  s1*1/32
  <aes' c''>1*7/32 % bar 152, beat 4; tick 29136
  s1*1/32
  <g' bes' d''>1*3/8 % bar 153, beat 1; tick 29184
  s1*5/8
  <d' ges' a'>1*3/8 % bar 154, beat 1; tick 29376
  s1*5/8
  <bes d' f'>1*3/8 % bar 155, beat 1; tick 29568
  s1*5/8
  <c' ees' g'>1*3/8 % bar 156, beat 1; tick 29760
  s1*13/8
  % Upper melody: full chords, measured tread
  <c' ees' g'>1*11/32 % bar 158, beat 1; tick 30144
  s1*5/32
  <c' ees' g'>1*7/32 % bar 158, beat 3; tick 30240
  s1*1/32
  <ees' g'>1*7/32 % bar 158, beat 4; tick 30288
  s1*1/32
  <c' ees' g'>1*7/32 % bar 159, beat 1; tick 30336
  s1*1/32
  <g' c''>1*7/32 % bar 159, beat 2; tick 30384
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 159, beat 3; tick 30432
  s1*1/8
  <f' aes' c''>1*11/32 % bar 160, beat 1; tick 30528
  s1*5/32
  <f' aes' c''>1*7/32 % bar 160, beat 3; tick 30624
  s1*1/32
  <aes' c''>1*7/32 % bar 160, beat 4; tick 30672
  s1*1/32
  <d' f' bes'>1*7/32 % bar 161, beat 1; tick 30720
  s1*1/32
  <f' bes'>1*7/32 % bar 161, beat 2; tick 30768
  s1*1/32
  <bes d' f'>1*3/8 % bar 161, beat 3; tick 30816
  s1*1/8
  <c' ees' g'>1*11/32 % bar 162, beat 1; tick 30912
  s1*5/32
  <c' ees' g'>1*7/32 % bar 162, beat 3; tick 31008
  s1*1/32
  <ees' g'>1*7/32 % bar 162, beat 4; tick 31056
  s1*1/32
  <c' ees' g'>1*7/32 % bar 163, beat 1; tick 31104
  s1*1/32
  <g' c''>1*7/32 % bar 163, beat 2; tick 31152
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 163, beat 3; tick 31200
  s1*1/8
  <bes' d'' f''>1*7/32 % bar 164, beat 1; tick 31296
  s1*1/32
  <d'' f''>1*3/8 % bar 164, beat 2; tick 31344
  s1*1/8
  <d'' f''>1*7/32 % bar 164, beat 4; tick 31440
  s1*1/32
  <bes' c'' f''>1*3/8 % bar 165, beat 1; tick 31488
  s1*1/8
  <f' aes' c''>1*7/32 % bar 165, beat 3; tick 31584
  s1*1/32
  <c'' f''>1*7/32 % bar 165, beat 4; tick 31632
  s1*1/32
  <b' d''>1*3/8 % bar 166, beat 1; tick 31680
  s1*13/8
  % Hand exchange: reinforced tenor and treble ostinato
  <ees' g'>1*3/8 % bar 168, beat 1; tick 32064
  s1*1/8
  <g' c''>1*3/8 % bar 168, beat 3; tick 32160
  s1*3/8
  c''1*7/32 % bar 169, beat 2; tick 32304
  s1*1/32
  <bes' d''>1*7/32 % bar 169, beat 3; tick 32352
  s1*1/32
  bes'1*7/32 % bar 169, beat 4; tick 32400
  s1*1/32
  <g' c''>1*3/8 % bar 170, beat 1; tick 32448
  s1*5/8
  <ees' g'>1*3/8 % bar 171, beat 1; tick 32640
  s1*1/8
  <g' c''>1*3/8 % bar 171, beat 3; tick 32736
  s1*3/8
  ees''1*7/32 % bar 172, beat 2; tick 32880
  s1*1/32
  <aes' d''>1*7/32 % bar 172, beat 3; tick 32928
  s1*1/32
  bes'1*7/32 % bar 172, beat 4; tick 32976
  s1*1/32
  <g' c''>1*3/8 % bar 173, beat 1; tick 33024
  s1*5/8
  <c' f'>1*7/32 % bar 174, beat 1; tick 33216
  s1*1/32
  g''1*7/32 % bar 174, beat 2; tick 33264
  s1*1/32
  <c'' f''>1*3/8 % bar 174, beat 3; tick 33312
  s1*3/8
  f''1*7/32 % bar 175, beat 2; tick 33456
  s1*1/32
  <c' f'>1*7/32 % bar 175, beat 3; tick 33504
  s1*1/32
  <f' aes'>1*7/32 % bar 175, beat 4; tick 33552
  s1*1/32
  <ees'' g''>1*3/8 % bar 176, beat 1; tick 33600
  s1*3/8
  <c' ees'>1*7/32 % bar 176, beat 4; tick 33744
  s1*1/32
  <d'' g''>1*7/32 % bar 177, beat 1; tick 33792
  s1*1/32
  f''1*3/8 % bar 177, beat 2; tick 33840
  s1*1/8
  f''1*7/32 % bar 177, beat 4; tick 33936
  s1*1/32
  <c'' f''>1*3/8 % bar 178, beat 1; tick 33984
  s1*1/8
  <c' f'>1*7/32 % bar 178, beat 3; tick 34080
  s1*1/32
  f'1*7/32 % bar 178, beat 4; tick 34128
  s1*1/32
  <g' b'>1*3/8 % bar 179, beat 1; tick 34176
  s1*5/8
  % Final statement: heavy riff with broad singing chords
  <c' ees' g'>1*3/8 % bar 180, beat 1; tick 34368
  s1*1/8
  <c' ees' g'>1*7/32 % bar 180, beat 3; tick 34464
  s1*1/32
  <ees' g'>1*7/32 % bar 180, beat 4; tick 34512
  s1*1/32
  <c' ees' g'>1*7/32 % bar 181, beat 1; tick 34560
  s1*1/32
  <g' c''>1*7/32 % bar 181, beat 2; tick 34608
  s1*1/32
  <g' c'' ees''>1*3/8 % bar 181, beat 3; tick 34656
  s1*1/8
  <f' aes' c''>1*11/32 % bar 182, beat 1; tick 34752
  s1*5/32
  <f' aes' c''>1*7/32 % bar 182, beat 3; tick 34848
  s1*1/32
  <aes' c''>1*7/32 % bar 182, beat 4; tick 34896
  s1*1/32
  <d' f' bes'>1*7/32 % bar 183, beat 1; tick 34944
  s1*1/32
  <f' bes'>1*7/32 % bar 183, beat 2; tick 34992
  s1*1/32
  <bes d' f'>1*3/8 % bar 183, beat 3; tick 35040
  s1*1/8
  <c' ees' g'>1*3/8 % bar 184, beat 1; tick 35136
  s1*1/8
  <ees' g' bes'>1*3/8 % bar 184, beat 3; tick 35232
  s1*1/8
  <d' f' bes'>1*3/8 % bar 185, beat 1; tick 35328
  s1*3/8
  <d' f'>1*7/32 % bar 185, beat 4; tick 35472
  s1*1/32
  <ees' g' bes'>1*3/8 % bar 186, beat 1; tick 35520
  s1*1/8
  <aes' c'' ees''>1*3/8 % bar 186, beat 3; tick 35616
  s1*1/8
  <g' b' d''>1*3/8 % bar 187, beat 1; tick 35712
  s1*1/8
  <b' d''>1*1/8 % bar 187, beat 3; tick 35808
  s1*3/8
  % Final crest: strongest pulse
  <c'' ees'' g''>1*7/32 % bar 188, beat 1; tick 35904
  s1*1/32
  <ees'' g''>1*3/8 % bar 188, beat 2; tick 35952
  s1*1/8
  <ees'' g''>1*7/32 % bar 188, beat 4; tick 36048
  s1*1/32
  <c'' ees'' g''>1*3/8 % bar 189, beat 1; tick 36096
  s1*1/8
  <g' c'' ees''>1*3/8 % bar 189, beat 3; tick 36192
  s1*1/8
  <ees'' aes'' c'''>1*3/8 % bar 190, beat 1; tick 36288
  s1*5/8
  <ges'' a''>1*3/8 % bar 191, beat 1; tick 36480
  s1*5/8
  <ees'' g''>1*3/8 % bar 192, beat 1; tick 36672
}

staffCvoiceA = \absolute {
  s1*63/4
  c'1*1/8 % bar 16, beat 4; tick 3024
  s1*3/8
  c'1*1/8 % bar 17, beat 2; tick 3120
  s1*3/8
  c'1*1/8 % bar 17, beat 4; tick 3216
  s1*3/8
  c'1*1/8 % bar 18, beat 2; tick 3312
  s1*3/8
  <c' ees'>1*1/8 % bar 18, beat 4; tick 3408
  s1*7/8
  c'1*1/8 % bar 19, beat 4; tick 3600
  s1*3/8
  ees'1*1/8 % bar 20, beat 2; tick 3696
  s1*3/8
  c'1*1/8 % bar 20, beat 4; tick 3792
  s1*3/8
  <c' ees'>1*1/8 % bar 21, beat 2; tick 3888
  s1*3/8
  <c' ees'>1*1/8 % bar 21, beat 4; tick 3984
  s1*3/8
  <aes c'>1*1/8 % bar 22, beat 2; tick 4080
  s1*3/8
  <aes c'>1*1/8 % bar 22, beat 4; tick 4176
  s1*3/8
  <aes c'>1*1/8 % bar 23, beat 2; tick 4272
  s1*3/8
  <aes c'>1*1/8 % bar 23, beat 4; tick 4368
  s1*3/8
  <bes d'>1*1/8 % bar 24, beat 2; tick 4464
  s1*3/8
  <bes d'>1*1/8 % bar 24, beat 4; tick 4560
  s1*3/8
  <a d'>1*1/8 % bar 25, beat 2; tick 4656
  s1*3/8
  <a d'>1*1/8 % bar 25, beat 4; tick 4752
  s1*3/8
  bes1*1/8 % bar 26, beat 2; tick 4848
  s1*3/8
  <bes d'>1*1/8 % bar 26, beat 4; tick 4944
  s1*3/8
  c'1*1/8 % bar 27, beat 2; tick 5040
  s1*3/8
  <c' ees'>1*1/8 % bar 27, beat 4; tick 5136
  s1*3/8
  c1*1/8 % bar 28, beat 2; tick 5232
  s1*3/8
  c1*1/8 % bar 28, beat 4; tick 5328
  s1*3/8
  <c ees>1*1/8 % bar 29, beat 2; tick 5424
  s1*3/8
  <c ees>1*1/8 % bar 29, beat 4; tick 5520
  s1*3/8
  <aes, c>1*1/8 % bar 30, beat 2; tick 5616
  s1*3/8
  <aes, c>1*1/8 % bar 30, beat 4; tick 5712
  s1*3/8
  <bes, d>1*1/8 % bar 31, beat 2; tick 5808
  s1*3/8
  bes,1*1/8 % bar 31, beat 4; tick 5904
  s1*3/8
  c1*1/8 % bar 32, beat 2; tick 6000
  s1*3/8
  c1*1/8 % bar 32, beat 4; tick 6096
  s1*3/8
  <c ees>1*1/8 % bar 33, beat 2; tick 6192
  s1*3/8
  <c ees>1*1/8 % bar 33, beat 4; tick 6288
  s1*3/8
  <bes, d>1*1/8 % bar 34, beat 2; tick 6384
  s1*3/8
  <bes, d>1*1/8 % bar 34, beat 4; tick 6480
  s1*3/8
  <c ees>1*1/8 % bar 35, beat 2; tick 6576
  s1*3/8
  c1*1/8 % bar 35, beat 4; tick 6672
  s1*3/8
  <b, d>1*1/8 % bar 36, beat 2; tick 6768
  s1*3/8
  <b, d>1*1/8 % bar 36, beat 4; tick 6864
  s1*7/8
  c'1*1/8 % bar 37, beat 4; tick 7056
  s1*3/8
  c'1*1/8 % bar 38, beat 2; tick 7152
  s1*3/8
  c'1*1/8 % bar 38, beat 4; tick 7248
  s1*3/8
  c'1*1/8 % bar 39, beat 2; tick 7344
  s1*3/8
  <c' ees'>1*1/8 % bar 39, beat 4; tick 7440
  s1*7/8
  c'1*1/8 % bar 40, beat 4; tick 7632
  s1*3/8
  c'1*1/8 % bar 41, beat 2; tick 7728
  s1*3/8
  c'1*1/8 % bar 41, beat 4; tick 7824
  s1*3/8
  c'1*1/8 % bar 42, beat 2; tick 7920
  s1*3/8
  <c' ees'>1*1/8 % bar 42, beat 4; tick 8016
  s1*11/8
  ees'1*1/8 % bar 44, beat 2; tick 8304
  s1*3/8
  <c' ees'>1*1/8 % bar 44, beat 4; tick 8400
  s1*11/8
  c'1*1/8 % bar 46, beat 2; tick 8688
  s1*3/8
  c'1*1/8 % bar 46, beat 4; tick 8784
  s1*7/8
  <aes c'>1*1/8 % bar 47, beat 4; tick 8976
  s1*3/8
  <b d'>1*1/8 % bar 48, beat 2; tick 9072
  s1*3/8
  <b d'>1*1/8 % bar 48, beat 4; tick 9168
  s1*7/8
  c'1*1/8 % bar 49, beat 4; tick 9360
  s1*3/8
  <c' ees'>1*1/8 % bar 50, beat 2; tick 9456
  s1*3/8
  <c' ees'>1*1/8 % bar 50, beat 4; tick 9552
  s1*3/8
  <f aes c'>1*1/8 % bar 51, beat 2; tick 9648
  s1*3/8
  <f aes c'>1*1/8 % bar 51, beat 4; tick 9744
  s1*3/8
  <bes d'>1*1/8 % bar 52, beat 2; tick 9840
  s1*1/2
  <bes d'>1*1/16 % bar 52, beat 4.5; tick 9960
  s1*13/16
  <g bes>1*1/8 % bar 53, beat 4; tick 10128
  s1*3/8
  <f bes>1*1/8 % bar 54, beat 2; tick 10224
  s1*3/8
  <f bes>1*1/8 % bar 54, beat 4; tick 10320
  s1*3/8
  <g bes>1*1/8 % bar 55, beat 2; tick 10416
  s1*3/8
  <g c' ees'>1*1/8 % bar 55, beat 4; tick 10512
  s1*3/8
  <f b d'>1*1/8 % bar 56, beat 2; tick 10608
  s1*3/8
  <f b d'>1*1/8 % bar 56, beat 4; tick 10704
  <b d'>1*1/16 % bar 56, beat 4.5; tick 10728
  s1*5/16
  <c' ees'>1*1/8 % bar 57, beat 2; tick 10800
  s1*3/8
  <c' ees'>1*1/8 % bar 57, beat 4; tick 10896
  s1*3/8
  <c' ees'>1*1/8 % bar 58, beat 2; tick 10992
  s1*3/8
  <c' ees'>1*1/8 % bar 58, beat 4; tick 11088
  s1*3/8
  <aes c' ees'>1*1/8 % bar 59, beat 2; tick 11184
  s1*3/8
  <aes c' ees'>1*1/8 % bar 59, beat 4; tick 11280
  s1*3/8
  <ges a d'>1*1/8 % bar 60, beat 2; tick 11376
  s1*3/8
  <ges a d'>1*1/8 % bar 60, beat 4; tick 11472
  <a d'>1*1/16 % bar 60, beat 4.5; tick 11496
  s1*5/16
  <g c' ees'>1*3/8 % bar 61, beat 2; tick 11568
  s1*5/8
  <g c' ees'>1*3/8 % bar 62, beat 2; tick 11760
  s1*5/8
  c1*1/8 % bar 63, beat 2; tick 11952
  s1*3/8
  <c ees>1*1/8 % bar 63, beat 4; tick 12048
  s1*3/8
  <c ees>1*1/8 % bar 64, beat 2; tick 12144
  s1*3/8
  <c ees>1*1/8 % bar 64, beat 4; tick 12240
  s1*3/8
  <c ees>1*1/8 % bar 65, beat 2; tick 12336
  s1*3/8
  <c ees>1*1/8 % bar 65, beat 4; tick 12432
  s1*3/8
  <c ees>1*1/8 % bar 66, beat 2; tick 12528
  s1*3/8
  <c ees>1*1/8 % bar 66, beat 4; tick 12624
  s1*11/8
  <c ees>1*1/8 % bar 68, beat 2; tick 12912
  s1*3/8
  <c ees>1*1/8 % bar 68, beat 4; tick 13008
  s1*3/8
  <aes, c>1*1/8 % bar 69, beat 2; tick 13104
  s1*3/8
  <aes, c>1*1/8 % bar 69, beat 4; tick 13200
  s1*3/8
  <aes, c>1*1/8 % bar 70, beat 2; tick 13296
  s1*3/8
  <aes, c>1*1/8 % bar 70, beat 4; tick 13392
  s1*3/8
  <bes, d>1*1/8 % bar 71, beat 2; tick 13488
  s1*3/8
  <bes, d>1*1/8 % bar 71, beat 4; tick 13584
  s1*3/8
  <a, d>1*1/8 % bar 72, beat 2; tick 13680
  s1*3/8
  <a, d>1*1/8 % bar 72, beat 4; tick 13776
  s1*3/8
  <bes, d>1*1/8 % bar 73, beat 2; tick 13872
  s1*3/8
  <bes, d>1*1/8 % bar 73, beat 4; tick 13968
  s1*3/8
  <c ees>1*1/8 % bar 74, beat 2; tick 14064
  s1*3/8
  <c ees>1*1/8 % bar 74, beat 4; tick 14160
  s1*3/8
  g1*1/16 % bar 75, beat 2; tick 14256
  s1*7/16
  g1*1/16 % bar 75, beat 4; tick 14352
  s1*7/16
  <g c'>1*1/16 % bar 76, beat 2; tick 14448
  s1*7/16
  <g c'>1*1/16 % bar 76, beat 4; tick 14544
  s1*7/16
  <f aes>1*1/16 % bar 77, beat 2; tick 14640
  s1*7/16
  <f aes>1*1/16 % bar 77, beat 4; tick 14736
  s1*7/16
  <f bes>1*1/16 % bar 78, beat 2; tick 14832
  s1*7/16
  f1*1/16 % bar 78, beat 4; tick 14928
  s1*7/16
  g1*1/16 % bar 79, beat 2; tick 15024
  s1*7/16
  g1*1/16 % bar 79, beat 4; tick 15120
  s1*7/16
  <g c'>1*1/16 % bar 80, beat 2; tick 15216
  s1*7/16
  <g c'>1*1/16 % bar 80, beat 4; tick 15312
  s1*7/16
  <f bes>1*1/16 % bar 81, beat 2; tick 15408
  s1*7/16
  <f bes>1*1/16 % bar 81, beat 4; tick 15504
  s1*7/16
  aes1*1/16 % bar 82, beat 2; tick 15600
  s1*7/16
  aes1*1/16 % bar 82, beat 4; tick 15696
  s1*7/16
  <f b>1*1/16 % bar 83, beat 2; tick 15792
  s1*7/16
  <f b>1*1/16 % bar 83, beat 4; tick 15888
  s1*7/16
  <c' ees'>1*1/8 % bar 84, beat 2; tick 15984
  s1*3/8
  c'1*1/8 % bar 84, beat 4; tick 16080
  s1*3/8
  c'1*1/8 % bar 85, beat 2; tick 16176
  s1*3/8
  c'1*1/8 % bar 85, beat 4; tick 16272
  s1*3/8
  c'1*1/8 % bar 86, beat 2; tick 16368
  s1*3/8
  <c' ees'>1*1/8 % bar 86, beat 4; tick 16464
  s1*3/8
  <c' ees'>1*1/8 % bar 87, beat 2; tick 16560
  s1*3/8
  c'1*1/8 % bar 87, beat 4; tick 16656
  s1*3/8
  c'1*1/8 % bar 88, beat 2; tick 16752
  s1*3/8
  c'1*1/8 % bar 88, beat 4; tick 16848
  s1*3/8
  c'1*1/8 % bar 89, beat 2; tick 16944
  s1*3/8
  <c' ees'>1*1/8 % bar 89, beat 4; tick 17040
  s1*3/8
  <aes c'>1*1/8 % bar 90, beat 2; tick 17136
  s1*3/8
  <aes c'>1*1/8 % bar 90, beat 4; tick 17232
  s1*3/8
  c'1*1/8 % bar 91, beat 2; tick 17328
  s1*3/8
  <c' ees'>1*1/8 % bar 91, beat 4; tick 17424
  s1*3/8
  <c' ees'>1*1/8 % bar 92, beat 2; tick 17520
  s1*7/8
  c'1*1/8 % bar 93, beat 2; tick 17712
  s1*3/8
  c'1*1/8 % bar 93, beat 4; tick 17808
  s1*3/8
  <aes c'>1*1/8 % bar 94, beat 2; tick 17904
  s1*3/8
  <aes c'>1*1/8 % bar 94, beat 4; tick 18000
  s1*3/8
  <b d'>1*1/8 % bar 95, beat 2; tick 18096
  s1*3/8
  <b d'>1*1/8 % bar 95, beat 4; tick 18192
  s1*7/8
  c'1*1/16 % bar 96, beat 4; tick 18384
  s1*7/16
  ees'1*1/16 % bar 97, beat 2; tick 18480
  s1*7/16
  <c' ees'>1*1/16 % bar 97, beat 4; tick 18576
  s1*7/16
  <aes c'>1*1/16 % bar 98, beat 2; tick 18672
  s1*15/16
  <bes d'>1*1/16 % bar 99, beat 2; tick 18864
  s1*23/16
  bes1*1/16 % bar 100, beat 4; tick 19152
  s1*7/16
  bes1*1/16 % bar 101, beat 2; tick 19248
  s1*7/16
  bes1*1/16 % bar 101, beat 4; tick 19344
  s1*7/16
  bes1*1/16 % bar 102, beat 2; tick 19440
  s1*7/16
  <c' ees'>1*1/16 % bar 102, beat 4; tick 19536
  s1*7/16
  <b d'>1*1/16 % bar 103, beat 2; tick 19632
  s1*7/16
  <b d'>1*1/16 % bar 103, beat 4; tick 19728
  s1*23/16
  <c' ees'>1*1/16 % bar 105, beat 2; tick 20016
  s1*7/16
  <c' ees'>1*1/16 % bar 105, beat 4; tick 20112
  s1*7/16
  <c' ees'>1*1/16 % bar 106, beat 2; tick 20208
  s1*7/16
  <c' ees'>1*1/16 % bar 106, beat 4; tick 20304
  s1*7/16
  <a d'>1*1/16 % bar 107, beat 2; tick 20400
  s1*7/16
  <a d'>1*1/16 % bar 107, beat 4; tick 20496
  s1*7/16
  <g c' ees'>1*3/8 % bar 108, beat 2; tick 20592
  s1*5/8
  c'1*1/4 % bar 109, beat 2; tick 20784
  s1*21/8
  g1*23/32 % bar 112, beat 1.5; tick 21336
  s1*9/32
  aes1*23/32 % bar 113, beat 1.5; tick 21528
  s1*9/32
  g1*3/8 % bar 114, beat 1.5; tick 21720
  s1*5/8
  g1*23/32 % bar 115, beat 1.5; tick 21912
  s1*9/32
  aes1*23/32 % bar 116, beat 1.5; tick 22104
  s1*9/32
  g1*23/32 % bar 117, beat 1.5; tick 22296
  s1*9/32
  aes1*5/8 % bar 118, beat 1.5; tick 22488
  s1*3/8
  g1*23/32 % bar 119, beat 1.5; tick 22680
  s1*9/32
  g1*23/32 % bar 120, beat 1.5; tick 22872
  s1*9/32
  f1*23/32 % bar 121, beat 1.5; tick 23064
  s1*9/32
  g1*3/8 % bar 122, beat 1.5; tick 23256
  s1*13/8
  f1*23/32 % bar 124, beat 1.5; tick 23640
  s1*13/32
  <c ees>1*1/8 % bar 125, beat 2; tick 23856
  s1*3/8
  <c ees>1*1/8 % bar 125, beat 4; tick 23952
  s1*11/8
  <c ees>1*1/8 % bar 127, beat 2; tick 24240
  s1*3/8
  <c ees>1*1/8 % bar 127, beat 4; tick 24336
  s1*3/8
  <c ees>1*1/8 % bar 128, beat 2; tick 24432
  s1*3/8
  <c ees>1*1/8 % bar 128, beat 4; tick 24528
  s1*3/8
  <c ees>1*1/8 % bar 129, beat 2; tick 24624
  s1*3/8
  <c ees>1*1/8 % bar 129, beat 4; tick 24720
  s1*3/8
  c1*1/8 % bar 130, beat 2; tick 24816
  s1*3/8
  c1*1/8 % bar 130, beat 4; tick 24912
  s1*3/8
  <c ees>1*1/8 % bar 131, beat 2; tick 25008
  s1*3/8
  c1*1/8 % bar 131, beat 4; tick 25104
  s1*3/8
  <c ees>1*1/8 % bar 132, beat 2; tick 25200
  s1*3/8
  <c ees>1*1/8 % bar 132, beat 4; tick 25296
  s1*11/8
  ees'1*1/8 % bar 134, beat 2; tick 25584
  s1*3/8
  <c' ees'>1*1/8 % bar 134, beat 4; tick 25680
  s1*11/8
  c'1*1/8 % bar 136, beat 2; tick 25968
  s1*3/8
  c'1*1/8 % bar 136, beat 4; tick 26064
  s1*7/8
  <aes c'>1*1/8 % bar 137, beat 4; tick 26256
  s1*3/8
  <b d'>1*1/8 % bar 138, beat 2; tick 26352
  s1*3/8
  <b d'>1*1/8 % bar 138, beat 4; tick 26448
  s1*3/8
  <b d'>1*1/8 % bar 139, beat 2; tick 26544
  s1*3/8
  <b d'>1*1/8 % bar 139, beat 4; tick 26640
  s1*3/8
  <c' ees'>1*1/8 % bar 140, beat 2; tick 26736
  s1*3/8
  <c' ees'>1*1/8 % bar 140, beat 4; tick 26832
  s1*3/8
  <bes d'>1*1/8 % bar 141, beat 2; tick 26928
  s1*3/8
  <bes d'>1*1/8 % bar 141, beat 4; tick 27024
  s1*3/8
  <c' ees'>1*1/8 % bar 142, beat 2; tick 27120
  s1*3/8
  <c' ees'>1*1/8 % bar 142, beat 4; tick 27216
  s1*3/8
  <c' ees'>1*1/8 % bar 143, beat 2; tick 27312
  s1*3/8
  <aes c'>1*1/8 % bar 143, beat 4; tick 27408
  s1*3/8
  <c' ees'>1*1/8 % bar 144, beat 2; tick 27504
  s1*3/8
  <aes c'>1*1/8 % bar 144, beat 4; tick 27600
  s1*11/8
  c'1*1/16 % bar 146, beat 2; tick 27888
  s1*7/16
  c'1*1/16 % bar 146, beat 4; tick 27984
  s1*15/16
  <c' ees'>1*1/16 % bar 147, beat 4; tick 28176
  s1*23/16
  <c' ees'>1*1/16 % bar 149, beat 2; tick 28464
  s1*7/16
  c'1*1/16 % bar 149, beat 4; tick 28560
  s1*7/16
  <c' ees'>1*1/16 % bar 150, beat 2; tick 28656
  s1*7/16
  <c' ees'>1*1/16 % bar 150, beat 4; tick 28752
  s1*7/16
  <aes c'>1*1/16 % bar 151, beat 2; tick 28848
  s1*7/16
  <aes c'>1*1/16 % bar 151, beat 4; tick 28944
  s1*7/16
  <aes c'>1*1/16 % bar 152, beat 2; tick 29040
  s1*7/16
  <aes c'>1*1/16 % bar 152, beat 4; tick 29136
  s1*7/16
  <bes d'>1*1/16 % bar 153, beat 2; tick 29232
  s1*7/16
  <bes d'>1*1/16 % bar 153, beat 4; tick 29328
  s1*7/16
  a1*1/16 % bar 154, beat 2; tick 29424
  s1*7/16
  <a d'>1*1/16 % bar 154, beat 4; tick 29520
  s1*15/16
  <bes d'>1*1/16 % bar 155, beat 4; tick 29712
  s1*15/16
  <c' ees'>1*1/16 % bar 156, beat 4; tick 29904
  s1*7/16
  <g c' ees'>1*3/8 % bar 157, beat 2; tick 30000
  s1*9/8
  c'1*1/16 % bar 158, beat 4; tick 30288
  s1*7/16
  <c' ees'>1*1/16 % bar 159, beat 2; tick 30384
  s1*7/16
  <c' ees'>1*1/16 % bar 159, beat 4; tick 30480
  s1*7/16
  <aes c'>1*1/16 % bar 160, beat 2; tick 30576
  s1*7/16
  <aes c'>1*1/16 % bar 160, beat 4; tick 30672
  s1*7/16
  <bes d'>1*1/16 % bar 161, beat 2; tick 30768
  s1*23/16
  c'1*1/16 % bar 162, beat 4; tick 31056
  s1*7/16
  <c' ees'>1*1/16 % bar 163, beat 2; tick 31152
  s1*7/16
  <c' ees'>1*1/16 % bar 163, beat 4; tick 31248
  s1*7/16
  <bes d'>1*1/16 % bar 164, beat 2; tick 31344
  s1*7/16
  <bes d'>1*1/16 % bar 164, beat 4; tick 31440
  s1*7/16
  <c' ees'>1*1/16 % bar 165, beat 2; tick 31536
  s1*7/16
  <c' ees'>1*1/16 % bar 165, beat 4; tick 31632
  s1*7/16
  <f b d'>1*3/8 % bar 166, beat 2; tick 31728
  s1*5/8
  <f b d'>1*3/8 % bar 167, beat 2; tick 31920
  s1*105/8
  c'1*1/16 % bar 180, beat 4; tick 34512
  s1*7/16
  <c' ees'>1*1/16 % bar 181, beat 2; tick 34608
  s1*7/16
  <c' ees'>1*1/16 % bar 181, beat 4; tick 34704
  s1*7/16
  <aes c'>1*1/16 % bar 182, beat 2; tick 34800
  s1*7/16
  <aes c'>1*1/16 % bar 182, beat 4; tick 34896
  s1*7/16
  <bes d'>1*1/16 % bar 183, beat 2; tick 34992
  s1*23/16
  bes1*1/16 % bar 184, beat 4; tick 35280
  s1*7/16
  bes1*1/16 % bar 185, beat 2; tick 35376
  s1*7/16
  bes1*1/16 % bar 185, beat 4; tick 35472
  s1*7/16
  bes1*1/16 % bar 186, beat 2; tick 35568
  s1*7/16
  <c' ees'>1*1/16 % bar 186, beat 4; tick 35664
  s1*7/16
  <b d'>1*1/16 % bar 187, beat 2; tick 35760
  s1*7/16
  <b d'>1*1/16 % bar 187, beat 4; tick 35856
  s1*7/16
  <c' ees'>1*1/16 % bar 188, beat 2; tick 35952
  s1*7/16
  <c' ees'>1*1/16 % bar 188, beat 4; tick 36048
  s1*7/16
  <c' ees'>1*1/16 % bar 189, beat 2; tick 36144
  s1*7/16
  <c' ees'>1*1/16 % bar 189, beat 4; tick 36240
  s1*7/16
  <c' ees'>1*1/16 % bar 190, beat 2; tick 36336
  s1*7/16
  <c' ees'>1*1/16 % bar 190, beat 4; tick 36432
  s1*7/16
  <ges a d'>1*3/8 % bar 191, beat 2; tick 36528
  s1*5/8
  <g c' ees'>1*3/8 % bar 192, beat 2; tick 36720
  s1*5/8
  <g c' ees'>1*3/8 % bar 193, beat 2; tick 36912
  s1*7/16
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

staffCvoiceB = \absolute {
  s1*433/4
  g1*3/8 % bar 109, beat 2; tick 20784
  s1*169/2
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

staffCvoiceC = \absolute {
  s1*3091/16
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

staffDvoiceA = \absolute {
  % Prelude: clear daylight, a gentle tread
  c1*3/16 % bar 1, beat 1; tick 0
  s1*5/16
  g1*3/16 % bar 1, beat 3; tick 96
  s1*5/16
  c1*3/16 % bar 2, beat 1; tick 192
  s1*5/16
  g1*3/16 % bar 2, beat 3; tick 288
  s1*5/16
  bes,1*3/16 % bar 3, beat 1; tick 384
  s1*5/16
  g,1*3/16 % bar 3, beat 3; tick 480
  s1*5/16
  c1*3/16 % bar 4, beat 1; tick 576
  s1*5/16
  g1*3/16 % bar 4, beat 3; tick 672
  s1*5/16
  c1*3/16 % bar 5, beat 1; tick 768
  s1*5/16
  g1*3/16 % bar 5, beat 3; tick 864
  s1*5/16
  aes,1*3/16 % bar 6, beat 1; tick 960
  s1*5/16
  ees1*3/16 % bar 6, beat 3; tick 1056
  s1*5/16
  g,1*3/16 % bar 7, beat 1; tick 1152
  s1*5/16
  c1*3/16 % bar 7, beat 3; tick 1248
  s1*5/16
  f,1*3/16 % bar 8, beat 1; tick 1344
  s1*5/16
  c1*3/16 % bar 8, beat 3; tick 1440
  s1*5/16
  f,1*3/16 % bar 9, beat 1; tick 1536
  s1*5/16
  c1*3/16 % bar 9, beat 3; tick 1632
  s1*5/16
  g,1*3/16 % bar 10, beat 1; tick 1728
  s1*5/16
  c1*3/16 % bar 10, beat 3; tick 1824
  s1*5/16
  g,1*3/16 % bar 11, beat 1; tick 1920
  s1*5/16
  d1*3/16 % bar 11, beat 3; tick 2016
  s1*5/16
  ees,1*3/16 % bar 12, beat 1; tick 2112
  s1*5/16
  bes,1*3/16 % bar 12, beat 3; tick 2208
  s1*5/16
  c1*3/16 % bar 13, beat 1; tick 2304
  s1*5/16
  g1*3/16 % bar 13, beat 3; tick 2400
  s1*5/16
  f,1*3/16 % bar 14, beat 1; tick 2496
  s1*5/16
  c1*3/16 % bar 14, beat 3; tick 2592
  s1*5/16
  g,1*3/16 % bar 15, beat 1; tick 2688
  s1*5/16
  d1*3/16 % bar 15, beat 3; tick 2784
  s1*5/16
  % First call: chordal, clearly projected
  g,1*3/16 % bar 16, beat 1; tick 2880
  s1*1/16
  c1*3/16 % bar 16, beat 2; tick 2928
  s1*1/16
  g,1*3/16 % bar 16, beat 3; tick 2976
  s1*1/16
  c1*3/16 % bar 16, beat 4; tick 3024
  s1*1/16
  c1*3/16 % bar 17, beat 1; tick 3072
  s1*1/16
  g1*3/16 % bar 17, beat 2; tick 3120
  s1*1/16
  c1*3/16 % bar 17, beat 3; tick 3168
  s1*1/16
  g1*3/16 % bar 17, beat 4; tick 3216
  s1*1/16
  c1*3/16 % bar 18, beat 1; tick 3264
  s1*1/16
  g1*3/16 % bar 18, beat 2; tick 3312
  s1*1/16
  c1*3/16 % bar 18, beat 3; tick 3360
  s1*1/16
  g1*3/16 % bar 18, beat 4; tick 3408
  s1*1/16
  c1*3/16 % bar 19, beat 1; tick 3456
  s1*1/16
  g1*3/16 % bar 19, beat 2; tick 3504
  s1*1/16
  c1*3/16 % bar 19, beat 3; tick 3552
  s1*1/16
  g1*3/16 % bar 19, beat 4; tick 3600
  s1*1/16
  bes,1*3/16 % bar 20, beat 1; tick 3648
  s1*1/16
  g,1*3/16 % bar 20, beat 2; tick 3696
  s1*1/16
  bes,1*3/16 % bar 20, beat 3; tick 3744
  s1*1/16
  g,1*3/16 % bar 20, beat 4; tick 3792
  s1*1/16
  c1*3/16 % bar 21, beat 1; tick 3840
  s1*1/16
  g1*3/16 % bar 21, beat 2; tick 3888
  s1*1/16
  c1*3/16 % bar 21, beat 3; tick 3936
  s1*1/16
  g1*3/16 % bar 21, beat 4; tick 3984
  s1*1/16
  f,1*3/16 % bar 22, beat 1; tick 4032
  s1*1/16
  c1*3/16 % bar 22, beat 2; tick 4080
  s1*1/16
  f,1*3/16 % bar 22, beat 3; tick 4128
  s1*1/16
  c1*3/16 % bar 22, beat 4; tick 4176
  s1*1/16
  f,1*3/16 % bar 23, beat 1; tick 4224
  s1*1/16
  c1*3/16 % bar 23, beat 2; tick 4272
  s1*1/16
  f,1*3/16 % bar 23, beat 3; tick 4320
  s1*1/16
  c1*3/16 % bar 23, beat 4; tick 4368
  s1*1/16
  g,1*3/16 % bar 24, beat 1; tick 4416
  s1*1/16
  d1*3/16 % bar 24, beat 2; tick 4464
  s1*1/16
  g,1*3/16 % bar 24, beat 3; tick 4512
  s1*1/16
  d1*3/16 % bar 24, beat 4; tick 4560
  s1*1/16
  d,1*3/16 % bar 25, beat 1; tick 4608
  s1*1/16
  a,1*3/16 % bar 25, beat 2; tick 4656
  s1*1/16
  d,1*3/16 % bar 25, beat 3; tick 4704
  s1*1/16
  a,1*3/16 % bar 25, beat 4; tick 4752
  s1*1/16
  bes,1*3/16 % bar 26, beat 1; tick 4800
  s1*1/16
  f1*3/16 % bar 26, beat 2; tick 4848
  s1*1/16
  bes,1*3/16 % bar 26, beat 3; tick 4896
  s1*1/16
  f1*3/16 % bar 26, beat 4; tick 4944
  s1*1/16
  c1*3/16 % bar 27, beat 1; tick 4992
  s1*1/16
  g1*3/16 % bar 27, beat 2; tick 5040
  s1*1/16
  c1*3/16 % bar 27, beat 3; tick 5088
  s1*1/16
  g1*3/16 % bar 27, beat 4; tick 5136
  s1*1/16
  % March: firm bass, buoyant answers
  c,1*5/32 % bar 28, beat 1; tick 5184
  s1*3/32
  g,1*5/32 % bar 28, beat 2; tick 5232
  s1*3/32
  c,1*5/32 % bar 28, beat 3; tick 5280
  s1*3/32
  g,1*5/32 % bar 28, beat 4; tick 5328
  s1*3/32
  c,1*5/32 % bar 29, beat 1; tick 5376
  s1*3/32
  g,1*5/32 % bar 29, beat 2; tick 5424
  s1*3/32
  c,1*5/32 % bar 29, beat 3; tick 5472
  s1*3/32
  g,1*5/32 % bar 29, beat 4; tick 5520
  s1*3/32
  f,,1*5/32 % bar 30, beat 1; tick 5568
  s1*3/32
  c,1*5/32 % bar 30, beat 2; tick 5616
  s1*3/32
  f,,1*5/32 % bar 30, beat 3; tick 5664
  s1*3/32
  c,1*5/32 % bar 30, beat 4; tick 5712
  s1*3/32
  bes,,1*5/32 % bar 31, beat 1; tick 5760
  s1*3/32
  f,1*5/32 % bar 31, beat 2; tick 5808
  s1*3/32
  bes,,1*5/32 % bar 31, beat 3; tick 5856
  s1*3/32
  f,1*5/32 % bar 31, beat 4; tick 5904
  s1*3/32
  c,1*5/32 % bar 32, beat 1; tick 5952
  s1*3/32
  g,1*5/32 % bar 32, beat 2; tick 6000
  s1*3/32
  c,1*5/32 % bar 32, beat 3; tick 6048
  s1*3/32
  g,1*5/32 % bar 32, beat 4; tick 6096
  s1*3/32
  c,1*5/32 % bar 33, beat 1; tick 6144
  s1*3/32
  g,1*5/32 % bar 33, beat 2; tick 6192
  s1*3/32
  c,1*5/32 % bar 33, beat 3; tick 6240
  s1*3/32
  g,1*5/32 % bar 33, beat 4; tick 6288
  s1*3/32
  bes,,1*5/32 % bar 34, beat 1; tick 6336
  s1*3/32
  f,1*5/32 % bar 34, beat 2; tick 6384
  s1*3/32
  bes,,1*5/32 % bar 34, beat 3; tick 6432
  s1*3/32
  f,1*5/32 % bar 34, beat 4; tick 6480
  s1*3/32
  f,,1*5/32 % bar 35, beat 1; tick 6528
  s1*3/32
  c,1*5/32 % bar 35, beat 2; tick 6576
  s1*3/32
  f,,1*5/32 % bar 35, beat 3; tick 6624
  s1*3/32
  c,1*5/32 % bar 35, beat 4; tick 6672
  s1*3/32
  g,,1*5/32 % bar 36, beat 1; tick 6720
  s1*3/32
  d,1*5/32 % bar 36, beat 2; tick 6768
  s1*3/32
  g,,1*5/32 % bar 36, beat 3; tick 6816
  s1*3/32
  d,1*5/32 % bar 36, beat 4; tick 6864
  s1*3/32
  % Chorus: open, flowing above the pulse
  c1*5/32 % bar 37, beat 1; tick 6912
  s1*3/32
  g1*5/32 % bar 37, beat 2; tick 6960
  s1*3/32
  c1*5/32 % bar 37, beat 3; tick 7008
  s1*3/32
  g1*5/32 % bar 37, beat 4; tick 7056
  s1*3/32
  bes,1*5/32 % bar 38, beat 1; tick 7104
  s1*3/32
  g,1*5/32 % bar 38, beat 2; tick 7152
  s1*3/32
  bes,1*5/32 % bar 38, beat 3; tick 7200
  s1*3/32
  g,1*5/32 % bar 38, beat 4; tick 7248
  s1*3/32
  c1*5/32 % bar 39, beat 1; tick 7296
  s1*3/32
  g1*5/32 % bar 39, beat 2; tick 7344
  s1*3/32
  c1*5/32 % bar 39, beat 3; tick 7392
  s1*3/32
  g1*5/32 % bar 39, beat 4; tick 7440
  s1*3/32
  aes,1*5/32 % bar 40, beat 1; tick 7488
  s1*3/32
  ees1*5/32 % bar 40, beat 2; tick 7536
  s1*3/32
  aes,1*5/32 % bar 40, beat 3; tick 7584
  s1*3/32
  ees1*5/32 % bar 40, beat 4; tick 7632
  s1*3/32
  f,1*5/32 % bar 41, beat 1; tick 7680
  s1*3/32
  c1*5/32 % bar 41, beat 2; tick 7728
  s1*3/32
  f,1*5/32 % bar 41, beat 3; tick 7776
  s1*3/32
  c1*5/32 % bar 41, beat 4; tick 7824
  s1*3/32
  g,1*5/32 % bar 42, beat 1; tick 7872
  s1*3/32
  c1*5/32 % bar 42, beat 2; tick 7920
  s1*3/32
  g,1*5/32 % bar 42, beat 3; tick 7968
  s1*3/32
  c1*5/32 % bar 42, beat 4; tick 8016
  s1*3/32
  f,1*5/32 % bar 43, beat 1; tick 8064
  s1*3/32
  c1*5/32 % bar 43, beat 2; tick 8112
  s1*3/32
  f,1*5/32 % bar 43, beat 3; tick 8160
  s1*3/32
  c1*5/32 % bar 43, beat 4; tick 8208
  s1*3/32
  f,1*5/32 % bar 44, beat 1; tick 8256
  s1*3/32
  c1*5/32 % bar 44, beat 2; tick 8304
  s1*3/32
  f,1*5/32 % bar 44, beat 3; tick 8352
  s1*3/32
  c1*5/32 % bar 44, beat 4; tick 8400
  s1*3/32
  g,1*5/32 % bar 45, beat 1; tick 8448
  s1*3/32
  c1*5/32 % bar 45, beat 2; tick 8496
  s1*3/32
  g,1*5/32 % bar 45, beat 3; tick 8544
  s1*3/32
  c1*5/32 % bar 45, beat 4; tick 8592
  s1*3/32
  f,1*5/32 % bar 46, beat 1; tick 8640
  s1*3/32
  c1*5/32 % bar 46, beat 2; tick 8688
  s1*3/32
  f,1*5/32 % bar 46, beat 3; tick 8736
  s1*3/32
  c1*5/32 % bar 46, beat 4; tick 8784
  s1*3/32
  f,1*5/32 % bar 47, beat 1; tick 8832
  s1*3/32
  c1*5/32 % bar 47, beat 2; tick 8880
  s1*3/32
  f,1*5/32 % bar 47, beat 3; tick 8928
  s1*3/32
  c1*5/32 % bar 47, beat 4; tick 8976
  s1*3/32
  g,1*5/32 % bar 48, beat 1; tick 9024
  s1*3/32
  d1*5/32 % bar 48, beat 2; tick 9072
  s1*3/32
  g,1*5/32 % bar 48, beat 3; tick 9120
  s1*3/32
  d1*5/32 % bar 48, beat 4; tick 9168
  s1*3/32
  % First crest: selective octave weight
  c1*5/32 % bar 49, beat 1; tick 9216
  s1*3/32
  g1*5/32 % bar 49, beat 2; tick 9264
  s1*3/32
  c1*5/32 % bar 49, beat 3; tick 9312
  s1*3/32
  g1*5/32 % bar 49, beat 4; tick 9360
  s1*3/32
  c1*5/32 % bar 50, beat 1; tick 9408
  s1*3/32
  g1*5/32 % bar 50, beat 2; tick 9456
  s1*3/32
  <c c'>1*5/32 % bar 50, beat 3; tick 9504
  s1*3/32
  g1*5/32 % bar 50, beat 4; tick 9552
  s1*3/32
  <f, f>1*5/32 % bar 51, beat 1; tick 9600
  s1*3/32
  c1*5/32 % bar 51, beat 2; tick 9648
  s1*3/32
  <f, f>1*5/32 % bar 51, beat 3; tick 9696
  s1*3/32
  c1*5/32 % bar 51, beat 4; tick 9744
  s1*3/32
  <bes, bes>1*5/32 % bar 52, beat 1; tick 9792
  s1*3/32
  f1*5/32 % bar 52, beat 2; tick 9840
  s1*3/32
  bes,1*5/32 % bar 52, beat 3; tick 9888
  s1*3/32
  f1*5/32 % bar 52, beat 4; tick 9936
  s1*3/32
  c1*5/32 % bar 53, beat 1; tick 9984
  s1*3/32
  g1*5/32 % bar 53, beat 2; tick 10032
  s1*3/32
  <ees, ees>1*5/32 % bar 53, beat 3; tick 10080
  s1*3/32
  bes,1*5/32 % bar 53, beat 4; tick 10128
  s1*3/32
  d1*5/32 % bar 54, beat 1; tick 10176
  s1*3/32
  bes,1*5/32 % bar 54, beat 2; tick 10224
  s1*3/32
  <d d'>1*5/32 % bar 54, beat 3; tick 10272
  s1*3/32
  bes,1*5/32 % bar 54, beat 4; tick 10320
  s1*3/32
  <ees, ees>1*5/32 % bar 55, beat 1; tick 10368
  s1*3/32
  bes,1*5/32 % bar 55, beat 2; tick 10416
  s1*3/32
  <aes, aes>1*5/32 % bar 55, beat 3; tick 10464
  s1*3/32
  ees1*5/32 % bar 55, beat 4; tick 10512
  s1*3/32
  <g, g>1*5/32 % bar 56, beat 1; tick 10560
  s1*3/32
  d1*5/32 % bar 56, beat 2; tick 10608
  s1*3/32
  <g, g>1*5/32 % bar 56, beat 3; tick 10656
  s1*3/32
  d1*5/32 % bar 56, beat 4; tick 10704
  s1*3/32
  <c c'>1*5/32 % bar 57, beat 1; tick 10752
  s1*3/32
  g1*5/32 % bar 57, beat 2; tick 10800
  s1*3/32
  <c c'>1*5/32 % bar 57, beat 3; tick 10848
  s1*3/32
  g1*5/32 % bar 57, beat 4; tick 10896
  s1*3/32
  <c c'>1*5/32 % bar 58, beat 1; tick 10944
  s1*3/32
  g1*5/32 % bar 58, beat 2; tick 10992
  s1*3/32
  <c c'>1*5/32 % bar 58, beat 3; tick 11040
  s1*3/32
  g1*5/32 % bar 58, beat 4; tick 11088
  s1*3/32
  <ees, ees>1*5/32 % bar 59, beat 1; tick 11136
  s1*3/32
  aes,1*5/32 % bar 59, beat 2; tick 11184
  s1*3/32
  <ees, ees>1*5/32 % bar 59, beat 3; tick 11232
  s1*3/32
  aes,1*5/32 % bar 59, beat 4; tick 11280
  s1*3/32
  <d, d>1*5/32 % bar 60, beat 1; tick 11328
  s1*3/32
  a,1*5/32 % bar 60, beat 2; tick 11376
  s1*3/32
  <d, d>1*5/32 % bar 60, beat 3; tick 11424
  s1*3/32
  a,1*5/32 % bar 60, beat 4; tick 11472
  s1*3/32
  c1*3/4 % bar 61, beat 1; tick 11520
  s1*1/4
  c1*3/4 % bar 62, beat 1; tick 11712
  s1*1/4
  % Second statement: tenor in bright octaves
  g,,1*3/16 % bar 63, beat 1; tick 11904
  s1*1/16
  c,1*3/16 % bar 63, beat 2; tick 11952
  s1*1/16
  g,,1*3/16 % bar 63, beat 3; tick 12000
  s1*1/16
  c,1*3/16 % bar 63, beat 4; tick 12048
  s1*1/16
  c,1*3/16 % bar 64, beat 1; tick 12096
  s1*1/16
  g,1*3/16 % bar 64, beat 2; tick 12144
  s1*1/16
  c,1*3/16 % bar 64, beat 3; tick 12192
  s1*1/16
  g,1*3/16 % bar 64, beat 4; tick 12240
  s1*1/16
  c,1*3/16 % bar 65, beat 1; tick 12288
  s1*1/16
  g,1*3/16 % bar 65, beat 2; tick 12336
  s1*1/16
  c,1*3/16 % bar 65, beat 3; tick 12384
  s1*1/16
  g,1*3/16 % bar 65, beat 4; tick 12432
  s1*1/16
  c,1*3/16 % bar 66, beat 1; tick 12480
  s1*1/16
  g,1*3/16 % bar 66, beat 2; tick 12528
  s1*1/16
  c,1*3/16 % bar 66, beat 3; tick 12576
  s1*1/16
  g,1*3/16 % bar 66, beat 4; tick 12624
  s1*1/16
  bes,,1*3/16 % bar 67, beat 1; tick 12672
  s1*1/16
  g,,1*3/16 % bar 67, beat 2; tick 12720
  s1*1/16
  bes,,1*3/16 % bar 67, beat 3; tick 12768
  s1*1/16
  g,,1*3/16 % bar 67, beat 4; tick 12816
  s1*1/16
  c,1*3/16 % bar 68, beat 1; tick 12864
  s1*1/16
  g,1*3/16 % bar 68, beat 2; tick 12912
  s1*1/16
  c,1*3/16 % bar 68, beat 3; tick 12960
  s1*1/16
  g,1*3/16 % bar 68, beat 4; tick 13008
  s1*1/16
  f,,1*3/16 % bar 69, beat 1; tick 13056
  s1*1/16
  c,1*3/16 % bar 69, beat 2; tick 13104
  s1*1/16
  f,,1*3/16 % bar 69, beat 3; tick 13152
  s1*1/16
  c,1*3/16 % bar 69, beat 4; tick 13200
  s1*1/16
  f,,1*3/16 % bar 70, beat 1; tick 13248
  s1*1/16
  c,1*3/16 % bar 70, beat 2; tick 13296
  s1*1/16
  f,,1*3/16 % bar 70, beat 3; tick 13344
  s1*1/16
  c,1*3/16 % bar 70, beat 4; tick 13392
  s1*1/16
  g,,1*3/16 % bar 71, beat 1; tick 13440
  s1*1/16
  d,1*3/16 % bar 71, beat 2; tick 13488
  s1*1/16
  g,,1*3/16 % bar 71, beat 3; tick 13536
  s1*1/16
  d,1*3/16 % bar 71, beat 4; tick 13584
  s1*1/16
  d,,1*3/16 % bar 72, beat 1; tick 13632
  s1*1/16
  a,,1*3/16 % bar 72, beat 2; tick 13680
  s1*1/16
  d,,1*3/16 % bar 72, beat 3; tick 13728
  s1*1/16
  a,,1*3/16 % bar 72, beat 4; tick 13776
  s1*1/16
  bes,,1*3/16 % bar 73, beat 1; tick 13824
  s1*1/16
  f,1*3/16 % bar 73, beat 2; tick 13872
  s1*1/16
  bes,,1*3/16 % bar 73, beat 3; tick 13920
  s1*1/16
  f,1*3/16 % bar 73, beat 4; tick 13968
  s1*1/16
  c,1*3/16 % bar 74, beat 1; tick 14016
  s1*1/16
  g,1*3/16 % bar 74, beat 2; tick 14064
  s1*1/16
  c,1*3/16 % bar 74, beat 3; tick 14112
  s1*1/16
  g,1*3/16 % bar 74, beat 4; tick 14160
  s1*1/16
  % Metal-inspired gallop: short chugs and open fifths
  <c, g,>1*3/32 % bar 75, beat 1; tick 14208
  s1*1/32
  c,1*3/64 % bar 75, beat 1.5; tick 14232
  s1*1/64
  c,1*3/64 % bar 75, beat 1.75; tick 14244
  s1*9/64
  c,1*3/64 % bar 75, beat 2.5; tick 14280
  s1*5/64
  <c, g,>1*3/32 % bar 75, beat 3; tick 14304
  s1*1/32
  c,1*3/64 % bar 75, beat 3.5; tick 14328
  s1*1/64
  c,1*3/64 % bar 75, beat 3.75; tick 14340
  s1*9/64
  c,1*3/64 % bar 75, beat 4.5; tick 14376
  s1*5/64
  <c, g,>1*3/32 % bar 76, beat 1; tick 14400
  s1*1/32
  c,1*3/64 % bar 76, beat 1.5; tick 14424
  s1*1/64
  c,1*3/64 % bar 76, beat 1.75; tick 14436
  s1*9/64
  c,1*3/64 % bar 76, beat 2.5; tick 14472
  s1*5/64
  <c, g,>1*3/32 % bar 76, beat 3; tick 14496
  s1*1/32
  c,1*3/64 % bar 76, beat 3.5; tick 14520
  s1*1/64
  c,1*3/64 % bar 76, beat 3.75; tick 14532
  s1*9/64
  c,1*3/64 % bar 76, beat 4.5; tick 14568
  s1*5/64
  <f, c>1*3/32 % bar 77, beat 1; tick 14592
  s1*1/32
  f,1*3/64 % bar 77, beat 1.5; tick 14616
  s1*1/64
  f,1*3/64 % bar 77, beat 1.75; tick 14628
  s1*9/64
  f,1*3/64 % bar 77, beat 2.5; tick 14664
  s1*5/64
  <f, c>1*3/32 % bar 77, beat 3; tick 14688
  s1*1/32
  f,1*3/64 % bar 77, beat 3.5; tick 14712
  s1*1/64
  f,1*3/64 % bar 77, beat 3.75; tick 14724
  s1*9/64
  f,1*3/64 % bar 77, beat 4.5; tick 14760
  s1*5/64
  <bes, f>1*3/32 % bar 78, beat 1; tick 14784
  s1*1/32
  bes,1*3/64 % bar 78, beat 1.5; tick 14808
  s1*1/64
  bes,1*3/64 % bar 78, beat 1.75; tick 14820
  s1*9/64
  bes,1*3/64 % bar 78, beat 2.5; tick 14856
  s1*5/64
  <bes, f>1*3/32 % bar 78, beat 3; tick 14880
  s1*1/32
  bes,1*3/64 % bar 78, beat 3.5; tick 14904
  s1*1/64
  bes,1*3/64 % bar 78, beat 3.75; tick 14916
  s1*9/64
  bes,1*3/64 % bar 78, beat 4.5; tick 14952
  s1*5/64
  <c, g,>1*3/32 % bar 79, beat 1; tick 14976
  s1*1/32
  c,1*3/64 % bar 79, beat 1.5; tick 15000
  s1*1/64
  c,1*3/64 % bar 79, beat 1.75; tick 15012
  s1*9/64
  c,1*3/64 % bar 79, beat 2.5; tick 15048
  s1*5/64
  <c, g,>1*3/32 % bar 79, beat 3; tick 15072
  s1*1/32
  c,1*3/64 % bar 79, beat 3.5; tick 15096
  s1*1/64
  c,1*3/64 % bar 79, beat 3.75; tick 15108
  s1*9/64
  c,1*3/64 % bar 79, beat 4.5; tick 15144
  s1*5/64
  <c, g,>1*3/32 % bar 80, beat 1; tick 15168
  s1*1/32
  c,1*3/64 % bar 80, beat 1.5; tick 15192
  s1*1/64
  c,1*3/64 % bar 80, beat 1.75; tick 15204
  s1*9/64
  c,1*3/64 % bar 80, beat 2.5; tick 15240
  s1*5/64
  <c, g,>1*3/32 % bar 80, beat 3; tick 15264
  s1*1/32
  c,1*3/64 % bar 80, beat 3.5; tick 15288
  s1*1/64
  c,1*3/64 % bar 80, beat 3.75; tick 15300
  s1*9/64
  c,1*3/64 % bar 80, beat 4.5; tick 15336
  s1*5/64
  <bes, f>1*3/32 % bar 81, beat 1; tick 15360
  s1*1/32
  bes,1*3/64 % bar 81, beat 1.5; tick 15384
  s1*1/64
  bes,1*3/64 % bar 81, beat 1.75; tick 15396
  s1*9/64
  bes,1*3/64 % bar 81, beat 2.5; tick 15432
  s1*5/64
  <bes, f>1*3/32 % bar 81, beat 3; tick 15456
  s1*1/32
  bes,1*3/64 % bar 81, beat 3.5; tick 15480
  s1*1/64
  bes,1*3/64 % bar 81, beat 3.75; tick 15492
  s1*9/64
  bes,1*3/64 % bar 81, beat 4.5; tick 15528
  s1*5/64
  <f, c>1*3/32 % bar 82, beat 1; tick 15552
  s1*1/32
  f,1*3/64 % bar 82, beat 1.5; tick 15576
  s1*1/64
  f,1*3/64 % bar 82, beat 1.75; tick 15588
  s1*9/64
  f,1*3/64 % bar 82, beat 2.5; tick 15624
  s1*5/64
  <f, c>1*3/32 % bar 82, beat 3; tick 15648
  s1*1/32
  f,1*3/64 % bar 82, beat 3.5; tick 15672
  s1*1/64
  f,1*3/64 % bar 82, beat 3.75; tick 15684
  s1*9/64
  f,1*3/64 % bar 82, beat 4.5; tick 15720
  s1*5/64
  <g, d>1*3/32 % bar 83, beat 1; tick 15744
  s1*1/32
  g,1*3/64 % bar 83, beat 1.5; tick 15768
  s1*1/64
  g,1*3/64 % bar 83, beat 1.75; tick 15780
  s1*9/64
  g,1*3/64 % bar 83, beat 2.5; tick 15816
  s1*5/64
  <g, d>1*3/32 % bar 83, beat 3; tick 15840
  s1*1/32
  g,1*3/64 % bar 83, beat 3.5; tick 15864
  s1*1/64
  g,1*3/64 % bar 83, beat 3.75; tick 15876
  s1*9/64
  g,1*3/64 % bar 83, beat 4.5; tick 15912
  s1*5/64
  % Chorus: widening colour
  c1*5/32 % bar 84, beat 1; tick 15936
  s1*3/32
  g1*5/32 % bar 84, beat 2; tick 15984
  s1*3/32
  c1*5/32 % bar 84, beat 3; tick 16032
  s1*3/32
  g1*5/32 % bar 84, beat 4; tick 16080
  s1*3/32
  bes,1*5/32 % bar 85, beat 1; tick 16128
  s1*3/32
  g,1*5/32 % bar 85, beat 2; tick 16176
  s1*3/32
  bes,1*5/32 % bar 85, beat 3; tick 16224
  s1*3/32
  g,1*5/32 % bar 85, beat 4; tick 16272
  s1*3/32
  c1*5/32 % bar 86, beat 1; tick 16320
  s1*3/32
  g1*5/32 % bar 86, beat 2; tick 16368
  s1*3/32
  c1*5/32 % bar 86, beat 3; tick 16416
  s1*3/32
  g1*5/32 % bar 86, beat 4; tick 16464
  s1*3/32
  aes,1*5/32 % bar 87, beat 1; tick 16512
  s1*3/32
  ees1*5/32 % bar 87, beat 2; tick 16560
  s1*3/32
  aes,1*5/32 % bar 87, beat 3; tick 16608
  s1*3/32
  ees1*5/32 % bar 87, beat 4; tick 16656
  s1*3/32
  f,1*5/32 % bar 88, beat 1; tick 16704
  s1*3/32
  c1*5/32 % bar 88, beat 2; tick 16752
  s1*3/32
  f,1*5/32 % bar 88, beat 3; tick 16800
  s1*3/32
  c1*5/32 % bar 88, beat 4; tick 16848
  s1*3/32
  g,1*5/32 % bar 89, beat 1; tick 16896
  s1*3/32
  c1*5/32 % bar 89, beat 2; tick 16944
  s1*3/32
  g,1*5/32 % bar 89, beat 3; tick 16992
  s1*3/32
  c1*5/32 % bar 89, beat 4; tick 17040
  s1*3/32
  f,1*5/32 % bar 90, beat 1; tick 17088
  s1*3/32
  c1*5/32 % bar 90, beat 2; tick 17136
  s1*3/32
  f,1*5/32 % bar 90, beat 3; tick 17184
  s1*3/32
  c1*5/32 % bar 90, beat 4; tick 17232
  s1*3/32
  f,1*5/32 % bar 91, beat 1; tick 17280
  s1*3/32
  c1*5/32 % bar 91, beat 2; tick 17328
  s1*3/32
  f,1*5/32 % bar 91, beat 3; tick 17376
  s1*3/32
  c1*5/32 % bar 91, beat 4; tick 17424
  s1*3/32
  g,1*5/32 % bar 92, beat 1; tick 17472
  s1*3/32
  c1*5/32 % bar 92, beat 2; tick 17520
  s1*3/32
  g,1*5/32 % bar 92, beat 3; tick 17568
  s1*3/32
  c1*5/32 % bar 92, beat 4; tick 17616
  s1*3/32
  f,1*5/32 % bar 93, beat 1; tick 17664
  s1*3/32
  c1*5/32 % bar 93, beat 2; tick 17712
  s1*3/32
  f,1*5/32 % bar 93, beat 3; tick 17760
  s1*3/32
  c1*5/32 % bar 93, beat 4; tick 17808
  s1*3/32
  f,1*5/32 % bar 94, beat 1; tick 17856
  s1*3/32
  c1*5/32 % bar 94, beat 2; tick 17904
  s1*3/32
  f,1*5/32 % bar 94, beat 3; tick 17952
  s1*3/32
  c1*5/32 % bar 94, beat 4; tick 18000
  s1*3/32
  g,1*5/32 % bar 95, beat 1; tick 18048
  s1*3/32
  d1*5/32 % bar 95, beat 2; tick 18096
  s1*3/32
  g,1*5/32 % bar 95, beat 3; tick 18144
  s1*3/32
  d1*5/32 % bar 95, beat 4; tick 18192
  s1*3/32
  % Second crest: 3+3+2 accents under chordal song
  <c, g,>1*3/32 % bar 96, beat 1; tick 18240
  s1*1/32
  c,1*3/64 % bar 96, beat 1.5; tick 18264
  s1*5/64
  c,1*3/64 % bar 96, beat 2; tick 18288
  s1*5/64
  <c, g,>1*3/32 % bar 96, beat 2.5; tick 18312
  s1*1/32
  c,1*3/64 % bar 96, beat 3; tick 18336
  s1*5/64
  c,1*3/64 % bar 96, beat 3.5; tick 18360
  s1*5/64
  <c, g,>1*3/32 % bar 96, beat 4; tick 18384
  s1*1/32
  c,1*3/64 % bar 96, beat 4.5; tick 18408
  s1*5/64
  <c, g,>1*3/32 % bar 97, beat 1; tick 18432
  s1*1/32
  c,1*3/64 % bar 97, beat 1.5; tick 18456
  s1*5/64
  c,1*3/64 % bar 97, beat 2; tick 18480
  s1*5/64
  <c, g,>1*3/32 % bar 97, beat 2.5; tick 18504
  s1*1/32
  c,1*3/64 % bar 97, beat 3; tick 18528
  s1*5/64
  c,1*3/64 % bar 97, beat 3.5; tick 18552
  s1*5/64
  <c, g,>1*3/32 % bar 97, beat 4; tick 18576
  s1*1/32
  c,1*3/64 % bar 97, beat 4.5; tick 18600
  s1*5/64
  <f, c>1*3/32 % bar 98, beat 1; tick 18624
  s1*1/32
  f,1*3/64 % bar 98, beat 1.5; tick 18648
  s1*5/64
  f,1*3/64 % bar 98, beat 2; tick 18672
  s1*5/64
  <f, c>1*3/32 % bar 98, beat 2.5; tick 18696
  s1*1/32
  f,1*3/64 % bar 98, beat 3; tick 18720
  s1*5/64
  f,1*3/64 % bar 98, beat 3.5; tick 18744
  s1*5/64
  <f, c>1*3/32 % bar 98, beat 4; tick 18768
  s1*1/32
  f,1*3/64 % bar 98, beat 4.5; tick 18792
  s1*5/64
  <bes, f>1*3/32 % bar 99, beat 1; tick 18816
  s1*1/32
  bes,1*3/64 % bar 99, beat 1.5; tick 18840
  s1*5/64
  bes,1*3/64 % bar 99, beat 2; tick 18864
  s1*5/64
  <bes, f>1*3/32 % bar 99, beat 2.5; tick 18888
  s1*1/32
  bes,1*3/64 % bar 99, beat 3; tick 18912
  s1*5/64
  bes,1*3/64 % bar 99, beat 3.5; tick 18936
  s1*5/64
  <bes, f>1*3/32 % bar 99, beat 4; tick 18960
  s1*1/32
  bes,1*3/64 % bar 99, beat 4.5; tick 18984
  s1*5/64
  <c, g,>1*3/32 % bar 100, beat 1; tick 19008
  s1*1/32
  c,1*3/64 % bar 100, beat 1.5; tick 19032
  s1*5/64
  c,1*3/64 % bar 100, beat 2; tick 19056
  s1*5/64
  <c, g,>1*3/32 % bar 100, beat 2.5; tick 19080
  s1*1/32
  ees,1*3/64 % bar 100, beat 3; tick 19104
  s1*5/64
  ees,1*3/64 % bar 100, beat 3.5; tick 19128
  s1*5/64
  <ees, bes,>1*3/32 % bar 100, beat 4; tick 19152
  s1*1/32
  ees,1*3/64 % bar 100, beat 4.5; tick 19176
  s1*5/64
  <d, f,>1*3/32 % bar 101, beat 1; tick 19200
  s1*1/32
  d,1*3/64 % bar 101, beat 1.5; tick 19224
  s1*5/64
  d,1*3/64 % bar 101, beat 2; tick 19248
  s1*5/64
  <d, f,>1*3/32 % bar 101, beat 2.5; tick 19272
  s1*1/32
  d,1*3/64 % bar 101, beat 3; tick 19296
  s1*5/64
  d,1*3/64 % bar 101, beat 3.5; tick 19320
  s1*5/64
  <d, f,>1*3/32 % bar 101, beat 4; tick 19344
  s1*1/32
  d,1*3/64 % bar 101, beat 4.5; tick 19368
  s1*5/64
  <ees, bes,>1*3/32 % bar 102, beat 1; tick 19392
  s1*1/32
  ees,1*3/64 % bar 102, beat 1.5; tick 19416
  s1*5/64
  ees,1*3/64 % bar 102, beat 2; tick 19440
  s1*5/64
  <ees, bes,>1*3/32 % bar 102, beat 2.5; tick 19464
  s1*1/32
  aes,1*3/64 % bar 102, beat 3; tick 19488
  s1*5/64
  aes,1*3/64 % bar 102, beat 3.5; tick 19512
  s1*5/64
  <aes, ees>1*3/32 % bar 102, beat 4; tick 19536
  s1*1/32
  aes,1*3/64 % bar 102, beat 4.5; tick 19560
  s1*5/64
  <g, d>1*3/32 % bar 103, beat 1; tick 19584
  s1*1/32
  g,1*3/64 % bar 103, beat 1.5; tick 19608
  s1*5/64
  g,1*3/64 % bar 103, beat 2; tick 19632
  s1*5/64
  <g, d>1*3/32 % bar 103, beat 2.5; tick 19656
  s1*1/32
  g,1*3/64 % bar 103, beat 3; tick 19680
  s1*5/64
  g,1*3/64 % bar 103, beat 3.5; tick 19704
  s1*5/64
  <g, d>1*3/32 % bar 103, beat 4; tick 19728
  s1*1/32
  g,1*3/64 % bar 103, beat 4.5; tick 19752
  s1*5/64
  <c, g,>1*3/32 % bar 104, beat 1; tick 19776
  s1*1/32
  c,1*3/64 % bar 104, beat 1.5; tick 19800
  s1*5/64
  c,1*3/64 % bar 104, beat 2; tick 19824
  s1*5/64
  <c, g,>1*3/32 % bar 104, beat 2.5; tick 19848
  s1*1/32
  c,1*3/64 % bar 104, beat 3; tick 19872
  s1*5/64
  c,1*3/64 % bar 104, beat 3.5; tick 19896
  s1*5/64
  <c, g,>1*3/32 % bar 104, beat 4; tick 19920
  s1*1/32
  c,1*3/64 % bar 104, beat 4.5; tick 19944
  s1*5/64
  <c, g,>1*3/32 % bar 105, beat 1; tick 19968
  s1*1/32
  c,1*3/64 % bar 105, beat 1.5; tick 19992
  s1*5/64
  c,1*3/64 % bar 105, beat 2; tick 20016
  s1*5/64
  <c, g,>1*3/32 % bar 105, beat 2.5; tick 20040
  s1*1/32
  c,1*3/64 % bar 105, beat 3; tick 20064
  s1*5/64
  c,1*3/64 % bar 105, beat 3.5; tick 20088
  s1*5/64
  <c, g,>1*3/32 % bar 105, beat 4; tick 20112
  s1*1/32
  c,1*3/64 % bar 105, beat 4.5; tick 20136
  s1*5/64
  <ees, ees>1*3/32 % bar 106, beat 1; tick 20160
  s1*1/32
  ees,1*3/64 % bar 106, beat 1.5; tick 20184
  s1*5/64
  ees,1*3/64 % bar 106, beat 2; tick 20208
  s1*5/64
  <ees, ees>1*3/32 % bar 106, beat 2.5; tick 20232
  s1*1/32
  ees,1*3/64 % bar 106, beat 3; tick 20256
  s1*5/64
  ees,1*3/64 % bar 106, beat 3.5; tick 20280
  s1*5/64
  <ees, ees>1*3/32 % bar 106, beat 4; tick 20304
  s1*1/32
  ees,1*3/64 % bar 106, beat 4.5; tick 20328
  s1*5/64
  <d, a,>1*3/32 % bar 107, beat 1; tick 20352
  s1*1/32
  d,1*3/64 % bar 107, beat 1.5; tick 20376
  s1*5/64
  d,1*3/64 % bar 107, beat 2; tick 20400
  s1*5/64
  <d, a,>1*3/32 % bar 107, beat 2.5; tick 20424
  s1*1/32
  d,1*3/64 % bar 107, beat 3; tick 20448
  s1*5/64
  d,1*3/64 % bar 107, beat 3.5; tick 20472
  s1*5/64
  <d, a,>1*3/32 % bar 107, beat 4; tick 20496
  s1*1/32
  d,1*3/64 % bar 107, beat 4.5; tick 20520
  s1*5/64
  c1*3/4 % bar 108, beat 1; tick 20544
  s1*1/4
  c1*3/4 % bar 109, beat 1; tick 20736
  s1*1/4
  c1*3/4 % bar 110, beat 1; tick 20928
  s1*1/4
  % Scarlet Scarf: warm, singing inner harmony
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
  % The call returns: regain the tread
  c,1*5/32 % bar 125, beat 1; tick 23808
  s1*3/32
  g,1*5/32 % bar 125, beat 2; tick 23856
  s1*3/32
  c,1*5/32 % bar 125, beat 3; tick 23904
  s1*3/32
  g,1*5/32 % bar 125, beat 4; tick 23952
  s1*3/32
  bes,,1*5/32 % bar 126, beat 1; tick 24000
  s1*3/32
  g,,1*5/32 % bar 126, beat 2; tick 24048
  s1*3/32
  bes,,1*5/32 % bar 126, beat 3; tick 24096
  s1*3/32
  g,,1*5/32 % bar 126, beat 4; tick 24144
  s1*3/32
  c,1*5/32 % bar 127, beat 1; tick 24192
  s1*3/32
  g,1*5/32 % bar 127, beat 2; tick 24240
  s1*3/32
  c,1*5/32 % bar 127, beat 3; tick 24288
  s1*3/32
  g,1*5/32 % bar 127, beat 4; tick 24336
  s1*3/32
  c,1*5/32 % bar 128, beat 1; tick 24384
  s1*3/32
  g,1*5/32 % bar 128, beat 2; tick 24432
  s1*3/32
  c,1*5/32 % bar 128, beat 3; tick 24480
  s1*3/32
  g,1*5/32 % bar 128, beat 4; tick 24528
  s1*3/32
  aes,,1*5/32 % bar 129, beat 1; tick 24576
  s1*3/32
  ees,1*5/32 % bar 129, beat 2; tick 24624
  s1*3/32
  aes,,1*5/32 % bar 129, beat 3; tick 24672
  s1*3/32
  ees,1*5/32 % bar 129, beat 4; tick 24720
  s1*3/32
  f,,1*5/32 % bar 130, beat 1; tick 24768
  s1*3/32
  c,1*5/32 % bar 130, beat 2; tick 24816
  s1*3/32
  f,,1*5/32 % bar 130, beat 3; tick 24864
  s1*3/32
  c,1*5/32 % bar 130, beat 4; tick 24912
  s1*3/32
  g,,1*5/32 % bar 131, beat 1; tick 24960
  s1*3/32
  c,1*5/32 % bar 131, beat 2; tick 25008
  s1*3/32
  g,,1*5/32 % bar 131, beat 3; tick 25056
  s1*3/32
  c,1*5/32 % bar 131, beat 4; tick 25104
  s1*3/32
  g,,1*5/32 % bar 132, beat 1; tick 25152
  s1*3/32
  c,1*5/32 % bar 132, beat 2; tick 25200
  s1*3/32
  g,,1*5/32 % bar 132, beat 3; tick 25248
  s1*3/32
  c,1*5/32 % bar 132, beat 4; tick 25296
  s1*3/32
  f,1*5/32 % bar 133, beat 1; tick 25344
  s1*3/32
  c1*5/32 % bar 133, beat 2; tick 25392
  s1*3/32
  f,1*5/32 % bar 133, beat 3; tick 25440
  s1*3/32
  c1*5/32 % bar 133, beat 4; tick 25488
  s1*3/32
  f,1*5/32 % bar 134, beat 1; tick 25536
  s1*3/32
  c1*5/32 % bar 134, beat 2; tick 25584
  s1*3/32
  f,1*5/32 % bar 134, beat 3; tick 25632
  s1*3/32
  c1*5/32 % bar 134, beat 4; tick 25680
  s1*3/32
  g,1*5/32 % bar 135, beat 1; tick 25728
  s1*3/32
  c1*5/32 % bar 135, beat 2; tick 25776
  s1*3/32
  g,1*5/32 % bar 135, beat 3; tick 25824
  s1*3/32
  c1*5/32 % bar 135, beat 4; tick 25872
  s1*3/32
  f,1*5/32 % bar 136, beat 1; tick 25920
  s1*3/32
  c1*5/32 % bar 136, beat 2; tick 25968
  s1*3/32
  f,1*5/32 % bar 136, beat 3; tick 26016
  s1*3/32
  c1*5/32 % bar 136, beat 4; tick 26064
  s1*3/32
  f,1*5/32 % bar 137, beat 1; tick 26112
  s1*3/32
  c1*5/32 % bar 137, beat 2; tick 26160
  s1*3/32
  f,1*5/32 % bar 137, beat 3; tick 26208
  s1*3/32
  c1*5/32 % bar 137, beat 4; tick 26256
  s1*3/32
  g,1*5/32 % bar 138, beat 1; tick 26304
  s1*3/32
  d1*5/32 % bar 138, beat 2; tick 26352
  s1*3/32
  g,1*5/32 % bar 138, beat 3; tick 26400
  s1*3/32
  d1*5/32 % bar 138, beat 4; tick 26448
  s1*3/32
  % Transition: light call and response
  g,1*3/16 % bar 139, beat 1; tick 26496
  s1*5/16
  d1*3/16 % bar 139, beat 3; tick 26592
  s1*5/16
  c1*3/16 % bar 140, beat 1; tick 26688
  s1*5/16
  g1*3/16 % bar 140, beat 3; tick 26784
  s1*5/16
  d1*3/16 % bar 141, beat 1; tick 26880
  s1*5/16
  bes,1*3/16 % bar 141, beat 3; tick 26976
  s1*5/16
  c1*3/16 % bar 142, beat 1; tick 27072
  s1*5/16
  g1*3/16 % bar 142, beat 3; tick 27168
  s1*5/16
  c1*3/16 % bar 143, beat 1; tick 27264
  s1*5/16
  f,1*3/16 % bar 143, beat 3; tick 27360
  s1*5/16
  c1*3/16 % bar 144, beat 1; tick 27456
  s1*5/16
  f,1*3/16 % bar 144, beat 3; tick 27552
  s1*5/16
  % Third return: broad hybrid riff, 152 BPM
  g,1*3/32 % bar 145, beat 1; tick 27648
  s1*1/32
  g,1*3/64 % bar 145, beat 1.5; tick 27672
  s1*1/64
  g,1*3/64 % bar 145, beat 1.75; tick 27684
  s1*9/64
  g,1*3/32 % bar 145, beat 2.5; tick 27720
  s1*1/32
  g,1*3/32 % bar 145, beat 3; tick 27744
  s1*1/32
  g,1*3/64 % bar 145, beat 3.5; tick 27768
  s1*1/64
  g,1*3/64 % bar 145, beat 3.75; tick 27780
  s1*9/64
  g,1*3/32 % bar 145, beat 4.5; tick 27816
  s1*1/32
  <c, g,>1*3/32 % bar 146, beat 1; tick 27840
  s1*1/32
  c,1*3/64 % bar 146, beat 1.5; tick 27864
  s1*13/64
  <c, g,>1*3/32 % bar 146, beat 2.5; tick 27912
  s1*1/32
  <c, g,>1*3/32 % bar 146, beat 3; tick 27936
  s1*1/32
  c,1*3/64 % bar 146, beat 3.5; tick 27960
  s1*13/64
  <c, g,>1*3/32 % bar 146, beat 4.5; tick 28008
  s1*1/32
  <c, g,>1*3/32 % bar 147, beat 1; tick 28032
  s1*1/32
  c,1*3/64 % bar 147, beat 1.5; tick 28056
  s1*1/64
  c,1*3/64 % bar 147, beat 1.75; tick 28068
  s1*9/64
  <c, g,>1*3/32 % bar 147, beat 2.5; tick 28104
  s1*1/32
  <c, g,>1*3/32 % bar 147, beat 3; tick 28128
  s1*1/32
  c,1*3/64 % bar 147, beat 3.5; tick 28152
  s1*1/64
  c,1*3/64 % bar 147, beat 3.75; tick 28164
  s1*9/64
  <c, g,>1*3/32 % bar 147, beat 4.5; tick 28200
  s1*1/32
  <c, g,>1*3/32 % bar 148, beat 1; tick 28224
  s1*1/32
  c,1*3/64 % bar 148, beat 1.5; tick 28248
  s1*13/64
  <c, g,>1*3/32 % bar 148, beat 2.5; tick 28296
  s1*1/32
  <c, g,>1*3/32 % bar 148, beat 3; tick 28320
  s1*1/32
  c,1*3/64 % bar 148, beat 3.5; tick 28344
  s1*13/64
  <c, g,>1*3/32 % bar 148, beat 4.5; tick 28392
  s1*1/32
  <g, bes,>1*3/32 % bar 149, beat 1; tick 28416
  s1*1/32
  bes,1*3/64 % bar 149, beat 1.5; tick 28440
  s1*1/64
  bes,1*3/64 % bar 149, beat 1.75; tick 28452
  s1*9/64
  <g, bes,>1*3/32 % bar 149, beat 2.5; tick 28488
  s1*1/32
  <g, bes,>1*3/32 % bar 149, beat 3; tick 28512
  s1*1/32
  bes,1*3/64 % bar 149, beat 3.5; tick 28536
  s1*1/64
  bes,1*3/64 % bar 149, beat 3.75; tick 28548
  s1*9/64
  <g, bes,>1*3/32 % bar 149, beat 4.5; tick 28584
  s1*1/32
  <c, g,>1*3/32 % bar 150, beat 1; tick 28608
  s1*1/32
  c,1*3/64 % bar 150, beat 1.5; tick 28632
  s1*13/64
  <c, g,>1*3/32 % bar 150, beat 2.5; tick 28680
  s1*1/32
  <c, g,>1*3/32 % bar 150, beat 3; tick 28704
  s1*1/32
  c,1*3/64 % bar 150, beat 3.5; tick 28728
  s1*13/64
  <c, g,>1*3/32 % bar 150, beat 4.5; tick 28776
  s1*1/32
  <f, c>1*3/32 % bar 151, beat 1; tick 28800
  s1*1/32
  f,1*3/64 % bar 151, beat 1.5; tick 28824
  s1*1/64
  f,1*3/64 % bar 151, beat 1.75; tick 28836
  s1*9/64
  <f, c>1*3/32 % bar 151, beat 2.5; tick 28872
  s1*1/32
  <f, c>1*3/32 % bar 151, beat 3; tick 28896
  s1*1/32
  f,1*3/64 % bar 151, beat 3.5; tick 28920
  s1*1/64
  f,1*3/64 % bar 151, beat 3.75; tick 28932
  s1*9/64
  <f, c>1*3/32 % bar 151, beat 4.5; tick 28968
  s1*1/32
  <f, c>1*3/32 % bar 152, beat 1; tick 28992
  s1*1/32
  f,1*3/64 % bar 152, beat 1.5; tick 29016
  s1*13/64
  <f, c>1*3/32 % bar 152, beat 2.5; tick 29064
  s1*1/32
  <f, c>1*3/32 % bar 152, beat 3; tick 29088
  s1*1/32
  f,1*3/64 % bar 152, beat 3.5; tick 29112
  s1*13/64
  <f, c>1*3/32 % bar 152, beat 4.5; tick 29160
  s1*1/32
  <g, d>1*3/32 % bar 153, beat 1; tick 29184
  s1*1/32
  g,1*3/64 % bar 153, beat 1.5; tick 29208
  s1*1/64
  g,1*3/64 % bar 153, beat 1.75; tick 29220
  s1*9/64
  <g, d>1*3/32 % bar 153, beat 2.5; tick 29256
  s1*1/32
  <g, d>1*3/32 % bar 153, beat 3; tick 29280
  s1*1/32
  g,1*3/64 % bar 153, beat 3.5; tick 29304
  s1*1/64
  g,1*3/64 % bar 153, beat 3.75; tick 29316
  s1*9/64
  <g, d>1*3/32 % bar 153, beat 4.5; tick 29352
  s1*1/32
  <d, a,>1*3/32 % bar 154, beat 1; tick 29376
  s1*1/32
  d,1*3/64 % bar 154, beat 1.5; tick 29400
  s1*13/64
  <d, a,>1*3/32 % bar 154, beat 2.5; tick 29448
  s1*1/32
  <d, a,>1*3/32 % bar 154, beat 3; tick 29472
  s1*1/32
  d,1*3/64 % bar 154, beat 3.5; tick 29496
  s1*13/64
  <d, a,>1*3/32 % bar 154, beat 4.5; tick 29544
  s1*1/32
  <bes, f>1*3/32 % bar 155, beat 1; tick 29568
  s1*1/32
  bes,1*3/64 % bar 155, beat 1.5; tick 29592
  s1*1/64
  bes,1*3/64 % bar 155, beat 1.75; tick 29604
  s1*9/64
  <bes, f>1*3/32 % bar 155, beat 2.5; tick 29640
  s1*1/32
  <bes, f>1*3/32 % bar 155, beat 3; tick 29664
  s1*1/32
  bes,1*3/64 % bar 155, beat 3.5; tick 29688
  s1*1/64
  bes,1*3/64 % bar 155, beat 3.75; tick 29700
  s1*9/64
  <bes, f>1*3/32 % bar 155, beat 4.5; tick 29736
  s1*1/32
  <c, g,>1*3/32 % bar 156, beat 1; tick 29760
  s1*1/32
  c,1*3/64 % bar 156, beat 1.5; tick 29784
  s1*13/64
  <c, g,>1*3/32 % bar 156, beat 2.5; tick 29832
  s1*1/32
  <c, g,>1*3/32 % bar 156, beat 3; tick 29856
  s1*1/32
  c,1*3/64 % bar 156, beat 3.5; tick 29880
  s1*13/64
  <c, g,>1*3/32 % bar 156, beat 4.5; tick 29928
  s1*1/32
  c1*3/4 % bar 157, beat 1; tick 29952
  s1*1/4
  % Upper melody: full chords, measured tread
  <c, g,>1*3/32 % bar 158, beat 1; tick 30144
  s1*1/32
  c,1*3/64 % bar 158, beat 1.5; tick 30168
  s1*13/64
  <c, g,>1*3/32 % bar 158, beat 2.5; tick 30216
  s1*1/32
  <c, g,>1*3/32 % bar 158, beat 3; tick 30240
  s1*1/32
  c,1*3/64 % bar 158, beat 3.5; tick 30264
  s1*13/64
  <c, g,>1*3/32 % bar 158, beat 4.5; tick 30312
  s1*1/32
  <c, g,>1*3/32 % bar 159, beat 1; tick 30336
  s1*1/32
  c,1*3/64 % bar 159, beat 1.5; tick 30360
  s1*1/64
  c,1*3/64 % bar 159, beat 1.75; tick 30372
  s1*9/64
  <c, g,>1*3/32 % bar 159, beat 2.5; tick 30408
  s1*1/32
  <c, g,>1*3/32 % bar 159, beat 3; tick 30432
  s1*1/32
  c,1*3/64 % bar 159, beat 3.5; tick 30456
  s1*1/64
  c,1*3/64 % bar 159, beat 3.75; tick 30468
  s1*9/64
  <c, g,>1*3/32 % bar 159, beat 4.5; tick 30504
  s1*1/32
  <f, c>1*3/32 % bar 160, beat 1; tick 30528
  s1*1/32
  f,1*3/64 % bar 160, beat 1.5; tick 30552
  s1*13/64
  <f, c>1*3/32 % bar 160, beat 2.5; tick 30600
  s1*1/32
  <f, c>1*3/32 % bar 160, beat 3; tick 30624
  s1*1/32
  f,1*3/64 % bar 160, beat 3.5; tick 30648
  s1*13/64
  <f, c>1*3/32 % bar 160, beat 4.5; tick 30696
  s1*1/32
  <bes, f>1*3/32 % bar 161, beat 1; tick 30720
  s1*1/32
  bes,1*3/64 % bar 161, beat 1.5; tick 30744
  s1*1/64
  bes,1*3/64 % bar 161, beat 1.75; tick 30756
  s1*9/64
  <bes, f>1*3/32 % bar 161, beat 2.5; tick 30792
  s1*1/32
  <bes, f>1*3/32 % bar 161, beat 3; tick 30816
  s1*1/32
  bes,1*3/64 % bar 161, beat 3.5; tick 30840
  s1*1/64
  bes,1*3/64 % bar 161, beat 3.75; tick 30852
  s1*9/64
  <bes, f>1*3/32 % bar 161, beat 4.5; tick 30888
  s1*1/32
  <c, g,>1*3/32 % bar 162, beat 1; tick 30912
  s1*1/32
  c,1*3/64 % bar 162, beat 1.5; tick 30936
  s1*13/64
  <c, g,>1*3/32 % bar 162, beat 2.5; tick 30984
  s1*1/32
  <c, g,>1*3/32 % bar 162, beat 3; tick 31008
  s1*1/32
  c,1*3/64 % bar 162, beat 3.5; tick 31032
  s1*13/64
  <c, g,>1*3/32 % bar 162, beat 4.5; tick 31080
  s1*1/32
  <c, g,>1*3/32 % bar 163, beat 1; tick 31104
  s1*1/32
  c,1*3/64 % bar 163, beat 1.5; tick 31128
  s1*1/64
  c,1*3/64 % bar 163, beat 1.75; tick 31140
  s1*9/64
  <c, g,>1*3/32 % bar 163, beat 2.5; tick 31176
  s1*1/32
  <c, g,>1*3/32 % bar 163, beat 3; tick 31200
  s1*1/32
  c,1*3/64 % bar 163, beat 3.5; tick 31224
  s1*1/64
  c,1*3/64 % bar 163, beat 3.75; tick 31236
  s1*9/64
  <c, g,>1*3/32 % bar 163, beat 4.5; tick 31272
  s1*1/32
  <bes, f>1*3/32 % bar 164, beat 1; tick 31296
  s1*1/32
  bes,1*3/64 % bar 164, beat 1.5; tick 31320
  s1*13/64
  <bes, f>1*3/32 % bar 164, beat 2.5; tick 31368
  s1*1/32
  <bes, f>1*3/32 % bar 164, beat 3; tick 31392
  s1*1/32
  bes,1*3/64 % bar 164, beat 3.5; tick 31416
  s1*13/64
  <bes, f>1*3/32 % bar 164, beat 4.5; tick 31464
  s1*1/32
  <f, c>1*3/32 % bar 165, beat 1; tick 31488
  s1*1/32
  f,1*3/64 % bar 165, beat 1.5; tick 31512
  s1*1/64
  f,1*3/64 % bar 165, beat 1.75; tick 31524
  s1*9/64
  <f, c>1*3/32 % bar 165, beat 2.5; tick 31560
  s1*1/32
  <f, c>1*3/32 % bar 165, beat 3; tick 31584
  s1*1/32
  f,1*3/64 % bar 165, beat 3.5; tick 31608
  s1*1/64
  f,1*3/64 % bar 165, beat 3.75; tick 31620
  s1*9/64
  <f, c>1*3/32 % bar 165, beat 4.5; tick 31656
  s1*1/32
  g,1*3/4 % bar 166, beat 1; tick 31680
  s1*1/4
  g,1*3/4 % bar 167, beat 1; tick 31872
  s1*1/4
  % Hand exchange: reinforced tenor and treble ostinato
  c1*1/8 % bar 168, beat 1; tick 32064
  s1*3/8
  c1*1/8 % bar 168, beat 3; tick 32160
  s1*1/8
  g1*1/8 % bar 168, beat 4; tick 32208
  s1*1/8
  bes,1*1/8 % bar 169, beat 1; tick 32256
  s1*1/8
  g1*1/8 % bar 169, beat 2; tick 32304
  s1*1/8
  bes,1*1/8 % bar 169, beat 3; tick 32352
  s1*1/8
  g,1*1/8 % bar 169, beat 4; tick 32400
  s1*1/8
  c1*1/8 % bar 170, beat 1; tick 32448
  s1*1/8
  g1*1/8 % bar 170, beat 2; tick 32496
  s1*1/8
  c1*1/8 % bar 170, beat 3; tick 32544
  s1*1/8
  g1*1/8 % bar 170, beat 4; tick 32592
  s1*1/8
  aes,1*1/8 % bar 171, beat 1; tick 32640
  s1*1/8
  ees1*1/8 % bar 171, beat 2; tick 32688
  s1*1/8
  aes,1*1/8 % bar 171, beat 3; tick 32736
  s1*1/8
  ees1*1/8 % bar 171, beat 4; tick 32784
  s1*1/8
  f,1*1/8 % bar 172, beat 1; tick 32832
  s1*1/8
  c1*1/8 % bar 172, beat 2; tick 32880
  s1*1/8
  f,1*1/8 % bar 172, beat 3; tick 32928
  s1*1/8
  c1*1/8 % bar 172, beat 4; tick 32976
  s1*1/8
  g,1*1/8 % bar 173, beat 1; tick 33024
  s1*1/8
  c1*1/8 % bar 173, beat 2; tick 33072
  s1*1/8
  g,1*1/8 % bar 173, beat 3; tick 33120
  s1*1/8
  c1*1/8 % bar 173, beat 4; tick 33168
  s1*1/8
  f1*1/8 % bar 174, beat 1; tick 33216
  s1*1/8
  c1*1/8 % bar 174, beat 2; tick 33264
  s1*1/8
  f,1*1/8 % bar 174, beat 3; tick 33312
  s1*1/8
  c1*1/8 % bar 174, beat 4; tick 33360
  s1*1/8
  f,1*1/8 % bar 175, beat 1; tick 33408
  s1*1/8
  c1*1/8 % bar 175, beat 2; tick 33456
  s1*1/8
  f1*1/8 % bar 175, beat 3; tick 33504
  s1*1/8
  c'1*1/8 % bar 175, beat 4; tick 33552
  s1*1/8
  g,1*1/8 % bar 176, beat 1; tick 33600
  s1*1/8
  c1*1/8 % bar 176, beat 2; tick 33648
  s1*1/8
  g,1*1/8 % bar 176, beat 3; tick 33696
  s1*3/8
  f,1*1/8 % bar 177, beat 1; tick 33792
  s1*1/8
  c1*1/8 % bar 177, beat 2; tick 33840
  s1*1/8
  f,1*1/8 % bar 177, beat 3; tick 33888
  s1*1/8
  c1*1/8 % bar 177, beat 4; tick 33936
  s1*1/8
  f,1*1/8 % bar 178, beat 1; tick 33984
  s1*1/8
  c1*1/8 % bar 178, beat 2; tick 34032
  s1*1/8
  f1*1/8 % bar 178, beat 3; tick 34080
  s1*1/8
  c'1*1/8 % bar 178, beat 4; tick 34128
  s1*1/8
  g,1*1/8 % bar 179, beat 1; tick 34176
  s1*1/8
  d1*1/8 % bar 179, beat 2; tick 34224
  s1*1/8
  g,1*1/8 % bar 179, beat 3; tick 34272
  s1*1/8
  d1*1/8 % bar 179, beat 4; tick 34320
  s1*1/8
  % Final statement: heavy riff with broad singing chords
  <c, g,>1*3/32 % bar 180, beat 1; tick 34368
  s1*1/32
  c,1*3/64 % bar 180, beat 1.5; tick 34392
  s1*1/64
  c,1*3/64 % bar 180, beat 1.75; tick 34404
  s1*9/64
  <c, g,>1*3/32 % bar 180, beat 2.5; tick 34440
  s1*1/32
  <c, g,>1*3/32 % bar 180, beat 3; tick 34464
  s1*1/32
  c,1*3/64 % bar 180, beat 3.5; tick 34488
  s1*1/64
  c,1*3/64 % bar 180, beat 3.75; tick 34500
  s1*9/64
  <c, g,>1*3/32 % bar 180, beat 4.5; tick 34536
  s1*1/32
  <c, g,>1*3/32 % bar 181, beat 1; tick 34560
  s1*1/32
  c,1*3/64 % bar 181, beat 1.5; tick 34584
  s1*1/64
  c,1*3/64 % bar 181, beat 1.75; tick 34596
  s1*9/64
  <c, g,>1*3/32 % bar 181, beat 2.5; tick 34632
  s1*1/32
  <c, g,>1*3/32 % bar 181, beat 3; tick 34656
  s1*1/32
  c,1*3/64 % bar 181, beat 3.5; tick 34680
  s1*1/64
  c,1*3/64 % bar 181, beat 3.75; tick 34692
  s1*9/64
  <c, g,>1*3/32 % bar 181, beat 4.5; tick 34728
  s1*1/32
  <f, c>1*3/32 % bar 182, beat 1; tick 34752
  s1*1/32
  f,1*3/64 % bar 182, beat 1.5; tick 34776
  s1*1/64
  f,1*3/64 % bar 182, beat 1.75; tick 34788
  s1*9/64
  <f, c>1*3/32 % bar 182, beat 2.5; tick 34824
  s1*1/32
  <f, c>1*3/32 % bar 182, beat 3; tick 34848
  s1*1/32
  f,1*3/64 % bar 182, beat 3.5; tick 34872
  s1*1/64
  f,1*3/64 % bar 182, beat 3.75; tick 34884
  s1*9/64
  <f, c>1*3/32 % bar 182, beat 4.5; tick 34920
  s1*1/32
  <bes, f>1*3/32 % bar 183, beat 1; tick 34944
  s1*1/32
  bes,1*3/64 % bar 183, beat 1.5; tick 34968
  s1*1/64
  bes,1*3/64 % bar 183, beat 1.75; tick 34980
  s1*9/64
  <bes, f>1*3/32 % bar 183, beat 2.5; tick 35016
  s1*1/32
  <bes, f>1*3/32 % bar 183, beat 3; tick 35040
  s1*1/32
  bes,1*3/64 % bar 183, beat 3.5; tick 35064
  s1*1/64
  bes,1*3/64 % bar 183, beat 3.75; tick 35076
  s1*9/64
  <bes, f>1*3/32 % bar 183, beat 4.5; tick 35112
  s1*1/32
  <c, g,>1*3/32 % bar 184, beat 1; tick 35136
  s1*1/32
  c,1*3/64 % bar 184, beat 1.5; tick 35160
  s1*1/64
  c,1*3/64 % bar 184, beat 1.75; tick 35172
  s1*9/64
  <c, g,>1*3/32 % bar 184, beat 2.5; tick 35208
  s1*1/32
  <ees, bes,>1*3/32 % bar 184, beat 3; tick 35232
  s1*1/32
  ees,1*3/64 % bar 184, beat 3.5; tick 35256
  s1*1/64
  ees,1*3/64 % bar 184, beat 3.75; tick 35268
  s1*9/64
  <ees, bes,>1*3/32 % bar 184, beat 4.5; tick 35304
  s1*1/32
  <d, f,>1*3/32 % bar 185, beat 1; tick 35328
  s1*1/32
  d,1*3/64 % bar 185, beat 1.5; tick 35352
  s1*1/64
  d,1*3/64 % bar 185, beat 1.75; tick 35364
  s1*9/64
  <d, f,>1*3/32 % bar 185, beat 2.5; tick 35400
  s1*1/32
  <d, f,>1*3/32 % bar 185, beat 3; tick 35424
  s1*1/32
  d,1*3/64 % bar 185, beat 3.5; tick 35448
  s1*1/64
  d,1*3/64 % bar 185, beat 3.75; tick 35460
  s1*9/64
  <d, f,>1*3/32 % bar 185, beat 4.5; tick 35496
  s1*1/32
  <ees, bes,>1*3/32 % bar 186, beat 1; tick 35520
  s1*1/32
  ees,1*3/64 % bar 186, beat 1.5; tick 35544
  s1*1/64
  ees,1*3/64 % bar 186, beat 1.75; tick 35556
  s1*9/64
  <ees, bes,>1*3/32 % bar 186, beat 2.5; tick 35592
  s1*1/32
  <aes, ees>1*3/32 % bar 186, beat 3; tick 35616
  s1*1/32
  aes,1*3/64 % bar 186, beat 3.5; tick 35640
  s1*1/64
  aes,1*3/64 % bar 186, beat 3.75; tick 35652
  s1*9/64
  <aes, ees>1*3/32 % bar 186, beat 4.5; tick 35688
  s1*1/32
  <g, d>1*3/32 % bar 187, beat 1; tick 35712
  s1*1/32
  g,1*3/64 % bar 187, beat 1.5; tick 35736
  s1*1/64
  g,1*3/64 % bar 187, beat 1.75; tick 35748
  s1*9/64
  <g, d>1*3/32 % bar 187, beat 2.5; tick 35784
  s1*1/32
  <g, d>1*3/32 % bar 187, beat 3; tick 35808
  s1*1/32
  g,1*3/64 % bar 187, beat 3.5; tick 35832
  s1*1/64
  g,1*3/64 % bar 187, beat 3.75; tick 35844
  s1*9/64
  <g, d>1*3/32 % bar 187, beat 4.5; tick 35880
  s1*1/32
  % Final crest: strongest pulse
  <c, g,>1*3/32 % bar 188, beat 1; tick 35904
  s1*3/32
  c,1*3/64 % bar 188, beat 1.75; tick 35940
  s1*9/64
  <c, g,>1*3/32 % bar 188, beat 2.5; tick 35976
  s1*1/32
  <c, g,>1*3/32 % bar 188, beat 3; tick 36000
  s1*3/32
  c,1*3/64 % bar 188, beat 3.75; tick 36036
  s1*9/64
  <c, g,>1*3/32 % bar 188, beat 4.5; tick 36072
  s1*1/32
  <c, g,>1*3/32 % bar 189, beat 1; tick 36096
  s1*3/32
  c,1*3/64 % bar 189, beat 1.75; tick 36132
  s1*9/64
  <c, g,>1*3/32 % bar 189, beat 2.5; tick 36168
  s1*1/32
  <c, g,>1*3/32 % bar 189, beat 3; tick 36192
  s1*3/32
  c,1*3/64 % bar 189, beat 3.75; tick 36228
  s1*9/64
  <c, g,>1*3/32 % bar 189, beat 4.5; tick 36264
  s1*1/32
  <ees, ees>1*3/32 % bar 190, beat 1; tick 36288
  s1*3/32
  ees,1*3/64 % bar 190, beat 1.75; tick 36324
  s1*9/64
  <ees, ees>1*3/32 % bar 190, beat 2.5; tick 36360
  s1*1/32
  <ees, ees>1*3/32 % bar 190, beat 3; tick 36384
  s1*3/32
  ees,1*3/64 % bar 190, beat 3.75; tick 36420
  s1*9/64
  <ees, ees>1*3/32 % bar 190, beat 4.5; tick 36456
  s1*1/32
  d,1*3/4 % bar 191, beat 1; tick 36480
  s1*1/4
  c1*3/4 % bar 192, beat 1; tick 36672
  s1*1/4
  c1*3/4 % bar 193, beat 1; tick 36864
  s1*1/4
  % Coda: receding warmth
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
  % Morendo
  c1*2/1 % bar 201, beat 1; tick 38400
}

staffEvoiceA = \absolute {
  s1*1/8
  g'1*3/32 % bar 1, beat 1.5; tick 24
  s1*1/32
  d''1*3/32 % bar 1, beat 2; tick 48
  s1*1/32
  ees''1*3/32 % bar 1, beat 2.5; tick 72
  s1*9/32
  d''1*3/32 % bar 1, beat 4; tick 144
  s1*1/32
  ees''1*3/32 % bar 1, beat 4.5; tick 168
  s1*13/32
  ees''1*3/32 % bar 2, beat 2.5; tick 264
  s1*5/32
  g'1*3/32 % bar 2, beat 3.5; tick 312
  s1*1/32
  c''1*3/32 % bar 2, beat 4; tick 336
  s1*1/32
  ees''1*3/32 % bar 2, beat 4.5; tick 360
  s1*5/32
  g'1*3/32 % bar 3, beat 1.5; tick 408
  s1*13/32
  g'1*3/32 % bar 3, beat 3.5; tick 504
  s1*1/32
  c''1*3/32 % bar 3, beat 4; tick 528
  s1*1/32
  ees''1*3/32 % bar 3, beat 4.5; tick 552
  s1*9/32
  d''1*3/32 % bar 4, beat 2; tick 624
  s1*1/32
  ees''1*3/32 % bar 4, beat 2.5; tick 648
  s1*5/32
  g'1*3/32 % bar 4, beat 3.5; tick 696
  s1*1/32
  d''1*3/32 % bar 4, beat 4; tick 720
  s1*1/32
  ees''1*3/32 % bar 4, beat 4.5; tick 744
  s1*9/32
  c''1*3/32 % bar 5, beat 2; tick 816
  s1*1/32
  ees''1*3/32 % bar 5, beat 2.5; tick 840
  s1*13/32
  ees''1*3/32 % bar 5, beat 4.5; tick 936
  s1*5/32
  g'1*3/32 % bar 6, beat 1.5; tick 984
  s1*13/32
  g'1*3/32 % bar 6, beat 3.5; tick 1080
  s1*1/32
  c''1*3/32 % bar 6, beat 4; tick 1104
  s1*1/32
  ees''1*3/32 % bar 6, beat 4.5; tick 1128
  s1*13/32
  ees''1*3/32 % bar 7, beat 2.5; tick 1224
  s1*5/32
  g'1*3/32 % bar 7, beat 3.5; tick 1272
  s1*1/32
  c''1*3/32 % bar 7, beat 4; tick 1296
  s1*1/32
  ees''1*3/32 % bar 7, beat 4.5; tick 1320
  s1*5/32
  f'1*3/32 % bar 8, beat 1.5; tick 1368
  s1*1/32
  aes'1*3/32 % bar 8, beat 2; tick 1392
  s1*1/32
  c''1*3/32 % bar 8, beat 2.5; tick 1416
  s1*5/32
  f'1*3/32 % bar 8, beat 3.5; tick 1464
  s1*1/32
  aes'1*3/32 % bar 8, beat 4; tick 1488
  s1*1/32
  c''1*3/32 % bar 8, beat 4.5; tick 1512
  s1*5/32
  aes'1*3/32 % bar 9, beat 1.5; tick 1560
  s1*5/32
  ees''1*3/32 % bar 9, beat 2.5; tick 1608
  s1*5/32
  aes'1*3/32 % bar 9, beat 3.5; tick 1656
  s1*1/32
  c''1*3/32 % bar 9, beat 4; tick 1680
  s1*1/32
  ees''1*3/32 % bar 9, beat 4.5; tick 1704
  s1*5/32
  g'1*3/32 % bar 10, beat 1.5; tick 1752
  s1*1/32
  c''1*3/32 % bar 10, beat 2; tick 1776
  s1*1/32
  ees''1*3/32 % bar 10, beat 2.5; tick 1800
  s1*5/32
  g'1*3/32 % bar 10, beat 3.5; tick 1848
  s1*1/32
  c''1*3/32 % bar 10, beat 4; tick 1872
  s1*1/32
  ees''1*3/32 % bar 10, beat 4.5; tick 1896
  s1*5/32
  f'1*3/32 % bar 11, beat 1.5; tick 1944
  s1*13/32
  f'1*3/32 % bar 11, beat 3.5; tick 2040
  s1*1/32
  b'1*3/32 % bar 11, beat 4; tick 2064
  s1*17/32
  ees''1*3/32 % bar 12, beat 2.5; tick 2184
  s1*5/32
  g'1*3/32 % bar 12, beat 3.5; tick 2232
  s1*5/32
  ees''1*3/32 % bar 12, beat 4.5; tick 2280
  s1*9/32
  d''1*3/32 % bar 13, beat 2; tick 2352
  s1*1/32
  ees''1*3/32 % bar 13, beat 2.5; tick 2376
  s1*5/32
  g'1*3/32 % bar 13, beat 3.5; tick 2424
  s1*1/32
  d''1*3/32 % bar 13, beat 4; tick 2448
  s1*1/32
  ees''1*3/32 % bar 13, beat 4.5; tick 2472
  s1*13/32
  d''1*3/32 % bar 14, beat 2.5; tick 2568
  s1*5/32
  aes'1*3/32 % bar 14, beat 3.5; tick 2616
  s1*1/32
  c''1*3/32 % bar 14, beat 4; tick 2640
  s1*1/32
  d''1*3/32 % bar 14, beat 4.5; tick 2664
  s1*5/32
  f'1*3/32 % bar 15, beat 1.5; tick 2712
  s1*1/32
  b'1*3/32 % bar 15, beat 2; tick 2736
  s1*1/32
  d''1*3/32 % bar 15, beat 2.5; tick 2760
  s1*5/32
  f'1*3/32 % bar 15, beat 3.5; tick 2808
  s1*1/32
  b'1*3/32 % bar 15, beat 4; tick 2832
  s1*1/32
  d''1*3/32 % bar 15, beat 4.5; tick 2856
  s1*677/32
  g1*1/16 % bar 37, beat 1.5; tick 6936
  s1*3/16
  c'1*1/16 % bar 37, beat 2.5; tick 6984
  s1*3/16
  g1*1/16 % bar 37, beat 3.5; tick 7032
  s1*3/16
  ees'1*1/16 % bar 37, beat 4.5; tick 7080
  s1*3/16
  g1*1/16 % bar 38, beat 1.5; tick 7128
  s1*3/16
  c'1*1/16 % bar 38, beat 2.5; tick 7176
  s1*3/16
  g1*1/16 % bar 38, beat 3.5; tick 7224
  s1*7/16
  g1*1/16 % bar 39, beat 1.5; tick 7320
  s1*3/16
  c'1*1/16 % bar 39, beat 2.5; tick 7368
  s1*3/16
  g1*1/16 % bar 39, beat 3.5; tick 7416
  s1*3/16
  ees'1*1/16 % bar 39, beat 4.5; tick 7464
  s1*3/16
  g1*1/16 % bar 40, beat 1.5; tick 7512
  s1*3/16
  c'1*1/16 % bar 40, beat 2.5; tick 7560
  s1*3/16
  g1*1/16 % bar 40, beat 3.5; tick 7608
  s1*3/16
  ees'1*1/16 % bar 40, beat 4.5; tick 7656
  s1*3/16
  aes1*1/16 % bar 41, beat 1.5; tick 7704
  s1*3/16
  c'1*1/16 % bar 41, beat 2.5; tick 7752
  s1*3/16
  aes1*1/16 % bar 41, beat 3.5; tick 7800
  s1*7/16
  g1*1/16 % bar 42, beat 1.5; tick 7896
  s1*3/16
  c'1*1/16 % bar 42, beat 2.5; tick 7944
  s1*3/16
  g1*1/16 % bar 42, beat 3.5; tick 7992
  s1*3/16
  ees'1*1/16 % bar 42, beat 4.5; tick 8040
  s1*3/16
  f1*1/16 % bar 43, beat 1.5; tick 8088
  s1*7/16
  f1*1/16 % bar 43, beat 3.5; tick 8184
  s1*3/16
  c'1*1/16 % bar 43, beat 4.5; tick 8232
  s1*3/16
  aes1*1/16 % bar 44, beat 1.5; tick 8280
  s1*7/16
  aes1*1/16 % bar 44, beat 3.5; tick 8376
  s1*3/16
  ees'1*1/16 % bar 44, beat 4.5; tick 8424
  s1*3/16
  g1*1/16 % bar 45, beat 1.5; tick 8472
  s1*3/16
  c'1*1/16 % bar 45, beat 2.5; tick 8520
  s1*3/16
  g1*1/16 % bar 45, beat 3.5; tick 8568
  s1*11/16
  c'1*1/16 % bar 46, beat 2.5; tick 8712
  s1*3/16
  aes1*1/16 % bar 46, beat 3.5; tick 8760
  s1*7/16
  f1*1/16 % bar 47, beat 1.5; tick 8856
  s1*3/16
  aes1*1/16 % bar 47, beat 2.5; tick 8904
  s1*3/16
  f1*1/16 % bar 47, beat 3.5; tick 8952
  s1*3/16
  c'1*1/16 % bar 47, beat 4.5; tick 9000
  s1*3/16
  f1*1/16 % bar 48, beat 1.5; tick 9048
  s1*3/16
  b1*1/16 % bar 48, beat 2.5; tick 9096
  s1*3/16
  f1*1/16 % bar 48, beat 3.5; tick 9144
  s1*3/16
  d'1*1/16 % bar 48, beat 4.5; tick 9192
  s1*563/16
  g1*1/16 % bar 84, beat 1.5; tick 15960
  s1*3/16
  c'1*1/16 % bar 84, beat 2.5; tick 16008
  s1*3/16
  g1*1/16 % bar 84, beat 3.5; tick 16056
  s1*3/16
  ees'1*1/16 % bar 84, beat 4.5; tick 16104
  s1*3/16
  g1*1/16 % bar 85, beat 1.5; tick 16152
  s1*3/16
  c'1*1/16 % bar 85, beat 2.5; tick 16200
  s1*3/16
  g1*1/16 % bar 85, beat 3.5; tick 16248
  s1*7/16
  g1*1/16 % bar 86, beat 1.5; tick 16344
  s1*3/16
  c'1*1/16 % bar 86, beat 2.5; tick 16392
  s1*3/16
  g1*1/16 % bar 86, beat 3.5; tick 16440
  s1*3/16
  ees'1*1/16 % bar 86, beat 4.5; tick 16488
  s1*3/16
  g1*1/16 % bar 87, beat 1.5; tick 16536
  s1*3/16
  c'1*1/16 % bar 87, beat 2.5; tick 16584
  s1*3/16
  g1*1/16 % bar 87, beat 3.5; tick 16632
  s1*3/16
  ees'1*1/16 % bar 87, beat 4.5; tick 16680
  s1*3/16
  aes1*1/16 % bar 88, beat 1.5; tick 16728
  s1*3/16
  c'1*1/16 % bar 88, beat 2.5; tick 16776
  s1*3/16
  aes1*1/16 % bar 88, beat 3.5; tick 16824
  s1*7/16
  g1*1/16 % bar 89, beat 1.5; tick 16920
  s1*3/16
  c'1*1/16 % bar 89, beat 2.5; tick 16968
  s1*3/16
  g1*1/16 % bar 89, beat 3.5; tick 17016
  s1*3/16
  ees'1*1/16 % bar 89, beat 4.5; tick 17064
  s1*3/16
  f1*1/16 % bar 90, beat 1.5; tick 17112
  s1*3/16
  aes1*1/16 % bar 90, beat 2.5; tick 17160
  s1*3/16
  f1*1/16 % bar 90, beat 3.5; tick 17208
  s1*3/16
  c'1*1/16 % bar 90, beat 4.5; tick 17256
  s1*3/16
  aes1*1/16 % bar 91, beat 1.5; tick 17304
  s1*3/16
  c'1*1/16 % bar 91, beat 2.5; tick 17352
  s1*3/16
  aes1*1/16 % bar 91, beat 3.5; tick 17400
  s1*3/16
  ees'1*1/16 % bar 91, beat 4.5; tick 17448
  s1*3/16
  g1*1/16 % bar 92, beat 1.5; tick 17496
  s1*3/16
  c'1*1/16 % bar 92, beat 2.5; tick 17544
  s1*3/16
  g1*1/16 % bar 92, beat 3.5; tick 17592
  s1*7/16
  aes1*1/16 % bar 93, beat 1.5; tick 17688
  s1*3/16
  c'1*1/16 % bar 93, beat 2.5; tick 17736
  s1*3/16
  aes1*1/16 % bar 93, beat 3.5; tick 17784
  s1*3/16
  d'1*1/16 % bar 93, beat 4.5; tick 17832
  s1*3/16
  f1*1/16 % bar 94, beat 1.5; tick 17880
  s1*3/16
  aes1*1/16 % bar 94, beat 2.5; tick 17928
  s1*3/16
  f1*1/16 % bar 94, beat 3.5; tick 17976
  s1*3/16
  c'1*1/16 % bar 94, beat 4.5; tick 18024
  s1*3/16
  f1*1/16 % bar 95, beat 1.5; tick 18072
  s1*3/16
  b1*1/16 % bar 95, beat 2.5; tick 18120
  s1*3/16
  f1*1/16 % bar 95, beat 3.5; tick 18168
  s1*3/16
  d'1*1/16 % bar 95, beat 4.5; tick 18216
  s1*249/16
  ees'1*7/32 % bar 111, beat 3; tick 21216
  s1*1/32
  c'1*7/32 % bar 111, beat 4; tick 21264
  s1*9/32
  d'1*7/32 % bar 112, beat 2; tick 21360
  s1*1/32
  ees'1*7/32 % bar 112, beat 3; tick 21408
  s1*1/32
  d'1*7/32 % bar 112, beat 4; tick 21456
  s1*17/32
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
  s1*9/32
  c'1*7/32 % bar 116, beat 4; tick 22224
  s1*9/32
  c'1*7/32 % bar 117, beat 2; tick 22320
  s1*9/32
  c'1*7/32 % bar 117, beat 4; tick 22416
  s1*17/32
  ees'1*7/32 % bar 118, beat 3; tick 22560
  s1*17/32
  c'1*7/32 % bar 119, beat 2; tick 22704
  s1*9/32
  c'1*7/32 % bar 119, beat 4; tick 22800
  s1*9/32
  c'1*7/32 % bar 120, beat 2; tick 22896
  s1*1/32
  ees'1*7/32 % bar 120, beat 3; tick 22944
  s1*49/32
  c'1*7/32 % bar 122, beat 2; tick 23280
  s1*1/32
  ees'1*7/32 % bar 122, beat 3; tick 23328
  s1*17/32
  d'1*7/32 % bar 123, beat 2; tick 23472
  s1*1/32
  ees'1*7/32 % bar 123, beat 3; tick 23520
  s1*1/32
  d'1*7/32 % bar 123, beat 4; tick 23568
  s1*17/32
  d'1*7/32 % bar 124, beat 3; tick 23712
  s1*1/32
  b1*7/32 % bar 124, beat 4; tick 23760
  s1*449/32
  % Transition: light call and response
  g'1*3/32 % bar 139, beat 1; tick 26496
  s1*1/32
  c''1*3/32 % bar 139, beat 1.5; tick 26520
  s1*1/32
  ees''1*3/32 % bar 139, beat 2; tick 26544
  s1*1/32
  c''1*3/32 % bar 139, beat 2.5; tick 26568
  s1*1/32
  ges'1*3/32 % bar 139, beat 3; tick 26592
  s1*1/32
  c''1*3/32 % bar 139, beat 3.5; tick 26616
  s1*1/32
  ees''1*3/32 % bar 139, beat 4; tick 26640
  s1*1/32
  c''1*3/32 % bar 139, beat 4.5; tick 26664
  s1*1/32
  g'1*3/32 % bar 140, beat 1; tick 26688
  s1*1/32
  c''1*3/32 % bar 140, beat 1.5; tick 26712
  s1*1/32
  ees''1*3/32 % bar 140, beat 2; tick 26736
  s1*1/32
  c''1*3/32 % bar 140, beat 2.5; tick 26760
  s1*1/32
  g''1*3/32 % bar 140, beat 3; tick 26784
  s1*1/32
  c''1*3/32 % bar 140, beat 3.5; tick 26808
  s1*1/32
  d''1*3/32 % bar 140, beat 4; tick 26832
  s1*1/32
  c''1*3/32 % bar 140, beat 4.5; tick 26856
  s1*1/32
  g'1*3/32 % bar 141, beat 1; tick 26880
  s1*1/32
  c''1*3/32 % bar 141, beat 1.5; tick 26904
  s1*1/32
  ees''1*3/32 % bar 141, beat 2; tick 26928
  s1*1/32
  c''1*3/32 % bar 141, beat 2.5; tick 26952
  s1*1/32
  bes'1*3/32 % bar 141, beat 3; tick 26976
  s1*1/32
  ees''1*3/32 % bar 141, beat 3.5; tick 27000
  s1*1/32
  g''1*3/32 % bar 141, beat 4; tick 27024
  s1*1/32
  ees''1*3/32 % bar 141, beat 4.5; tick 27048
  s1*1/32
  g'1*3/32 % bar 142, beat 1; tick 27072
  s1*1/32
  d''1*3/32 % bar 142, beat 1.5; tick 27096
  s1*1/32
  g''1*3/32 % bar 142, beat 2; tick 27120
  s1*1/32
  ees''1*3/32 % bar 142, beat 2.5; tick 27144
  s1*1/32
  c''1*3/32 % bar 142, beat 3; tick 27168
  s1*1/32
  bes'1*3/32 % bar 142, beat 3.5; tick 27192
  s1*1/32
  ees''1*3/32 % bar 142, beat 4; tick 27216
  s1*1/32
  c''1*3/32 % bar 142, beat 4.5; tick 27240
  s1*1/32
  c''1*1/32 % bar 143, beat 1; tick 27264
  s1*1/32
  ees''1*1/32 % bar 143, beat 1.25; tick 27276
  s1*1/32
  g''1*1/32 % bar 143, beat 1.5; tick 27288
  s1*1/32
  c'''1*1/32 % bar 143, beat 1.75; tick 27300
  s1*1/32
  ees'''1*1/32 % bar 143, beat 2; tick 27312
  s1*1/32
  c'''1*1/32 % bar 143, beat 2.25; tick 27324
  s1*1/32
  g''1*1/32 % bar 143, beat 2.5; tick 27336
  s1*1/32
  ees''1*1/32 % bar 143, beat 2.75; tick 27348
  s1*1/32
  f'1*1/32 % bar 143, beat 3; tick 27360
  s1*1/32
  aes'1*1/32 % bar 143, beat 3.25; tick 27372
  s1*1/32
  c''1*1/32 % bar 143, beat 3.5; tick 27384
  s1*1/32
  f''1*1/32 % bar 143, beat 3.75; tick 27396
  s1*1/32
  aes''1*1/32 % bar 143, beat 4; tick 27408
  s1*1/32
  f''1*1/32 % bar 143, beat 4.25; tick 27420
  s1*1/32
  c''1*1/32 % bar 143, beat 4.5; tick 27432
  s1*1/32
  aes'1*1/32 % bar 143, beat 4.75; tick 27444
  s1*1/32
  c'1*1/32 % bar 144, beat 1; tick 27456
  s1*1/32
  ees'1*1/32 % bar 144, beat 1.25; tick 27468
  s1*1/32
  g'1*1/32 % bar 144, beat 1.5; tick 27480
  s1*1/32
  c''1*1/32 % bar 144, beat 1.75; tick 27492
  s1*1/32
  ees''1*1/32 % bar 144, beat 2; tick 27504
  s1*1/32
  c''1*1/32 % bar 144, beat 2.25; tick 27516
  s1*1/32
  g'1*1/32 % bar 144, beat 2.5; tick 27528
  s1*1/32
  ees'1*1/32 % bar 144, beat 2.75; tick 27540
  s1*1/32
  f1*1/32 % bar 144, beat 3; tick 27552
  s1*1/32
  aes1*1/32 % bar 144, beat 3.25; tick 27564
  s1*1/32
  c'1*1/32 % bar 144, beat 3.5; tick 27576
  s1*1/32
  f'1*1/32 % bar 144, beat 3.75; tick 27588
  s1*1/32
  aes'1*1/32 % bar 144, beat 4; tick 27600
  s1*1/32
  f'1*1/32 % bar 144, beat 4.25; tick 27612
  s1*1/32
  c'1*1/32 % bar 144, beat 4.5; tick 27624
  s1*1/32
  aes1*1/32 % bar 144, beat 4.75; tick 27636
  s1*73/32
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
  s1*73/32
  c'''1*3/32 % bar 150, beat 2; tick 28656
  s1*5/32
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
  s1*25/32
  aes''1*3/32 % bar 151, beat 4; tick 28944
  s1*5/32
  aes''1*3/32 % bar 152, beat 1; tick 28992
  s1*1/32
  g''1*1/32 % bar 152, beat 1.5; tick 29016
  s1*35/32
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
  s1*121/32
  ees'1*1/32 % bar 157, beat 4; tick 30096
  s1*1/32
  g'1*1/32 % bar 157, beat 4.25; tick 30108
  s1*1/32
  c''1*1/32 % bar 157, beat 4.5; tick 30120
  s1*1/32
  g''1*1/32 % bar 157, beat 4.75; tick 30132
  s1*57/32
  c'''1*3/32 % bar 159, beat 4; tick 30480
  s1*1/32
  c'''1*3/32 % bar 159, beat 4.5; tick 30504
  s1*121/32
  c'''1*3/32 % bar 163, beat 4; tick 31248
  s1*1/32
  ees'''1*3/32 % bar 163, beat 4.5; tick 31272
  s1*129/32
  % Hand exchange: reinforced tenor and treble ostinato
  c''1*3/32 % bar 168, beat 1; tick 32064
  s1*1/32
  g''1*3/32 % bar 168, beat 1.5; tick 32088
  s1*1/32
  c''1*3/32 % bar 168, beat 2; tick 32112
  s1*1/32
  g''1*3/32 % bar 168, beat 2.5; tick 32136
  s1*5/32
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
  s1*9/32
  g''1*3/32 % bar 169, beat 3.5; tick 32376
  s1*1/32
  f'1*3/32 % bar 169, beat 4; tick 32400
  s1*5/32
  g''1*3/32 % bar 170, beat 1; tick 32448
  s1*9/32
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
  s1*5/32
  c'''1*3/32 % bar 171, beat 3.5; tick 32760
  s1*1/32
  bes''1*3/32 % bar 171, beat 4; tick 32784
  s1*1/32
  c''1*3/32 % bar 171, beat 4.5; tick 32808
  s1*1/32
  g''1*3/32 % bar 172, beat 1; tick 32832
  s1*1/32
  f''1*3/32 % bar 172, beat 1.5; tick 32856
  s1*5/32
  bes'1*3/32 % bar 172, beat 2.5; tick 32904
  s1*5/32
  c''1*3/32 % bar 172, beat 3.5; tick 32952
  s1*5/32
  f''1*3/32 % bar 172, beat 4.5; tick 33000
  s1*13/32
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
  s1*5/32
  ees''1*3/32 % bar 174, beat 2.5; tick 33288
  s1*13/32
  aes''1*3/32 % bar 174, beat 4.5; tick 33384
  s1*1/32
  f''1*3/32 % bar 175, beat 1; tick 33408
  s1*1/32
  ees''1*3/32 % bar 175, beat 1.5; tick 33432
  s1*5/32
  d''1*3/32 % bar 175, beat 2.5; tick 33480
  s1*1/32
  aes''1*3/32 % bar 175, beat 3; tick 33504
  s1*1/32
  d''1*3/32 % bar 175, beat 3.5; tick 33528
  s1*1/32
  c'''1*3/32 % bar 175, beat 4; tick 33552
  s1*1/32
  f''1*3/32 % bar 175, beat 4.5; tick 33576
  s1*5/32
  f''1*3/32 % bar 176, beat 1.5; tick 33624
  s1*5/32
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
  s1*5/32
  ees''1*3/32 % bar 177, beat 1.5; tick 33816
  s1*5/32
  d''1*3/32 % bar 177, beat 2.5; tick 33864
  s1*5/32
  f''1*3/32 % bar 177, beat 3.5; tick 33912
  s1*5/32
  d''1*3/32 % bar 177, beat 4.5; tick 33960
  s1*13/32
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
}

\score {
  <<
    \new StaffGroup \with { instrumentName = "Cantabile" } << \new Staff = "staff0_0" \with { midiInstrument = "acoustic grand" } << { \time 4/4 \staffAvoiceA } { \tempoMap } >> \new Staff = "staff0_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffAvoiceB } >>
    \new StaffGroup \with { instrumentName = "Melody harmony" } << \new Staff = "staff1_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffBvoiceA } >>
    \new StaffGroup \with { instrumentName = "Inner voice" } << \new Staff = "staff2_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffCvoiceA } \new Staff = "staff2_1" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffCvoiceB } \new Staff = "staff2_2" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffCvoiceC } >>
    \new StaffGroup \with { instrumentName = "Bass" } << \new Staff = "staff3_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffDvoiceA } >>
    \new StaffGroup \with { instrumentName = "Filigree" } << \new Staff = "staff4_0" \with { midiInstrument = "acoustic grand" } { \time 4/4 \staffEvoiceA } >>
  >>
  \midi { \context { \Score midiChannelMapping = #'staff } }
}
