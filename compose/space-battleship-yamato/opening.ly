\version "2.26.0"
\language "nederlands"
\include "articulate.ly"

% Concert reduction of media/reference.wav (2199 TV opening, TWpam4WgB9w).
% Source SHA256 edd2c4b1a0809123b976e3c81e71de94a256d7c2af6c79a4cf1fb14562f26bef
% The edited theme sounds an octave below treble notation. Keep the singer's
% syllables and tempo. Use the instrumental readings for the pitches marked
% below. Intro voicings under the sound effects are approximate.
\header {
  title = "Space Battleship Yamato"
  subtitle = "Star Blazers 2199  •  TV opening  /  Concert score"
  composer = "Hiroshi Miyagawa"
  poet = "Wordless vocal"
  tagline = ##f
}
#(set-global-staff-size 12.75)
\paper {
  #(set-paper-size "a4")
  top-margin = 12\mm
  bottom-margin = 12\mm
  left-margin = 14\mm
  right-margin = 13\mm
  system-system-spacing.basic-distance = #15
  ragged-last-bottom = ##t
}

% The recording has 530 ms of lead-in. Keep this in MIDI only. The tempo
% argument is the elapsed time in milliseconds from one barline to the next.
leadIn = \tag #'play { s4 }
spanMs =
#(define-music-function (ms) (integer?)
   #{
     \set Score.tempoWholesPerMinute = #(/ 60000 ms)
     s1
   #})

clockTrack = {
  \partial 4
  \set Score.tempoWholesPerMinute = #(/ 15000 530)
  s4
  % 1-8
  % The first beat is longer than those that follow.
  \set Score.tempoWholesPerMinute = #(/ 15000 524) s4
  \set Score.tempoWholesPerMinute = #(/ 45000 1387) s2.
  \spanMs 1934 \spanMs 1893 \spanMs 1880
  \spanMs 1930 \spanMs 1907 \spanMs 1860 \spanMs 1880
  % 9-16
  \spanMs 1856 \spanMs 1837 \spanMs 1810 \spanMs 1833
  \spanMs 1824 \spanMs 1833 \spanMs 1837
  % The two groups of three broaden into the first title call.
  \set Score.tempoWholesPerMinute = #(/ 30000 926) s2
  \set Score.tempoWholesPerMinute = #(/ 30000 994) s2
  % 17-24
  \spanMs 1830
  \set Score.tempoWholesPerMinute = #(/ 30000 956) s2
  \set Score.tempoWholesPerMinute = #(/ 30000 914) s2
  \spanMs 1820 \spanMs 1820
  \spanMs 1820 \spanMs 1830 \spanMs 1833 \spanMs 1863
  % 25-32
  \spanMs 1834 \spanMs 1846 \spanMs 1817 \spanMs 1850
  \spanMs 1793 \spanMs 1810 \spanMs 1857 \spanMs 1840
  % 33-40
  \spanMs 1840 \spanMs 1820 \spanMs 1783 \spanMs 1777
  \spanMs 1825 \spanMs 1840 \spanMs 1847
  \set Score.tempoWholesPerMinute = #(/ 30000 952) s2
  \set Score.tempoWholesPerMinute = #(/ 30000 896) s2
  % 41-48 and the last two audible beats
  \spanMs 1803 \spanMs 1810 \spanMs 1787 \spanMs 1817
  \spanMs 1793 \spanMs 1803 \spanMs 1797 \spanMs 1823
  \set Score.tempoWholesPerMinute = #(/ 30000 891) s2
}

roadmap = {
  \tempo "Fanfare" 4 = 126
  s1*4 \break
  s1*4 \break
  \tempo "March" 4 = 131
  \mark \default s1*4 \break
  s1*4 \break
  s1*3 \break
  \mark \default s1*5 \break
  \mark \default s1*4 \break
  s1*5 \break
  \tempo 4 = 134
  \mark \default s1*4 \break
  s1*4 \break
  \mark \default s1*4 \break
  s1*3 s2 \bar "|."
}
common = { \key c \minor \time 4/4 \leadIn }

