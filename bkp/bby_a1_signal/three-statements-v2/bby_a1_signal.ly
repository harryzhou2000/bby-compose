\version "2.26.0"
\language "nederlands"
\include "articulate.ly"

% The five repeated attacks at the end of A1 give the answering voice its rhythm.
% In \fixed c' unmarked c is middle C. In the lower staff it is C3.
\header {
  title = "Signal and Answer"
  subtitle = "Three statements of the Yamato theme     ·     Piano solo"
  composer = "Themes by Hiroshi Miyagawa"
  arranger = "After the BBY A1 piano arrangement"
  tagline = ##f
}
#(set-global-staff-size 17)
\paper {
  #(set-paper-size "a4")
  top-margin = 13\mm
  bottom-margin = 14\mm
  left-margin = 16\mm
  right-margin = 15\mm
  ragged-last-bottom = ##f
  system-system-spacing.basic-distance = #18
  print-page-number = ##t
  oddHeaderMarkup = \markup \unless \on-first-page
    \fill-line { \smallCaps "BBY A1" \italic "Signal and Answer" \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \oddHeaderMarkup
}

spanMs =
#(define-music-function (ms) (integer?)
   #{
     \set Score.tempoWholesPerMinute = #(/ 60000 ms)
     s1
   #})

% TV lead-in starts on the last rest in bar 8. The first downbeat is at 16.030 s.
% MIDI follows opening.ly exactly through the first half of bar 57.
tvClock = {
  s1*7 s2.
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

global = { \key c \minor \time 4/4 }
upper = \fixed c' {
  \global
  \tempo "Scintillante" 4 = 120
  % 1–8. The air above the first call.
  r2 r4 \ottava #1 \tuplet 6/4 { g''16\p( ees'' c'' g' ees' c') } \ottava #0 |
  g16( c' ees' g' c'' g' ees' c') aes( c' ees' aes' c'' aes' ees' c') |
  bes16( d' f' bes' d'' bes' f' d') g( b d' g' aes' g' f' d') |
  <ees g c'>4->\mf r8 g'16( f' ees'8) d'16( c' b8) g-. | \break
  c'16\mp( g' ees' c' g' ees' c' g) aes( c' f' aes' c'' aes' f' c') |
  d'16( f' bes' d'' c'' bes' aes' f') ees'( g' c'' ees'' d'' c'' g' ees') |
  \tuplet 6/4 { d''16\<( c'' bes' aes' g' f') }
  \tuplet 6/4 { ees'16( d' c' bes aes g) } <d aes d'>4->\f <d g b>8-. r |
  <ees g c'>4--\p g8( ees c4) r4 | \break

  % 9–18. The trumpet line of the TV opening, one octave higher.
  \barNumberCheck #9
  \tag #'print { \tempo "I. Fanfara" 4 = 126 }
  <bes, f bes>4->\f <bes, f bes>-- <ees bes ees'>-> g'16( f' ees'8) |
  <f bes f'>4-- <bes d' bes'>2-> bes'8(\mf aes') |
  bes8-_ ees'-_ g'-_ bes'-_ <d' f' d''>4->\f ees''16( d'' ees'' d'') |
  <bes d' bes'>2->~ q8 r8 <b f' b'>4-> | \break
  <c' ees' c''>4-> bes'8-. aes'-. <bes d' bes'>4-> g'-_ |
  <aes c' aes'>4-> g'8-. f'-. <g c' g'>4-> ees'-_ |
  g'4-> c''8-. d''-. c''8.-> c''8. d''8 |
  \ottava #1 g''4->\mf g''4-> f''8.-> d''8. g''8\< |
  \tag #'print { \tempo 4 = 131 }
  g''1\f~ | \pageBreak
  % 18–49. The entire sung line sounds two octaves above the recording.
  \barNumberCheck #18
  g''4\> \ottava #0 r4\! r4 g8-_\mf g-_ |
  <c g c'>2-- r8 c'-_ d'( bes) |
  <f c'>2-- r4 g8-_ g-_ |
  <c g c'>2-- r8 d'-_ d'-_ c' | \break
  <g bes g'>2~ q8 r8 aes'( g') |
  <f c' f'>2~ q8 f'( ees') f' |
  <g g'>2..--\< r8\! |
  <d bes d'>2--\f <bes, d bes>-- |
  <c g c'>1~ | <c g c'>2.-- r4 | \break
  % 28–32. Keep the two different openings of the verse.
  \barNumberCheck #28
  c'8.\mf c'8. c'8-. c'-_ ees'-_ <g g'>8.-> r16 |
  f'8 r f'( ees') d'-_ d'-_ bes8 r |
  c'4-- c'8-_ c'-. c'-_ d'-_ <g g'>8.-> r16 |
  bes'8-_ <bes f' bes'>4-> c''8-. <bes f' bes'>4-_ f'8( aes') |
  <g bes g'>2-- r4 g'8-_\f g'-_ | \break
  \barNumberCheck #33
  <c' ees' c''>2->~ q8 c''-_ d''-_ bes' |
  <c' g' c''>2-- r4 g'8-_ g'-_ |
  <c' aes' c''>2-- r8 ees''-_ d''-_ bes'-_ |
  bes'8( c''4.--) r4 aes'8\mf g' |
  <f aes f'>8-_ f'4.-- r8 g'-. aes'4 | \pageBreak
  \barNumberCheck #38
  <g c' g'>2-- r4 aes'8 g' |
  f'4.-- ees'8-_ f'4-_ aes'8(\< c''~ |
  c''4 <d' g' d''>2.\ff)~ |
  <d' g' d''>2-- r2 | \break
  % 42–49. All the backing falls away for the second title call.
  c'4\mf c'8-_ c'-. c'-_ ees'-_ <g g'>8.-> r16 |
  f'8 r f'( ees') d'-_ d'-_ bes8 r |
  <c g c'>4 d' d'4.-- c'8 |
  <f c' f'>4 f'8 aes' <g b g'>2--\< | \break
  g'8\ff d''4. d''4-_ bes'8. r16 |
  <ees' ees''>2-- <d' d''>-- |
  << { \voiceOne c''1~ | c''2..-- r8 }
     \\ { \voiceTwo <c' e'>4.->\mf q8~ q2 | q4. q8~ q4. q8 } >>
  \oneVoice \break
  % 50–57. The changing thirds in the TV fade become a live diminuendo.
  \barNumberCheck #50
  <g ees'>2-> <c' ees'>4. <g ees'>8~ |
  q2 <g ees'>4 r |
  <g e'>4.->\mf <g e'>8~ q2 |
  <g e'>4. q8~ q4. <c' e'>8 | \break
  <g ees'>2\p <c' ees'>4. <g ees'>8~ |
  q2 <g ees'>4 r |
  <g e'>4.\pp q8~ q2 |
  <g e'>2 g16-. g-. g8-. g-. g-. | \bar "||" \pageBreak

  % 58–61. Invert the signal, then let it fall into the bass.
  \barNumberCheck #58
  \tempo "Scherzando" 4 = 164
  c'16-.\mp c'-. c'8-. c'-. c'-. ees'16( d' c' bes aes g f ees) |
  r4 g16( aes bes c' d'8) d'16-. d'-. d'8-. d'-. |
  ees'16( c' g ees g c' ees' g') f'( d' bes f bes d' f' aes') |
  g'8-.\> f'16( ees' d' c' bes aes g f ees d c8) r\! | \bar "||" \break
  % 62–71. Tenor statement. Chords change underneath the long vowels.
  \barNumberCheck #62
  \tempo "II. Marcato, sempre in due" 4 = 144
  r2 r4 g,8-_\mf g,-_ |
  c2-- r8 c-_ d( bes,) |
  c2-- r4 g,8-_ g,-_ |
  c2-- r8 d-_ ees-_ c | % A1's second departure
  <bes, ees g>2~ q8 r8 aes( g) | \break
  <aes, c f>2~ q8 f( ees) f |
  <b, d g>2..--\< r8\! |
  d2--\f bes,-- |
  <g, c>1~ | q2.-- r4 | \break
  % 72–76. A1's five Cs and passing G over a walking bass.
  \barNumberCheck #72
  c8.\mf c16-. c8-. c-. c-_ ees-_ <c g>8.-> r16 |
  <bes, f>8 g-. f( ees) d-_ d-_ bes,8 r |
  c8-- c-. c-_ c-. c-_ ees-_ <ees g>8.-> r16 |
  <d bes>8-_ <f bes>4-> <g c'>8-. <d bes>4-_ f8( aes) |
  <bes, ees g>2-- r4 g8-_\f g-_ | \pageBreak
  \barNumberCheck #77
  <c g c'>2->~ q8 c'-_ d'-_ bes |
  <ees g c'>2-- r4 g8-_ g-_ |
  <ees aes c'>2-- r8 ees'-_ d'-_ bes-_ |
  <ees bes>8( <ees aes c'>4.--) r4 aes8\mf g | \break
  <des f>8-_ <c f>4.-- r8 g-. <des aes>4 |
  <c ees g>2-- r4 aes8 g |
  <aes, d f>4.-- ees8-_ f4-_ aes8(\< c'~ |
  c'4 <d g d'>2.\ff)~ | q2-- r2 | \break
  \barNumberCheck #86
  <g, c>4\mf c8-_ c-. c-_ ees-_ <c ees g>8.-> r16 |
  <bes, d f>8 r f( ees) d-_ d-_ bes,8 r |
  <aes, c>4 <aes, d> <aes, d>4.-- c8 |
  <aes, c f>4 f8 aes <b, f g>2--\< | \break
  <g, g>8\ff <d d'>4. q4-_ <bes, bes>8. r16 |
  <ees aes ees'>2-- <d f d'>-- |
  <c g c'>1~ | q2..-- r8 | \bar "||" \break
  % 94–97. A1 answers the TV title in a different register.
  \barNumberCheck #94
  \tempo "Risposta" 4 = 132
  <c' c''>4->\f <c' c''>2 <d' d''>4 |
  <c' c''>2 <g g'>2 |
  <ees' aes' ees''>2->\> <d' fis' d''>-> |
  <c' g' c''>2.\mp r4 | \bar "||" \pageBreak
  % 98–111. Scarlet Scarf. The signal is distant here.
  \barNumberCheck #98
  \tempo "Lontano" 4 = 116
  c4\p( ees <g ees'>2~ |
  <g ees'>4 aes <g ees'>2) |
  f4( ees <g c'>2~ |
  <g c'>2 c4) r | \break
  <ees aes c'>2.\mp( bes4 |
  c' bes <c g>2~ |
  q2) <bes, aes>4( g |
  f2.) c4 | \break
  ees4( aes <c g>2~ |
  q2 f4 ees) |
  <aes, d>2.\< d4 |
  <ees g>2\mf d4( ees) |
  c1-- | d4\>( ees bes,2)\! | \break
  % 112–119. An intentionally broadened A1 recollection.
  \barNumberCheck #112
  \tempo "Sotto voce" 4 = 124
  <g, g>4--\mp g-- <c g c'>2~ |
  q4 c'( d' bes) |
  <c g c'>2 r4 d'4 |
  bes4.( c'8 c'4) r | \pageBreak
  g4-- g-- <c g c'>2~ |
  q4 d'( ees' c') |
  <g c' g'>2--\mf ees'8( d' c' bes) |
  <f aes>2 d8( ees f b,) | \bar "||" \break

  % 120–133. Invention on two shorts and three longs. No vocal line here.
  \barNumberCheck #120
  \tempo "Invenzione" 4 = 144
  g16-.\mf g-. g8-. g-. g-. c'16( g ees g c' ees' g' ees') |
  d'16( c' bes aes g f ees d) f-. f-. f8-. f-. f-. |
  ees16-. ees-. ees8-. ees-. ees-. aes16( ees c ees aes c' ees' c') |
  bes16( aes g f ees d c b,) d-. d-. d8-. d-. d-. | \break
  \tempo "Stringendo" 4 = 152
  c16( ees g c' ees' c' g ees) e( g bes c' e' c' bes g) |
  f16( aes c' f' aes' f' c' aes) g( b d' g' b' g' d' b) |
  aes16( c' ees' aes' c'' aes' ees' c') fis( a c' d' fis' d' c' a) |
  g16( bes d' g' bes' g' d' bes) b( d' f' g' b' g' f' d') | \break
  \barNumberCheck #128
  \tempo "Toccata" 4 = 164
  c'16\f( ees' g' c'' ees'' c'' g' ees') r4 <g c' g'>8-. r |
  r4 <aes c' aes'>8-. r f16( aes c' f' aes' f' c' aes) |
  \tuplet 6/4 { g16( c' ees' g' c'' ees'') }
  \tuplet 6/4 { des''16( aes' f' des' aes f) }
  <c' ees' c''>8-> r <bes d' bes'>-> r | \break
  \tempo 4 = 152
  c16\mf( d ees f g aes bes c' d' ees' f' g' aes' bes' c'' d'') |
  ees''16\<( d'' c'' bes' aes' g' f' ees' d' c' b aes g f ees d) |
  <b, d g>16->\ff q-. q8-. q-. q-> r2 | \bar "||" \pageBreak
  % 134–143. Octaves above a bass drum and a rising arpeggio.
  \barNumberCheck #134
  \tempo "III. Con fuoco" 4 = 144
  r2 r4 <g, g>8-_\f q-_ |
  <c g c'>2-- r8 <c c'>-_ <d d'>( <bes, bes>) |
  <c f c'>2-- r4 <g, g>8-_ q-_ |
  <c g c'>2-- r8 <d d'>-_ q-_ <c c'> | \break
  <g bes g'>2~ q8 r8 <aes aes'>( <g g'>) |
  <f c' f'>2~ q8 <f f'>( <ees ees'>) <f f'> |
  <g b g'>2..--\< r8\! |
  <d f d'>2--\ff <bes, d bes>-- |
  <c g c'>1~ | q2.-- r4 | \break
  \barNumberCheck #144
  <c c'>8.\mf <c g c'>8. <c c'>8-. q-_ <ees ees'>-_ <g c' g'>8.-> r16 |
  <f bes f'>8 r <f f'>( <ees ees'>) <d d'>-_ q-_ <bes, bes>8 r |
  <c aes c'>4-- <c c'>8-_ q-. q-_ <d d'>-_ <g bes g'>8.-> r16 |
  <bes bes'>8-_ <bes f' bes'>4-> <c' c''>8-. <bes f' bes'>4-_ <f f'>8( <aes aes'>) | \break
  % Hand exchange at the pickup in 148. The treble becomes the echo.
  <g bes g'>2-- r2 |
  r4 g8\mp( c' ees' g' c'' g') |
  ees'8( c' g ees g c' ees' g') | \break
  \barNumberCheck #151
  c''16-. c''-. c''8-. c''-. c''-. aes'8( ees' c' aes) |
  ees'8( c' aes ees aes c' ees' aes') |
  f'16( aes' f' des' aes des' f' aes') c''8( aes' f' des') | \pageBreak
  g'8( ees' c' g) c'16-. c'-. c'8-. c'-. c'-. |
  f'8( d' aes f aes c' d' f') |
  g'8( c'' g' f' d' b g f) |
  <g b>4-. r \tuplet 6/4 { g''16\<( ees'' c'' g' ees' c') }
  \tuplet 6/4 { g'16( ees' c' g ees c)\! } | \break
  \barNumberCheck #158
  \tempo "Grandioso" 4 = 136
  <c g c'>4\f <c c'>8-_ q-. q-_ <ees ees'>-_ <g c' g'>8.-> r16 |
  <f bes f'>8 r <f f'>( <ees ees'>) <d f d'>-_ q-_ <bes, f bes>8 r |
  <c aes c'>4 <d aes d'> <d aes d'>4.-- <c c'>8 |
  <f c' f'>4 <f f'>8 <aes aes'> <g b g'>2--\< | \break
  \tempo "A piena voce" 4 = 130
  <g g'>8\ff <d' d''>4. <d' d''>4-_ <bes bes'>8. r16 |
  <ees' aes' ees''>2-- <d' f' d''>-- |
  <c' g' c''>1~ | q2..-- r8 | \bar "||" \break
  % 166–173. Five repeated Cs in A1's dotted verse and its closing rhythm.
  \barNumberCheck #166
  \tempo "Stretta" 4 = 160
  c'4.\mp c'8-. c'4-- c'-- |
  c'4( ees' g'2->) |
  c''16( bes' aes' g' f' ees' d' c') <bes f' bes'>8-. r <aes ees' aes'>-. r |
  <g c' g'>4->\f \tuplet 3/2 { f'8( ees' d') } c'8( bes aes g) | \break
  \tempo 4 = 144
  <ees g ees'>4.->\> q8~ q4 <g c' e'>-- |
  <ees' aes' ees''>2\ff <d' fis' d''>-> |
  <c' g' c''>2.-> r4 |
  <c' c''>16-> q q8-. q-. q-> r2 \bar "|."
}

lower = \fixed c {
  \global
  \clef bass
  r1 |
  <c g>4-.\p r <aes, ees>-. r |
  <bes, f>4-. r <g, d>-. r |
  c8( g c' g) g,16-. g,-. g,8-. g,-. g,-. |
  <c g>4-. r <f, c>-. r |
  <bes, f>4-. d <ees bes>-. g |
  aes,8\<( ees aes c') <g, d>4->\mf <g, f>8-. r |
  <c g>2--\p r2 |

  \barNumberCheck #9
  <bes, f>4-.\mf <bes, f>-. <bes, g>-. <bes, f>8( <bes, g>) |
  bes,4-. <f bes d'>-. bes,-. <d f bes>-. |
  bes,4-. <ees g bes>-. bes,-. <d f bes>-. |
  <bes, f>4-. bes,-. r <g, d f>-> |
  <aes, ees>4 <g, ees>8 <ges, ees> <g, d>4 <g, d> |
  <g, f>4 <d f b>8 q <ees g>4 <c g> |
  g,4 <c ees g>8-. <c f g>-. <g, d>8.-> <c d g>8. <g, d>8 |
  <g, d>4-> <b, d g>-> <g, f>8.-> <b, f g>8. <g, d>8 |
  c,8-.\f <ees a d'>-. g,-. <ees a d'>-. c-. <ees a d'>-. g,-. <ees a d'>-. |
  \barNumberCheck #18
  <c ees a>4\> r8 <ees g>8-.\p r8 <ees g>-. r <ees g>-. |
  c,8-. <ees g>-. g,-. <ees g>-. c-. <ees g>-. g,-. <ees g>-. |
  f,4-. c'8( bes a4) <f c'>8-. r |
  c,8-. <ees g>-. g,-. <ees g>-. c-. <ees g>-. g,-. <ees g>-. |
  ees,4-. <g bes d'>-- <g bes des'>2 |
  aes,8( ees aes c') ees( aes c' ees') |
  \tuplet 3/2 { <g, b, d>4->\mf <f, c>-> <ges, des>-> }
  \tuplet 3/2 { <g, d>-> <aes, ees>-> <a, cis g>-> } |
  <bes, f>2-> <g, d g>-> |
  c,8\mf( g, c e g e c g,) |
  c16-. c-. c8-. c-. c-. <c ees g>4-. r |
  \barNumberCheck #28
  c,8-.\mp <ees g c'>-. g,-. <ees g c'>-. c-. <ees g c'>-. g,-. <ees g c'>-. |
  bes,,8-. <d f bes>-. f,-. <d f bes>-. bes,-. <d f bes>-. f,-. <d f bes>-. |
  aes,,8-. <c ees aes>-. ees,-. <c ees aes>-. aes,-. <c ees aes>-. ees,-. <c ees aes>-. |
  bes,,8-. <d f bes>-. f,-. <d f bes>-. bes,-. <d f bes>-. f,-. <d f bes>-. |
  ees,4 <g bes> d, <b, f> |
  \barNumberCheck #33
  c,8\mf( g, c ees g ees c g,) |
  c,8( g, c ees g c' g ees) |
  aes,,8( ees, aes, c ees aes ees c) |
  aes,8( ees aes c') ees'( c' aes ees) |
  des8( aes c' f' aes f des aes,) |
  \barNumberCheck #38
  c,8( g, c ees g c' g ees) |
  d8( f aes c') d'( c' aes f) |
  g,4 <c f g> <b, f g>8. q8. q8 |
  g,8. g,16 g,8-. g,-. <g, d g>8-> r r4 |
  c,8-.\mf <ees g c'>-. g,-. <ees g c'>-. c-. <ees g c'>-. g,-. <ees g c'>-. |
  bes,,8-. <d f bes>-. f,-. <d f bes>-. bes,-. <d f bes>-. f,-. <d f bes>-. |
  aes,,4-. <c ees aes>-. aes,-. <c ees aes>-. |
  f,4 <c f aes> <g, d f>8-. q-. q-. q-. |
  <g, d g>8->\f r8 r2. |
  r4 <aes, ees aes>4->\ff r <bes, f bes>-> |
  c,4-. <e g c'>-. g,-. <e g c'>-. |
  c4-. <e g>-. g,-. <e g>-. |
  \barNumberCheck #50
  c,4-.\mf <ees g>-. c-. <ees g>-. |
  c8( ees fis g) <c ees>4-. r |
  c,4-. <e g>-. c-. <e g>-. |
  c8( e fis g) c'4-. g,-. |
  c,4-.\p <ees g>-. c-. <ees g>-. |
  c8( ees fis g) <c ees>4-. r |
  c,4-. <e g>-. c-. <e g>-. |
  <c e g>2 <g, d>2-- |

  \barNumberCheck #58
  c8-.\mp ees-. g-. c'-. c16( d ees f g f ees d) |
  g,16-. g,-. g,8-. g,-. g,-. d8( f g b) |
  c,8( g, c ees) bes,,( f, bes, d) |
  ees,8( bes, ees g) g,16-. g,-. g,8-. <g, d>-. <g, f>-. |
  \barNumberCheck #62
  c,16-.\mf c,-. c,8-. c,-. c,-. g,4-. bes,-. |
  <c, g,>4-- <b,, g,>-- <bes,, g,>-- <a,, g,>-- |
  f,8-. c-. f-. c-. f,-. c-. a,-. c-. |
  c,4-. <g, ees>-. c,8-. ees-. g,-. c-. |
  ees,8-. bes,-. ees-. bes,-. <ees, des>4-. g,-. |
  aes,,8-. ees,-. aes,-. ees,-. <aes,, ees,>4-. c-. |
  \tuplet 3/2 { <g, d>4-> <f, c>-> <ges, des>-> }
  \tuplet 3/2 { <g, d>-> <aes, ees>-> <a, e>-> } |
  bes,,8( f, bes, d) g,,( d, g, b,) |
  c,16-. c,-. c,8-. c,-. c,-. g,4-. e,-. |
  c,4-. ees,-. f,-. b,8( d) |
  \barNumberCheck #72
  c4--\mp ees-- g-- ges-- |
  f4-- d-- bes,-- a,-- |
  aes,4-- c-- ees-- e-- |
  f4-- d-- bes,-- b,-- |
  ees,8( bes, ees g) d( f b, d) |
  \barNumberCheck #77
  c,8-.\mf <ees g>-. g,-. <ees g>-. c-. <ees g>-. g,-. <ees g>-. |
  c,8-. <e g>-. g,-. <e g>-. c-. <e g>-. g,-. <e g>-. |
  aes,,8-. <c ees>-. ees,-. <c ees>-. aes,-. <c ees>-. ees,-. <c ees>-. |
  aes,,8-. <c ees>-. ees,-. <c ees>-. aes,16-. aes,-. aes,8-. aes,-. aes,-. |
  des,4-- aes,-- des-- f-- |
  c4-- bes,-- aes,-- g,-- |
  d,4-- f,-- aes,-- c-- |
  g,8-. d-. g-. d-. <g, f>8.-> q8.-> q8-. |
  g,8. g,16 g,8-. g,-. <g, d g>8-> r8 r4 |
  \barNumberCheck #86
  c,8\mf( g, c ees g ees c g,) |
  bes,,8( f, bes, d f d bes, f,) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  f,8( c f aes) g,16-. g,-. g,8-. g,-. g,-. |
  <g, d>8->\f r r2. |
  r4 <aes, ees aes>-> r <bes, f bes>-> |
  c,8( g, c e g e c g,) |
  c,8( g, c ees) c16-. c-. c8-. c-. c-. |
  \barNumberCheck #94
  <c c'>4-. <g c'>-. <c c'>-. <g c'>-. |
  <c c'>4-. c'-. <g, g>-. g-. |
  ees,8( bes, ees g) d,( a, d fis) |
  c,8( g, c ees g c') r4 |
  \barNumberCheck #98
  <c g>2\p <ees g>~ |
  <ees g>2 <ees g> |
  <f, c>4 <ees g> <c ees g>2~ |
  <c ees g>2 c16-. c-. c8-. c-. c-. |
  aes,8( ees aes c' aes ees) <f, c>4 |
  aes,4( f, <c ees g>2~ |
  q2) ees4( c) |
  f,8( c f aes f c) aes,4 |
  c4( ees <ees g>2~ |
  q2) c4( g,) |
  <aes, ees>4 <c ees> <aes, d> <g, d> |
  <c ees g>2 <aes, d> |
  c,8( g, c ees g ees c g,) |
  <g, d>2 g,16-. g,-. g,8-. g,-. g,-. |
  \barNumberCheck #112
  <c, g,>4.\pp q8 q4 q |
  <c, g,>4. q8 q4 q |
  <c, g,>2 c8( ees g bes) |
  f,8( c f aes c' aes f c) |
  <c, g,>4. q8 q4 q |
  <c, g,>4. q8 q4 q |
  ees,8\<( bes, ees g bes g ees bes,) |
  f,8( c f aes) <g, d>4-> <g, f>->\mf |

  \barNumberCheck #120
  c,8\mf( g, c ees) c16-. c-. c8-. c-. c-. |
  bes,,16-. bes,,-. bes,,8-. bes,,-. bes,,-. f,8( bes, d f) |
  aes,,8( ees, aes, c) aes,16-. aes,-. aes,8-. aes,-. aes,-. |
  g,,16-. g,,-. g,,8-. g,,-. g,,-. d,8( g, b, d) |
  c,8( g, c ees) <c, c>4-. <e bes>-. |
  f,8( c f aes) <g, g>4-. <d f>-. |
  aes,8( ees aes c') <d, d>4-. <fis c'>-. |
  g,8( d g bes) <g, g>4-. <d f>-. |
  \barNumberCheck #128
  <c, g, c>8->\f r <ees g c'>8-. r c16( g, ees, c, ees, g, c ees) |
  f16( c aes, f, aes, c f c) <f, c>8-> r <f aes c'>8-. r |
  <c, g, c>8-> r <des, aes, des>-> r c16( ees g c' bes g ees c) |
  g16( f ees d c bes, aes, g, f, ees, d, c, bes,, aes,, g,, f,,) |
  ees,,16\<( f,, g,, aes,, bes,, c, d, ees, f, g, aes, b, c d ees f) |
  <g, d g>16->\ff q-. q8-. q-. q-> r2 |
  \barNumberCheck #134
  g,,16-.\mf g,-. g,,-. g,-. g,,-. g,-. g,,8-. g,4-. r |
  c,8( g, c ees g ees c g,) |
  f,8( c f a) c'16( a f c a, c f a,) |
  c,8( g, c ees) g16-. g-. g8-. g-. g-. |
  ees,8( bes, ees g bes g des bes,) |
  aes,,8( ees, aes, c) ees16( aes c' aes ees c aes, ees,) |
  \tuplet 3/2 { <g, d>4-> <f, c>-> <ges, des>-> }
  \tuplet 3/2 { <g, d>-> <aes, ees>-> <a, e>-> } |
  bes,,8( f, bes, d) g,,( d, g, b,) |
  c,8( g, c e g e c g,) |
  c,16( ees, g, c ees g bes g) c8-. g,-. ees,-. c,-. |
  \barNumberCheck #144
  c,8( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  bes,,8( f, bes, aes,16 f,) bes,,8( f, bes, d) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  bes,,8( f, bes, d) bes,16-. bes,-. bes,8-. bes,-. bes,-. |
  ees,4 <bes, ees g> d,4 g8-_\f g-_ |
  <c g c'>2->~ q8 c'-_ d'-_ bes |
  <c g c'>2-- r4 g8-_ g-_ |
  \barNumberCheck #151
  <c aes c'>2-- r8 ees'-_ d'-_ bes-_ |
  bes8( <c aes c'>4.--) r4 aes8\mf g |
  % A1's F–F–A-flat–C and the three Fs, now under the treble.
  <des f>8-_ f4.-- r8 aes-. c'4 |
  <c g>2-- r4 aes8 g |
  <d f>4.-- f8-_ f4-_ aes8(\< c'~ |
  c'4 <d g d'>2.\ff)~ |
  q2-- r2 |
  \barNumberCheck #158
  c,8\f( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  bes,,8( f, bes, d f d bes, f,) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  f,8( c f aes) <g, f>8-. q-. q-. q-. |
  <g, d g>8->\ff r8 r2. |
  r4 <aes, ees aes>-> r <bes, f bes>-> |
  c,8( g, c e g c' g e) |
  c,8( g, c ees g ees c g,) |
  \barNumberCheck #166
  c4-.\mp g-. c-. g-. |
  c4-. f-. c-. f-. |
  aes,8( ees aes c') bes,8-. f-. aes,-. ees-. |
  <g, d>4-> <d f b> g,16-. g,-. g,8-. g,-. g,-. |
  <c, g,>4-. c-. g,-. <e g>-. |
  ees,8\ff( bes, ees g) d,( a, d fis) |
  c,8( g, c ees g c') r4 |
  c'16-> c' c'8-. c'-. c'-> r2 |
}

piano = \new PianoStaff <<
  \new Staff = "Right" \with { midiInstrument = "acoustic grand" } << \upper \tag #'play \tvClock >>
  \new Staff = "Left" \with { midiInstrument = "acoustic grand" } \lower
>>
\score {
  \keepWithTag #'print \piano
  \layout {
    indent = 0
    \context { \Score \override BarNumber.break-visibility = ##(#f #f #t) }
  }
}
\score {
  \articulate \keepWithTag #'play \piano
  \midi { \context { \Score midiChannelMapping = #'staff } }
}
