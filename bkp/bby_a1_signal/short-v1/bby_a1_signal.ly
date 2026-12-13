\version "2.26.0"
\language "nederlands"
\include "articulate.ly"

% The five repeated attacks at the end of A1 give the answering voice its rhythm.
% In \fixed c' unmarked c is middle C. In the lower staff it is C3.
\header {
  title = "Signal and Answer"
  subtitle = "A concert variation on BBY A1     ·     Piano solo"
  composer = "Themes by Hiroshi Miyagawa"
  arranger = "After the original BBY A1 piano arrangement"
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
  % 9–20. Two ways of singing the departure.
  \barNumberCheck #9
  \tempo "Marziale, in due" 4 = 180
  <g, g>4--\mf g-- <c g c'>2->~ |
  <c g c'>4 c'( d' bes) |
  <c g c'>2. r4 |
  g4-- g-- <c g c'>2->~ | \break
  <c g c'>4 d'( ees' c') |
  <g c' g'>2.-> r4 |
  aes'4( g' <f bes f'>2~ |
  <f bes f'>4) f'( ees' f') | \break
  <g g'>2->\f \tuplet 3/2 { g'4( f' ees') } |
  <d d'>2-- r8 d'8( ees' f') |
  <bes, f bes>2.-> <d f>4 |
  <c g c'>2-> r2 | \bar "||" \pageBreak
  % 21–28. The repeated C grows an extra attack, as in A1.
  \barNumberCheck #21
  c4.\mp c8-. c4-- c-- |
  c4( ees g2->) |
  f4.( g8 f4 ees) |
  d4-. d-. bes,2-- | \break
  <c c'>4.\mf <c c'>8-. <c c'>4-. <c c'>-. |
  <c c'>4( <ees ees'> <g g'>2->) |
  <bes bes'>4-. <bes bes'>2 <c' c''>4-. |
  <bes bes'>2 <f f'>4( <aes aes'>) | \break
  % 29–36. The five taps pass from bass to treble.
  <g c' g'>2->\f g'16-. g'-. g'8-. g'-. g'-. |
  <g c' g'>2 <aes c' aes'>4( <g bes g'>) |
  <f c' f'>2 r4 c'8( d') |
  ees'4( d' c'2) |
  \break
  <aes c' aes'>4-> <g g'> <f c' f'>2~ |
  <f c' f'>4 f'( aes' c'') |
  <g bes g'>2-- \tuplet 3/2 { f'4( ees' d') } |
  <d g d'>2->\> r4 g8(\p f) | \bar "||" \break
  % 37–44. Four remembered bars of Scarlet Scarf, then a reply in contrary motion.
  \barNumberCheck #37
  \tempo "Lontano" 4 = 120
  c4\p( ees <g ees'>2~ |
  <g ees'>4 aes <g ees'>2) |
  f4( ees <g c'>2~ |
  <g c'>2 c4) r | \break
  ees'4( c' g2~ |
  g4 aes8 bes c'4 bes) |
  \tempo 4 = 132
  <c aes>4.( g8 f4 ees) |
  d8\<( ees f aes g f d b,)\! | \bar "||" \pageBreak
  % 45–52. The left hand takes the tune, the right hand waits for its gaps.
  \barNumberCheck #45
  \tempo "Con moto" 4 = 144
  r2\mp g8( c' ees' g') |
  c''8( g' ees' c' d' f' bes' d'') |
  c''16-. c''-. c''8-. c''-. c''-. g'8( ees' c' g) |
  r4 g8( bes c' ees' aes' g') | \break
  g'8( ees' c' g ees' d' bes g) |
  c'16-. c'-. c'8-. c'-. c'-. <ees g>4-. r |
  \tuplet 6/4 { g''16\mf( ees'' c'' g' ees' c') }
  \tuplet 6/4 { aes'16( f' c' aes f c) } f8( aes c' f') |
  <g d' g'>4->\< d'16( ees' f' g' aes'8) f'-. d'-. b-.\! | \break
  % 53–64. The two title calls meet. The last half-bar is silence.
  \barNumberCheck #53
  \tempo "Grandioso" 4 = 144
  <c g c'>2->\f <c g c'>4-. <c c'>-. |
  <c c'>4 <ees ees'> <g c' g'>2-> |
  <f f'>4.( <g g'>8 <f c' f'>4 <ees ees'>) |
  <d d'>4-. <d d'>-. <bes, f bes>2-- | \break
  <c g c'>2-> <ees bes ees'> |
  <d a d'>2. <bes, f bes>4 |
  <ees bes ees'>2 <aes ees' aes'> |
  <g d' g'>4-> r8 <d' d''>8-> <d' d''>4-- <bes bes'>4-. | \break
  <c' g' c''>4->\ff <c' c''>2 <d' d''>4 |
  <ees' aes' ees''>2-> <d' fis' d''>-> |
  <c' g' c''>2.-> r4 |
  <c' c''>16-> <c' c''> <c' c''>8-. <c' c''>-. <c' c''>-> r2 \bar "|."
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
  r2 <c, g,>4-.\mf r |
  r2 c8( g bes g) |
  c16-. c-. c8-. c-. c-. g,4-. bes,-. |
  c4-. g,-. <c, g,>-. r |
  r4 <g bes>4( <aes c'> <f aes>) |
  <ees bes>2-> d'4( d'8 c') |
  <f, c>4-. <c aes>-. <bes, f>-. r |
  d4-. bes,-. ees-. f-. |
  <g, d>4-.\mf d-. g,4-. b,-. |
  d16-. d-. d8-. d-. d-. a,4-. d-. |
  bes,4-. f-. <bes, aes>-. g,-. |
  <c, g, c>2-> r4 g,8-. g,-. |
  \barNumberCheck #21
  c4-.\p g-. c-. g-. |
  c4-. f-. c-. f-. |
  bes,4. f8 bes,4-. g-. |
  bes,4-. f-. g,8( bes, d f) |
  aes,4-.\mp ees-. aes,-. ees-. |
  c4-. ees-. g-. ees-. |
  <bes, f>4-. bes16-. bes-. bes8-. bes-. bes-. <aes, ees>4-. |
  <g, d>4-. <d f>-. <f, c>-. <bes, f>-. |
  \barNumberCheck #29
  c,8\mf( g, c ees g ees c g,) |
  c,16-. c,-. c,8-. c,-. c,-. f,4-. g,-. |
  aes,8( ees aes c' bes aes f ees) |
  g,4-. d-. g,16-. g,-. g,8-. g,-. g,-. |
  f,8( c f aes c' aes f c) |
  aes,8( ees aes c' ees' c' aes ees) |
  ees,8( bes, ees g bes g ees bes,) |
  g,4-. d-. g,8\>( d f b,)\! |
  \barNumberCheck #37
  <c g>2\p <ees g>~ |
  <ees g>2 <ees g> |
  <f, c>4 <ees g> <c ees g>2~ |
  <c ees g>2 c16-. c-. c8-. c-. c-. |
  aes,4( c ees2) |
  f,8( c f aes) r4 f |
  <bes, f>2( <aes, ees>) |
  g,4 g16-. g-. g8-. <g, f>4-. r |
  \barNumberCheck #45
  <g, g>4--\f g-- <c g c'>2->~ |
  <c g c'>4 c'( d' bes) |
  <c g c'>2. r4 |
  <g, g>4-- g-- <c g c'>2->~ |
  <c g c'>4 ees'( d' bes) |
  <c g c'>2. r4 |
  <f, c>4-. <aes, ees>-. <f, c>-. <aes, ees>-. |
  g,16-. g,-. g,8-. g,-. g,-. <g, d>4-. <g, f>-. |
  \barNumberCheck #53
  c,8\mf( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  c,8( g, c ees g ees c g,) |
  bes,,8( f, bes, aes,16 f,) bes,,8( f, bes, d) |
  g,8( d g f16 d) g,4-. g-. |
  aes,,8( ees, aes, c ees c aes, ees,) |
  d,8( a, d fis a fis d a,) |
  ees,8( bes, ees g aes, ees aes c') |
  <g, d g>4-> r4 r2 |
  c,16\ff( g, c ees g8) ees-. c-. g,-. <bes,, bes,>4-. |
  ees,8( bes, ees g) d,( a, d fis) |
  c,8( g, c ees g c') r4 |
  c'16-> c' c'8-. c'-. c'-> r2 |
}

piano = \new PianoStaff <<
  \new Staff = "Right" \with { midiInstrument = "acoustic grand" } \upper
  \new Staff = "Left" \with { midiInstrument = "acoustic grand" } \lower
>>
\score {
  \piano
  \layout {
    indent = 0
    \context { \Score \override BarNumber.break-visibility = ##(#f #f #t) }
  }
}
\score {
  \articulate \piano
  \midi { \context { \Score midiChannelMapping = #'staff } }
}