% The chords describe the backing. Passing notes in the voice and
% sustained upper parts can supply additional ninths and suspensions.
changes = \chordmode {
  bes2:5 ees/bes | bes2. bes4:7 | ees2/bes bes | bes2. g4:7 |
  aes4 ees/g g2:m | g2:7.9- c:m | c2:m/g g:sus4 | g2 g:7 |
  c1:m6.9 | c:m | c:m | f2:sus4 f |
  c1:m | ees2 ees:7 | aes1 |
  \tuplet 3/2 { g4 f ges } \tuplet 3/2 { g4 aes a:7 } |
  bes2 g:m | c1 | c:m |
  c:m | bes | aes | bes | ees2 g:7/d |
  c1:m | c:m | aes | aes |
  des:maj7 | c:m | d:m7.5- | g2:7sus4 g:7 | g2:7 s2 |
  c1:m | bes | aes | f2:m g:7 |
  g4:7 s2. | s4 aes2 bes4 |
  \repeat unfold 2 { c1 | c | c:m | c:m | }
  c1 | c2
}

vocal = \fixed c {
  \clef "treble_8"
  R1*9 |
  % 10  Keep the pickup light. Give the long vowels their full value.
  r2 r4 g,8-_\mf g,-_ |
  c2-- r8 c-_ d( bes,) | c2-- r4 g,8-_ g,-_ |
  % The second departure rises D–E-flat–C–G. The E-flat is a brief
  % inflection in the singing, clearer in the two instrumental readings.
  c2-- r8 d-_ ees-_ c | g2~ g8 r8 aes( g) |
  f2~ f8 f( ees) f | g2..--\< r8\! |
  d2--\f bes,-- | c1~ | c2.-- r4 |

  % At 21 and 35 the singer's consonant obscures the upper neighbour.
  % The G is an editorial restoration from the two instrumental readings
  % (D minor G-A-G) and BBY A1, bars 30 and 51. See melodies/README.md.
  % 20  Two short phrases followed by the rising answer
  \barNumberCheck #20
  c8.\mf c8. c8-. c-_ ees-_ g8.-> r16 |
  f8. g16 f8( ees) d-_ d-_ bes,8 r |
  % Sorrow 12: the same C–E-flat–G ascent as in the first half.
  c4-- c8-_ c-. c-_ ees-_ g8.-> r16 |
  bes8-_ bes4-> c'8-. bes4-_ f8( aes) |
  g2-- r4 g8-_\f g-_ |
  % 25
  c'2->~ c'8 c'-_ d'-_ bes | c'2-- r4 g8-_ g-_ |
  c'2-- r8 ees'-_ d'-_ bes-_ | bes8( c'4.--) r4 aes8\mf g |
  % Sunset 14 / Sorrow 19: rise through A-flat to C over D-flat.
  f8-_ f4.-- r8 aes-. c'4 | g2-- r4 aes8 g |
  f4.-- ees8-_ f4-_ aes8(\< c'~ | c'4 d'2.\ff)~ | d'2-- r2 |

  % 34  Return, then the unaccompanied call
  \barNumberCheck #34
  c4\mf c8-_ c-. c-_ ees-_ g8.-> r16 |
  f8. g16 f8( ees) d-_ d-_ bes,8 r |
  % Sorrow 25–26: D E F D | G B-flat A in D minor. Keep both sung Fs.
  c4 d ees4.-- c8 | f4 f8 aes g2--\< |
  % Keep the sung G pickup. The instrumental D–E-flat–D turn fits
  % between it and B-flat without displacing either of the sung Ds.
  g8\ff d'4 ees'8 d'4-_ bes8. r16 |
  ees'2-- d'-- | c'1~ | c'2..-- r8 |
  R1*7 | r2
}

