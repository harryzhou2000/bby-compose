\version "2.26.0"
\language "nederlands"
\include "articulate.ly"

% The five repeated attacks at the end of A1 give the answering voice its rhythm.
% In \fixed c' unmarked c is middle C. In the lower staff it is C3.
\header {
  title = "Signal and Answer"
  subtitle = "Four statements of the Yamato theme     ·     Piano solo"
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
  % 50–57. The brass cadence opens out into a descending bass line.
  \barNumberCheck #50
  <g ees'>2->\mf <c' ees'>4. <g ees'>8~ |
  q2 <g ees'>4 d'8( ees') |
  <g e'>4.-> <g e'>8~ q2 |
  <g e'>4. q8~ q4 <bes e'>4 | \break
  <aes f'>2\mp( <aes ees'>4 <f d'>) |
  <ees c'>2( <g bes>4 <ees g>) |
  <c aes>4.( bes8 <ees c'>4 aes8 g) |
  <c f>2 <d f>4 d8( f) | \bar "||" \pageBreak

  % 58–61. The falling thirds pass over a rising answer.
  \barNumberCheck #58
  \tempo "Cantando" 4 = 132
  <ees g>4.\mp( aes8 <g bes>4 ees'8 d') |
  <f c'>4.( bes8 <f aes>4 g8 f) |
  <ees g>4( c'8 bes <c aes>4 f8 ees) |
  <b, d>4.( ees8 f4 d8 b,) | \bar "||" \break

  % 62–71. Keep the tenor line light over a continuous broken-chord bass.
  \barNumberCheck #62
  \tempo "II. Con moto" 4 = 136
  r2 r4 g,8-_\mf g,-_ |
  c2-- r8 c-_ d( bes,) |
  c2-- r4 g,8-_ g,-_ |
  c2-- r8 d-_ ees-_ c |
  <ees g>2~ q8 r8 aes( g) | \break
  <c f>2~ q8 f( ees) f |
  <d g>2..--\< r8\! |
  d2--\f bes,-- |
  c1~ | c2.-- r4 | \break
  % 72–76. A1's five Cs and passing G ride the walking bass.
  \barNumberCheck #72
  c8.\mf c16-. c8-. c-. c-_ ees-_ <ees g>8.-> r16 |
  <d f>8 g-. f( ees) d-_ d-_ bes,8 r |
  c8-- c-. c-_ c-. c-_ ees-_ <ees g>8.-> r16 |
  <d bes>8-_ <f bes>4-> <g c'>8-. <d bes>4-_ f8( aes) |
  <ees g>2-- r4 g8-_\f g-_ | \pageBreak
  \barNumberCheck #77
  <ees g c'>2->~ q8 c'-_ d'-_ bes |
  <ees c'>2-- r4 g8-_ g-_ |
  <ees aes c'>2-- r8 ees'-_ d'-_ bes-_ |
  <ees bes>8( <ees aes c'>4.--) r4 aes8\mf g | \break
  <des f>8-_ <c f>4.-- r8 g-. <des aes>4 |
  <c ees g>2-- r4 aes8 g |
  <d f>4.-- ees8-_ f4-_ aes8(\< c'~ |
  c'4 <d g d'>2.\ff)~ | q2-- r2 | \break
  \barNumberCheck #86
  c4\mf c8-_ c-. c-_ ees-_ <ees g>8.-> r16 |
  <d f>8 r f( ees) d-_ d-_ bes,8 r |
  c4 d d4.-- c8 |
  <c f>4 f8 aes <d g>2--\< | \break
  <d g>8\ff <f d'>4. q4-_ <d bes>8. r16 |
  <ees aes ees'>2-- <d f d'>-- |
  <c g c'>1~ | q2..-- r8 | \bar "||" \break
  % 94–97. A1's title call answers over the same moving accompaniment.
  \barNumberCheck #94
  \tempo "Risposta" 4 = 132
  <c' c''>4->\f <c' c''>2 <d' d''>4 |
  <c' c''>2 <g g'>2 |
  <ees' aes' ees''>2->\> <d' fis' d''>-> |
  <c' g' c''>2.\mp g'8( ees') | \bar "||" \pageBreak
  % 98–111. Scarlet Scarf in one unbroken arc.
  \barNumberCheck #98
  \tempo "Lontano, molto legato" 4 = 116
  c4\p( ees <g ees'>2~ |
  <g ees'>4 aes <g ees'>2) |
  f4( ees <g c'>2~ |
  <g c'>2 c2) | \break
  <ees aes c'>2.\mp( bes4 |
  c' bes <c g>2~ |
  q2) aes4( g |
  f2.) c4 | \break
  ees4( aes <c g>2~ |
  q2 f4 ees) |
  <aes, d>2.\< d4 | \break
  <ees g>2\mf d4( ees) |
  c1-- | d4\>( ees bes,2)\p | \bar "||" \pageBreak

  % 112–143. Keep the soprano's TV rhythm. The bass takes up G–G–C a bar later.
  \barNumberCheck #112
  \tempo "III. Invenzione" 4 = 96
  <<
    { \voiceOne
      r2 r4 g8-_\mp g-_ |
      c'2-- r8 c'-_ d'( bes) |
      c'2-- r4 g8-_ g-_ |
      c'2-- r8 d'-_ d'-_ c' | \break
      g'2~ g'8 r8 aes'( g') |
      f'2~ f'8 f'( ees') f' |
      g'2..--\< r8\! |
      d'2--\mf bes2-- |
      c'1~ | c'2.-- r4 | \break
    }
    \\ { \voiceTwo
      ees4\p( d c2) |
      ees4( g8 f ees4 d) |
      ees8( d ees g) f4( d) |
      ees4( g8 aes g4 f8 ees) |
      c'4( bes8 g bes4 aes8 g) |
      b4( c'8 d' c'4 b) |
      c'8( bes g bes c'4 bes) |
      a4( g8 f d4 f) |
      ees4( g8 aes g f ees d) |
      c4( ees8 g) f8( ees d b,) |
    }
  >>
  \oneVoice
  % The low accents group eight quavers as 3+3+2 against the four Cs.
  \barNumberCheck #122
  \tempo "Più mosso" 4 = 106
  <ees c'>8.\mf <g c'>8. <ees c'>8-. c'-_ <g ees'>-_ <bes g'>8.-> r16 |
  <bes f'>8 r <bes f'>( <g ees'>) <f d'>-_ <f d'>-_ <d bes>8 r |
  <ees c'>4-- <f c'>8-_ <g c'>-. <aes c'>-_ <aes d'>-_ <bes g'>8.-> r16 |
  <d' bes'>8-_ <f' bes'>4-> <ees' c''>8-. <d' bes'>4-_ <aes f'>8( <c' aes'>) |
  <bes g'>2-- r4 g'8-_\f g'-_ | \break
  % The held melody leaves the thumb free to answer in contrary motion.
  \barNumberCheck #127
  <<
    { \voiceOne
      c''2->~ c''8 c''-_ d''-_ bes' |
      c''2-- r4 g'8-_ g'-_ |
      c''2-- r8 ees''-_ d''-_ bes'-_ |
      bes'8( c''4.--) r4 aes'8\mf g' | \pageBreak
      \barNumberCheck #131
      f'8-_ f'4.-- r8 g'-. aes'4 |
      g'2-- r4 aes'8 g' |
      f'4.-- ees'8-_ f'4-_ aes'8(\< c''~ |
      c''4 d''2.\ff)~ | d''2-- r2 | \break
    }
    \\ { \voiceTwo
      ees'4\mp( d'8 ees' g'4 f') |
      ees'4( d'8 c' bes4 g) |
      c'8( ees' f' g' aes'4 f'8 ees') |
      d'8( ees'4 c'8) bes4( aes8 g) |
      aes4( c'8 bes aes4 c') |
      bes4( ees'8 d' c'4 bes) |
      aes4( g8 f aes4 c') |
      ees'4( f'8 g' aes'8 g' f'4) |
      g'4( f'8 d' b4 g) |
    }
  >>
  \oneVoice
  % A quiet restatement, then stretto between the two hands on the title.
  \barNumberCheck #136
  \tempo "Sotto voce" 4 = 96
  <ees c'>4\mp c'8-_ c'-. <g c'>-_ <bes ees'>-_ <c' g'>8.-> r16 |
  <bes f'>8 r f'( ees') <f d'>-_ d'-_ <d bes>8 r |
  <<
    { \voiceOne
      c'4 d' d'4.-- c'8 |
      f'4 f'8 aes' g'2--\< |
      g'8\f d''4. d''4-_ bes'8. r16 |
      ees''2-- d''-- |
      c''1~ | c''2..-- r8 | \bar "||" \break
    }
    \\ { \voiceTwo
      ees4\p( f8 g f4 ees) |
      aes4( c' d'8 c' b4) |
      b8( d' f' g' f'4 d') |
      ees'4( aes'8 f' bes'4 f') |
      ees'4( g'8 f' ees' d' c' d') |
      ees'2\>( g'4 c')\! |
    }
  >>
  \oneVoice
  % 144–151. The descending dotted figure gathers weight over a tonic pedal.
  \barNumberCheck #144
  \tempo "Poco a poco marziale" 4 = 112
  <g c' ees'>4.\mp( d'8 <ees c'>4 g) |
  <f aes c'>4.( bes8 <c aes>4 f) |
  <ees g bes>4.( aes8 <c g>4 ees) |
  <b, d f>4.( ees8 <b, d>4 g,) | \break
  \barNumberCheck #148
  \tempo 4 = 124
  <ees g c'>8--\mf q-- q4-- <g c' ees'>4-- <bes d' g'>-- |
  <aes c' f'>4.( ees'8 <f bes d'>4 <f aes c'>) |
  <ees g c'>4.\<( d'8 <d g b>4 <g b d'>) |
  <g c' ees'>2 <f b d'>2\ff | \bar "||" \pageBreak

  % 152–161. Octaves above a sustained dominant and a rising arpeggio.
  \barNumberCheck #152
  \tempo "IV. Con fuoco" 4 = 144
  r2 r4 <g, g>8-_\f q-_ |
  <c g c'>2-- r8 <c c'>-_ <d d'>( <bes, bes>) |
  <c f c'>2-- r4 <g, g>8-_ q-_ |
  <c g c'>2-- r8 <d d'>-_ q-_ <c c'> | \break
  <g bes g'>2~ q8 r8 <aes aes'>( <g g'>) |
  <f c' f'>2~ q8 <f f'>( <ees ees'>) <f f'> |
  <g b g'>2..--\< r8\! |
  <d f d'>2--\ff <bes, d bes>-- |
  <c g c'>1~ | q2.-- r4 | \break
  \barNumberCheck #162
  <c c'>8.\mf <c g c'>8. <c c'>8-. q-_ <ees ees'>-_ <g c' g'>8.-> r16 |
  <f bes f'>8 r <f f'>( <ees ees'>) <d d'>-_ q-_ <bes, bes>8 r |
  <c aes c'>4-- <c c'>8-_ q-. q-_ <d d'>-_ <g bes g'>8.-> r16 |
  <bes bes'>8-_ <bes f' bes'>4-> <c' c''>8-. <bes f' bes'>4-_ <f f'>8( <aes aes'>) | \break
  % Hand exchange at the pickup in 166. The treble becomes the echo.
  <g bes g'>2-- r2 |
  r4 g8\mp( c' ees' g' c'' g') |
  ees'8( c' g ees g c' ees' g') | \break
  \barNumberCheck #169
  c''16-. c''-. c''8-. c''-. c''-. aes'8( ees' c' aes) |
  ees'8( c' aes ees aes c' ees' aes') |
  f'16( aes' f' des' aes des' f' aes') c''8( aes' f' des') | \pageBreak
  g'8( ees' c' g) c'16-. c'-. c'8-. c'-. c'-. |
  f'8( d' aes f aes c' d' f') |
  g'8( c'' g' f' d' b g f) |
  <g b>4-. r \tuplet 6/4 { g''16\<( ees'' c'' g' ees' c') }
  \tuplet 6/4 { g'16( ees' c' g ees c)\! } | \break
  \barNumberCheck #176
  \tempo "Grandioso" 4 = 136
  <c g c'>4\f <c c'>8-_ q-. q-_ <ees ees'>-_ <g c' g'>8.-> r16 |
  <f bes f'>8 r <f f'>( <ees ees'>) <d f d'>-_ q-_ <bes, f bes>8 r |
  <c aes c'>4 <d aes d'> <d aes d'>4.-- <c c'>8 |
  <f c' f'>4 <f f'>8 <aes aes'> <g b g'>2--\< | \break
  \tempo "A piena voce" 4 = 130
  <g g'>8\ff <d' d''>4. <d' d''>4-_ <bes bes'>8. r16 |
  <ees' aes' ees''>2-- <d' f' d''>-- |
  <c' g' c''>1~ | q2..-- r8 | \bar "||" \break
  % 184–191. Five repeated Cs in A1's dotted verse and its closing rhythm.
  \barNumberCheck #184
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
  c16-. c-. c8-. c-. c-. <c ees g>4-. d8( g,) |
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
  g,8. g,16 g,8-. g,-. <g, d g>4-> d8( b,) |
  c,8-.\mf <ees g c'>-. g,-. <ees g c'>-. c-. <ees g c'>-. g,-. <ees g c'>-. |
  bes,,8-. <d f bes>-. f,-. <d f bes>-. bes,-. <d f bes>-. f,-. <d f bes>-. |
  aes,,4-. <c ees aes>-. aes,-. <c ees aes>-. |
  f,4 <c f aes> <g, d f>8-. q-. q-. q-. |
  <g, d g>8->\f r8 r2. |
  r4 <aes, ees aes>4->\ff r <bes, f bes>-> |
  c,8( g, c e g e c g,) |
  c8( e g c' g e d g,) |
  \barNumberCheck #50
  c,8\mp( g, c ees g ees c g,) |
  c8( ees f g bes g ees d) |
  c,8( g, c e g e c g,) |
  c8( e g c' bes g e c) |
  f,8( c f aes bes, f bes aes) |
  ees,8( bes, ees g d g bes g) |
  aes,8( ees aes c' f aes c' aes) |
  g,8( d g a b g f d) |

  \barNumberCheck #58
  ees,8\mp( bes, ees g bes g ees bes,) |
  f,8( c f aes d f aes d) |
  c,8( g, c ees aes, ees aes c) |
  g,8( d g b d' b g d) |
  \barNumberCheck #62
  g,8\mf( d g f d b, g, d) |
  c,8( g, c ees g4 ees8 c) |
  f,8( c f aes f4 c8 aes,) |
  c,8( g, c ees g4 ees8 c) |
  ees,8( bes, ees g bes g ees bes,) |
  aes,,8( ees, aes, c ees aes ees c) |
  g,8( d g bes c g bes g) |
  bes,,8( f, bes, d) g,( d g d) |
  c,8( g, c ees g4 ees8 c) |
  aes,8( ees f ees) g,8( d f b,) |
  \barNumberCheck #72
  c4--\mp ees-- g-- ges-- |
  f4-- d-- bes,-- a,-- |
  aes,4-- c-- ees-- e-- |
  f4-- d-- bes,-- b,-- |
  ees,8( bes, ees g) d( f b, d) |
  \barNumberCheck #77
  c,8\mf( g, c ees) <g bes>4 <ees g>8( d) |
  c,8( g, c ees g ees c g,) |
  aes,,8( ees, aes, c) <ees aes>4 <c ees>8( bes,) |
  aes,8( ees aes bes c' aes ees c) |
  des,8( aes, des f aes f des aes,) |
  c,8( g, c ees g ees c g,) |
  d,8( aes, d f aes f d aes,) |
  g,8( d g c') <g b>4 <d f> |
  g,8( d g b f d b, g,) |
  \barNumberCheck #86
  c,8\mf( g, c ees g ees c g,) |
  bes,,8( f, bes, d f d bes, f,) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  f,8( c f aes) g,( d f b,) |
  g,8\f( d g b f d bes, g,) |
  aes,,8( ees, aes, c) bes,,( f, bes, d) |
  c,8( g, c e g e c g,) |
  c,8( g, c ees g ees d bes,) |
  \barNumberCheck #94
  aes,,8( ees, aes, c ees aes ees c) |
  c,8( g, c ees g ees c g,) |
  ees,8( bes, ees g) d,( a, d fis) |
  c,8\mp( g, c ees g c' g ees) |
  \barNumberCheck #98
  <c g>2\p( <ees g>4 g8 bes) |
  <c g>2( <c aes>4 <ees g>) |
  <f, c>4( <ees g> <c ees g>2~ |
  q2) ees4( g8 ees) |
  aes,4\mp( ees8 aes c'4 aes8 ees) |
  f,4( c8 f <ees g>2) |
  g,8( d g bes d4 ees8 d) |
  f,4( c8 f aes4 f8 c) |
  aes,8( ees aes c' aes4 ees8 c) |
  g,8( d g bes g4 f8 ees) |
  g,8( d f d b,4 d8 b,) |
  c8( ees g bes g4 ees8 g) |
  c,8( g, c ees g4 ees8 c) |
  g,8\>( d g bes f d b, g,)\! |

  \barNumberCheck #112
  c,8\p( g, c ees g f ees d) |
  c,4( g,8 c ees4) g,8-- g,-- |
  c2-- r8 c d( bes,) |
  c4( g,8 c ees4) g,8-- g,-- |
  c4( g,8 c ees8) d-- d-- c |
  g4( d8 f g4) aes8( g) |
  f4( c8 ees f) f( ees) f |
  g,8( d g bes) g,( d g d) |
  c,4-- g,8( c ees g aes f) |
  g,8( d g b) g,( d f g) |
  \barNumberCheck #122
  c,8->\mp g, ees g,-> c ees c-> g, |
  bes,,8-> f, d f,-> bes, d bes,-> f, |
  aes,,8-> ees, c ees,-> aes, c aes,-> ees, |
  bes,,8-> f, bes, c-> f bes f-> bes, |
  ees,8( bes, ees g) d( f b, d) |
  % The bass descends C–B-flat–A-flat. Triplets press against the duple tune.
  \barNumberCheck #127
  \tuplet 3/2 { c,8\mf( g, c } \tuplet 3/2 { ees g c' }
  \tuplet 3/2 { ees' c' g } \tuplet 3/2 { ees c g,) } |
  \tuplet 3/2 { bes,,8( f, bes, } \tuplet 3/2 { d f bes }
  \tuplet 3/2 { d' bes f } \tuplet 3/2 { d bes, f,) } |
  \tuplet 3/2 { aes,,8( ees, aes, } \tuplet 3/2 { c ees aes }
  \tuplet 3/2 { c' aes ees } \tuplet 3/2 { c aes, ees,) } |
  \tuplet 3/2 { g,,8( d, g, } \tuplet 3/2 { d g bes }
  \tuplet 3/2 { aes, ees aes } \tuplet 3/2 { c' aes ees) } |
  \barNumberCheck #131
  des,8( aes, des f aes f des aes,) |
  c,8( g, c ees g c' g ees) |
  d,8( aes, d f aes c' aes f) |
  \tuplet 3/2 { g,8( d g } \tuplet 3/2 { c' g d }
  \tuplet 3/2 { g, d g } \tuplet 3/2 { b g d) } |
  g,4-- d8( g) g,16-. g,-. g,8-. d-. f-. |
  \barNumberCheck #136
  c,4\mp( g,8 c) ees8.( g8. ees8) |
  bes,,4( f,8 bes,) d8.( f8. d8) |
  aes,,8( ees, aes, c) bes,,( f, bes, d) |
  f,8( c f aes) g,( d g b) |
  g,4-> d8( g) g8 d'4. |
  aes,4-> ees8( aes) bes,4-> f8( bes) |
  c,8( g, c ees g c' g ees) |
  c,4( g,8 c ees4 g8 bes) |
  \barNumberCheck #144
  c,8\mp( g, c ees g ees c g,) |
  c,8( aes, c f aes f c aes,) |
  c,8( g, c ees g ees c g,) |
  g,8( d g aes g f d b,) |
  \barNumberCheck #148
  c,4--\mf <g, c ees>-- bes,,-- <bes, d f>-- |
  aes,,8( ees, aes, c d f aes c') |
  g,8\<( d g c' b g f d) |
  <g,, g,>4-> d8( g) <g, d g>2--\ff |
  \barNumberCheck #152
  <g, d g>4.->\f d8( f d b, g,) |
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
  \barNumberCheck #162
  c,8( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  bes,,8( f, bes, aes,16 f,) bes,,8( f, bes, d) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  bes,,8( f, bes, d) bes,8( d f aes) |
  ees,4 <bes, ees g> d,4 g8-_\f g-_ |
  <c g c'>2->~ q8 c'-_ d'-_ bes |
  <c g c'>2-- r4 g8-_ g-_ |
  \barNumberCheck #169
  <c aes c'>2-- r8 ees'-_ d'-_ bes-_ |
  bes8( <c aes c'>4.--) r4 aes8\mf g |
  % A1's F–F–A-flat–C and the three Fs, now under the treble.
  <des f>8-_ f4.-- r8 aes-. c'4 |
  <c g>2-- r4 aes8 g |
  <d f>4.-- f8-_ f4-_ aes8(\< c'~ |
  c'4 <d g d'>2.\ff)~ |
  q2-- r2 |
  \barNumberCheck #176
  c,8\f( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  bes,,8( f, bes, d f d bes, f,) |
  aes,,8( ees, aes, c ees c aes, ees,) |
  f,8( c f aes) <g, f>8-. q-. q-. q-. |
  <g, d g>4->\ff d8( g bes g d bes,) |
  aes,,8( ees, aes, c) bes,,( f, bes, d) |
  c,8( g, c e g c' g e) |
  c,8( g, c ees g ees c g,) |
  \barNumberCheck #184
  c,8\mp( g, c ees) g4-- ees8( c) |
  f,8( c f aes) c'4-- aes8( f) |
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