% Upper sustained line, including the ascending C-D-Eb-F-G over the
% moving bass. The last phrase alternates the major and minor third.
highStrings = \fixed c' {
  % Hold the B-flat across the rising sound effect.
  r2 <bes, ees>4\mf <d g>8( <ees g>) |
  f4 bes2( f4) |
  bes4 g8 f d'4 <g ees'>8( <f d'>) |
  <d bes>2~ q8 r8 <d' f'>4->\f |
  <aes ees'>4 <g ees'>8 <aes ees'> <g ees'>4 <bes d'> |
  <b d'>4 <b ees'>8 <b d'> <bes ees'>4 <g c'> |
  <d' g'>2\mf <d' g'>4. d'8 |
  % The high G oscillates against A-flat, then settles over the march.
  \ottava #1
  \tag #'print { g''1\trill\< }
  % Slower than the default MIDI trill, to let each bow stroke speak.
  \tag #'play {
    g''32(\ff aes'' g'' aes''
    \repeat unfold 6 { g'' aes'' g'' aes'' }
    g''32 aes'' g'' aes'')
  } |
  g''1\ff~ | g''4\> \ottava #0 r4\! r2 |
  R1*5 |
  \tuplet 3/2 { b4\mf c' des' } \tuplet 3/2 { d' ees' e' } |
  <bes d'>2 <g bes> |
  <g c'>1~ | <g c'>2 <ees g>4. r8 |
  % 20
  c'1\mf( | d' | ees' | f'\< | g'2.\f) r4 |
  <g c'>2\mf <g c'> | <g c'>2 <c' g'> |
  <aes c'>2 <c' ees'> | <c' ees'>2 <c' aes'> |
  <f aes c'>2.\mp <aes c'>4 | <ees g>2. aes4 |
  <f f'>2.\mf r4 | <g c'>2 <g d'> | <g d'>2 r2 |
  % 34
  c'1\mf( | d' | ees' | f'2\< g'2~ | g'8\f) r8 r2. |
  r4 <aes ees'>4 r <bes f'> |
  \barNumberCheck #40
  <c' e'>1\f~ | <c' e'>-- |
  <bes c' ees'>2( <bes ees' ees''>~ | <bes ees' ees''>2.) r4 |
  <c' e'>1\mf~ | <c' e'>\> |
  <bes c' ees'>2\p( <bes ees' ees''>~ | <bes ees' ees''>2.\pp) r4 |
  <c' e'>1\ppp | <c' e'>2\pppp
}

% Concert pitch. The lead and lower brass move independently, especially
% on beat four of bars 1 and 3. Leave the short turns clear of the chords.
trumpetCall = \fixed c' {
  bes,4->\f bes,-- ees-> g16( f ees8) |
  f4-- bes2-> bes8(\mf aes) |
  bes,8-_ ees-_ g-_ bes-_ d'4->\f ees'16( d' ees' d') |
  bes2->~ bes8 r8 b4-> |
  c'4-> bes8-. aes-. bes4-> g-_ |
  aes4-> g8-. f-. g4-> ees-_ |
  % 0:11.985 and 0:13.845. The stereo opening of 3199 episode 23
  % separates these brass figures from the high strings. Each fourth
  % call starts on the last sixteenth of beat three.
  g16( c' d'->) r g( c' d'->) r g( c' d') g( c'8 d'16->) r |
  d'16\mf( f' g'->) r d'16( f' g'->) r d'16( f' g') d'~ d'( f' g'->) r |
  g'1\f~ | g'4\> r4\! r2 |
  R1*38 | r2
}

% Lower fanfare, then the short answers to the first vocal phrases.
fanfare = \fixed c' {
  <bes, f>4->\f <bes, f>-- <bes, ees>-> d8( ees) |
  <bes, f>4 <d bes>2-> <bes, f>4-- |
  <bes, bes>4-> <bes, g>8 <f bes> d4-> ees8( f) |
  <d bes>2-> r4 <g, d f g>->\ff |
  <aes, ees aes>4-> <g, ees g>8-. <aes, ees c'>-. <g, d g>4-> <g, d bes>-> |
  <g, b, f>4-> <b, g>8-. <b, f>-. <g, ees g>4-> <c g>-> |
  <g, c g>4-> <c g>8-. <d g>-. <g, d g>8.-> q8. <d g>8 |
  <g, b, d g>4-> q4 <b, f g>8.-> <g, b, d g>8. <d g>8 |
  <g d'>1\ff~ | <g d'>4\> r4\! r2 |
  R1 |
  r4 c8\mf( bes, a,2) |
  R1 | r4 d4( des2) |
  R1 |
  \tuplet 3/2 { <g, b, d>4->\mp <a, c f>-> <bes, des ges>-> }
  \tuplet 3/2 { <b, d g>-> <c ees aes>-> <cis e a>-> } |
  <bes, d f bes>2-> <g, bes, d g>-> |
  <c e g>1\f | <c ees g>2. r4 |
  R1*4 |
  <g bes>2\mf <f b>4 c'8 d' |
  % 25
  R1*4 |
  R1*2 | r2 <c f>4\mf <c f>8 <f aes> |
  <c g>4-.\mp q-. <b, g>8.-. q8.-. q8-. |
  <b, g>8.-. q16 q8-. q-. <b, g g'>8-> r8 r4 |
  % 34
  R1*3 |
  r2 <b, d f g>8-.\mp q-. q-. q-. |
  <b, d f g>8-. r8 r2. |
  r4 <c ees aes>4->\ff r <d f bes>-> |
  % 40  Fade through the repeat
  \barNumberCheck #40
  <g e'>4.->\f <g e'>8~ q2 |
  <g e'>4. <g e'>8~ q4. <c' e'>8 |
  <g ees'>2-> <c' ees'>4. <g ees'>8~ |
  q2 <g ees'>4 r |
  <g e'>4.->\mf^\markup \italic "fade, in tempo" <g e'>8~ q2 |
  <g e'>4.\> <g e'>8~ q4. <c' e'>8 |
  <g ees'>2\p <c' ees'>4. <g ees'>8~ |
  q2\pp <g ees'>4 r |
  <g e'>4.\ppp <g e'>8~ q2 | <g e'>2\pppp
}

% Short upbeats in the verses, longer inner voices in the bridge.
upCm = \fixed c' { r8 <c ees g>-. r q-. r q-. r q-. }
upBb = \fixed c' { r8 <bes, d f>-. r q-. r q-. r q-. }
upAb = \fixed c' { r8 <aes, c ees>-. r q-. r q-. r q-. }
inner = \fixed c' {
  <f, bes,>2\mp <g, bes, ees>4 <bes, f>8 <bes, ees> |
  <bes, d f>2. <bes, d f>4 |
  <g, bes, ees>2 <bes, d f>2 |
  <bes, d f>2 r4 <g, b, d>4\mf |
  <aes, c ees>4->\f <g, bes, ees>8 <ges, c ees> <g, bes, d>4-> <g, bes, d>-> |
  <b, f aes>4 <b, d f>8 q <g, c ees>4 q |
  <g, c ees>4 q8 <g, c d> <g, c d>4. q8 |
  <g, b, d>2 <g, b, d f>2 |
  <c ees a d'>1\f~ | <c ees a d'>4 r8 <c ees g>8-.\p r q-. r q-. |
  \dynamicDown
  r8 <c ees g>-.\mp r q-. r q-. r q-. |
  r8 <c f>-. r <bes, c f>-. r <a, c f>-. r q-. |
  \upCm |
  r8 <bes, ees g>-. r q-. r <bes, des g>-. r q-. |
  \upAb |
  \tuplet 3/2 { <g, b, d>4\mf <a, c f> <bes, des ges> }
  \tuplet 3/2 { <b, d g> <c ees aes> <cis e g> } |
  <bes, d f>2 <g, bes, d> |
  <g, c e>1 | <g, c ees>2. r4 |
  % 20
  r8 <c ees g>-.\mp r q-. r q-. r q-. |
  \upBb | \upAb | \upBb |
  <bes, ees g>2 <b, d f> |
  <g, c ees>4\mf q8 q q4 q8 q |
  <g, c ees>4 q8 q q4 q8 q |
  <aes, c ees>4 q8 q q4 q8 q |
  <aes, c ees>4 q8 q q4 q8 q |
  <des f aes c'>2\mp <des f aes c'>4. q8 |
  r8 <c ees g>-. r q-. r q-. r <c ees aes>-. |
  <aes, c f>4\mf q q q |
  <c f>4 <c f> <b, f>4. q8 |
  <b, f>2 <b, d f>8 r8 r4 |
  % 34
  r8 <c ees g>-.\mp r q-. r q-. r q-. |
  \upBb | \upAb |
  r8 <aes, c f>-. r q-. <b, d f>4\f q |
  <b, d f>8 r8 r2. |
  r4 <aes, c ees> r <bes, d f> |
  % 40  Quiet inner motion under the held upper parts.
  <<
    {
      \voiceOne
      \dynamicUp
      \repeat unfold 2 { r4 fis2\p( g4) | r4 fis2( g4) |
                         r4 fis2( g4) | r4 fis2 r4 | }
      r4 fis2\ppp( g4) | r4 fis4
    }
    \\
    {
      \voiceTwo
      <c e>1\mf | \repeat unfold 4 { r8 <c e>8-. } |
      <c ees>1 | \repeat unfold 3 { r8 <c ees>8-. } r4 |
      <c e>1\mp | \repeat unfold 4 { r8 <c e>8-. } |
      <c ees>1\p | \repeat unfold 3 { r8 <c ees>8-. } r4 |
      <c e>1\ppp | <c e>2\pppp
    }
  >>
}

% The low C is often doubled at the octave in the mix.
marchC = \fixed c { c,4-- g,-- c-- g,-- }
marchAb = \fixed c { aes,4-- ees,-- aes,-- ees,-- }
marchBb = \fixed c { bes,4-- f,-- bes,-- f,-- }
bassMusic = \fixed c {
  \clef bass
  bes,4--\mf bes,-- bes,-- bes,-- |
  bes,4-- bes,-- bes,-- bes,-- |
  bes,4-- bes,-- bes,-- bes,-- |
  bes,4-- bes,-- r g,\f |
  aes,4 g,8 ges, g,4 g, | g,4 d,8 d, ees,4 c, |
  g,4 g, g,8. g,8. g,8 | g,4 g, g,4. g,8 |
  c,4\mf g, c g, | c4 g, c g, |
  \marchC | f,4 c, f, c, |
  c4 g, c g, | ees, bes,, ees, bes,, |
  \marchAb |
  \tuplet 3/2 { g,4->\f f,-> ges,-> }
  \tuplet 3/2 { g,-> aes,,-> a,,-> } |
  bes,,2 g,, |
  \marchC | c4 g, c g, |
  % 20
  c,4\mf g, c g, | \marchBb | \marchAb | \marchBb |
  ees,4 ees, d, d, |
  \marchC | \marchC | \marchAb | \marchAb |
  des,4 aes,, des, aes,, | \marchC |
  d,4 d, d, f, |
  g,8\f d, g, d, g,4. g,8 |
  g,4 g, g,8 r8 r4 |
  % 34
  c,4\mf g, c g, | \marchBb | \marchAb |
  f,4 c g, d, | g,8-> r8 r2. |
  r4 aes,,4->\f r bes,,-> |
  \marchC | c4 g, c g, | \marchC | c4 g, c g, |
  c,4\mf g, c g, | c\> g, c g, |
  c,4\p g, c g, | c\pp g, c g, |
  c,4\ppp g, c g, | c\pppp g,
}

backbeat = \drummode { bd4 sn bd sn }
pulse = \drummode {
  bd4\ff bd bd bd8 bd16 bd |
  bd4 bd bd bd | bd bd bd bd | bd bd bd bd |
  bd4 bd bd bd | bd bd8 bd bd4 bd |
  bd4 bd <bd sn>8.\f <bd sn>16~ q8 q8 |
  <bd sn>4 sn <bd sn>8. <bd sn>16~ q8 sn8 |
  bd4\mf sn bd sn | \backbeat |
  \repeat unfold 5 { \backbeat | }
  \tuplet 3/2 { bd4->\f bd-> bd-> } \tuplet 3/2 { bd-> bd-> bd-> } |
  bd2 bd |
  \backbeat | bd4 sn bd sn16 sn sn sn |
  % 20
  bd4\mf sn bd sn | \repeat unfold 3 { \backbeat | }
  bd4 sn bd8 sn <bd sn>16 sn r8 |
  \repeat unfold 7 { \backbeat | }
  bd4\f <bd sn>8 sn <bd sn>8. q16~ q8 sn |
  bd4 bd bd8 r8 sn16 sn sn sn |
  \barNumberCheck #34
  bd4\mf sn bd sn | \backbeat | \backbeat |
  bd4 sn bd <bd sn>16 sn sn sn |
  bd8-> r8 r2. |
  r4 bd4-> r bd-> |
  \repeat unfold 3 { \backbeat | }
  bd4 sn bd sn16 sn sn sn |
  bd4\mp sn bd sn | \backbeat |
  bd4\p sn bd sn | bd4\pp sn bd sn16 sn sn sn |
  bd4\ppp sn bd sn | bd\pppp sn
}
tick = \drummode { hh8 hh16 hh }
timekeeper = \drummode {
  cymc4 r4 r2 | R1*2 | r2 r4 cymc |
  cymc4 hh r hh | r2 hh4 r |
  r2 hh4. hh8 | hh4 hh hh4. hh8 |
  cymc4 \repeat unfold 3 { \tick } |
  \repeat unfold 6 { \repeat unfold 4 { \tick } | }
  \tuplet 3/2 { cymc4 hh hh } \tuplet 3/2 { hh hh hh } |
  cymc2 cymc |
  cymc4 \repeat unfold 3 { \tick } |
  \repeat unfold 3 { \tick } r4 |
  % 20
  \repeat unfold 4 { \repeat unfold 4 { \tick } | }
  \tick \tick hh4 hh |
  cymc4 \tick \tick \tick |
  \repeat unfold 6 { \repeat unfold 4 { \tick } | }
  cymc4 hh hh4. hh8 | hh4 hh r2 |
  \barNumberCheck #34
  cymc4 \tick \tick \tick |
  \repeat unfold 2 { \repeat unfold 4 { \tick } | }
  \tick \tick cymc4 r4 |
  cymc8 r8 r2. | r4 cymc r cymc |
  \barNumberCheck #40
  cymc4 \tick \tick \tick | \repeat unfold 4 { \tick } |
  cymc4 \tick \tick \tick | \tick \tick \tick r4 |
  \omit DynamicText  % The lower drum voice already prints the dynamics.
  cymc4\mp \tick \tick \tick | \repeat unfold 4 { \tick } |
  cymc4\p \tick \tick \tick | \tick \tick \tick r4 |
  cymc4\ppp \tick \tick \tick |
  hh4\pppp hh
}

ensemble = <<
  \tag #'print \new ChordNames { \set chordChanges = ##t \changes }
  \new Staff = "Voice" \with {
    \RemoveAllEmptyStaves
    instrumentName = "Voice" shortInstrumentName = "Vo."
    midiInstrument = "choir aahs"
    midiMinimumVolume = #0.38 midiMaximumVolume = #1.0
  } <<
    { \common \vocal }
    \tag #'print { \roadmap }
    \tag #'play { \clockTrack }
  >>
  \new StaffGroup <<
    \new Staff = "Trumpet" \with {
      \RemoveEmptyStaves
      instrumentName = "Trumpet" shortInstrumentName = "Tpt."
      midiInstrument = "trumpet"
      midiMaximumVolume = #0.76
    } { \common \trumpetCall }
    \new Staff = "Brass" \with {
      instrumentName = "Brass" shortInstrumentName = "Br."
      midiInstrument = "brass section"
      midiMaximumVolume = #0.66
    } { \common \fanfare }
    \new Staff = "Violins" \with {
      instrumentName = "Violins" shortInstrumentName = "Vln."
      midiInstrument = "string ensemble 1"
      midiMaximumVolume = #0.76
    } { \common \highStrings }
    \new Staff = "Strings" \with {
      instrumentName = "Strings" shortInstrumentName = "Str."
      midiInstrument = "string ensemble 1"
      midiMaximumVolume = #0.64
    } { \common \inner }
    \new Staff = "Bass" \with {
      instrumentName = "Bass" shortInstrumentName = "Bs."
      midiInstrument = "electric bass (finger)"
      midiMaximumVolume = #0.79
    } { \common \bassMusic }
    \new DrumStaff = "Kit" \with {
      instrumentName = "Drums" shortInstrumentName = "Dr."
      midiMaximumVolume = #0.71
    } <<
      \new DrumVoice { \voiceOne \leadIn \timekeeper }
      \new DrumVoice { \voiceTwo \leadIn \pulse }
    >>
  >>
>>

\score {
  \keepWithTag #'print \ensemble
  \layout {
    indent = 17\mm
    short-indent = 9\mm
    \context {
      \Score
      \override RehearsalMark.self-alignment-X = #RIGHT
      \override RehearsalMark.font-size = #1
      \override RehearsalMark.X-offset = #-1
    }
  }
}
\score {
  \articulate \keepWithTag #'play \ensemble
  \midi { }
}
