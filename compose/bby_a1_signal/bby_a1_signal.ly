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

% The second reading leaves the replies to the orchestra's other players.
withReply =
#(define-music-function (solo reduction) (ly:music? ly:music?)
   (if (defined? 'bby-reduction) reduction solo))

global = { \key c \minor \time 4/4 }
upper = \fixed c' {
  \global
  \tempo "Scintillante" 4 = 120
  % 1–8. Scintillante from the first edition. Let the last C decay before the brass.
  r2 r4 \ottava #1 \tuplet 6/4 { g''16\p( ees'' c'' g' ees' c') } \ottava #0 |
  g16( c' ees' g' c'' g' ees' c') aes( c' ees' aes' c'' aes' ees' c') |
  bes16( d' f' bes' d'' bes' f' d') g( b d' g' aes' g' f' d') |
  <ees g c'>4->\mf r8 g'16( f' ees'8) d'16( c' b8) g-. | \break
  c'16\mp( g' ees' c' g' ees' c' g) aes( c' f' aes' c'' aes' f' c') |
  d'16( f' bes' d'' c'' bes' aes' f') ees'( g' c'' ees'' d'' c'' g' ees') |
  \tuplet 6/4 { d''16\<( c'' bes' aes' g' f') }
  \tuplet 6/4 { ees'16( d' c' bes aes g) } <d aes d'>4->\f <d g b>8-. r |
  <ees g c'>4--\p g8( ees c4) r4 | \break

  % 9–18. The upper note is the TV trumpet. Keep the lower calls audible.
  \barNumberCheck #9
  \tag #'print { \tempo "I. Fanfara" 4 = 126 }
  <bes, f bes>4->\f <bes, f bes>-- <ees bes ees'>-> <d' g'>16( f' <bes ees'>8) |
  <f bes f'>4-- <bes d' bes'>2-> <d' bes'>8(\mf <bes aes'>) |
  <f bes>8-_ <g ees'>-_ <bes g'>-_ <d' bes'>-_ <d' f' d''>4->\f <ees' ees''>16( <d' d''> <ees' ees''> <d' d''>) |
  <bes d' bes'>2->~ q8 r8 <b f' b'>4-> | \break
  <c' ees' c''>4-> <g' bes'>8-. <ees' aes'>-. <bes d' bes'>4-> <bes g'>-_ |
  <aes c' aes'>4-> <b g'>8-. <b f'>-. <g c' g'>4-> <g ees'>-_ |
  % Four G–C–D calls, the last one over the rising inner part.
  \barNumberCheck #15
  \ottava #1
  <g g'>16( <c' c''> <d' d''>->) r <g g'>( <c' c''> <d' d''>->) r
  <g g'>( <c' c''> <d' d''>)
  << { g'16( c''8 d''16->) ees''32[ f''] }
     \\ { c'16[( ees'32 f' g' bes']) s8 } >> | \break
  % Answer on D–F–G. Let the strings glint in the first two gaps only.
  % Carry the fourth D across beat four.
  \barNumberCheck #16
  <d' d''>16\mf( <f' f''> <g' g''>->) \tiny aes''32( g'') \normalsize
  <d' d''>16( <f' f''> <g' g''>->) \tiny aes''32( g'') \normalsize
  <d' d''>16( <f' f''> <g' g''>) <d' d''>~ q( <f' f''>\< <g' g''>->\!) r |
  \tag #'print { \tempo "Marziale" 4 = 131 }
  % Hold G above E-flat–D–C–B–C. Release both before the two pickups.
  << { g''1\f~ | \pageBreak
       \barNumberCheck #18 g''4 \ottava #0 r8 <d f b>-.\mp r <ees g c'>-. g8-_ g-_ }
     \\ { ees''4( d'' c'' b' | c''4) s2. } >> |
  <ees g c'>2-- r8 c'-_ <f d'>( bes) |
  << { \voiceOne c'2-- r4 g8-_ g-_ }
     \\ { \voiceTwo aes4.( g8 f4) r4 } >> \oneVoice |
  <g c'>2-- r8 d'-_ <g ees'>-_ c' | \break
  % Echo the left hand's C–B-flat–A-flat in 20 under the long G.
  \withReply {
    << { \voiceOne g'2\mf~ g'8 r8 }
       \new Voice { \voiceTwo bes4 ees'8( d' des'4) } >> \oneVoice
  } { <bes g'>2\mf~ q8 r8 }
  <c' aes'>( <bes g'>) |
  <aes f'>2~ q8 f'( ees') <aes f'> |
  % The two triplets climb chromatically under the long G, matching TV bar 16.
  << { \voiceOne g'2..--\< r8\! }
     \\ { \voiceTwo \tuplet 3/2 { b4( <a c'> <bes des'> } \tuplet 3/2 { <b d'> <c' ees'> <cis' e'>) } } >> \oneVoice |
  <bes d'>2--\mf <d bes>-- |
  << { \voiceOne c'1~ | c'2.-- r4 }
     \\ { \voiceTwo \withReply {
            % Let the same F resolve to E, then E-flat, under the pedal point.
            g4.\mp( f8 e g bes g) | ees4 d8( g f ees) r4 }
          { g2\mp e8( g bes g) | ees4 g8( ees c4) r4 } } >>
  \oneVoice \break
  % 28–32. Shape the dotted turns above the gently rising offbeats.
  \barNumberCheck #28
  <ees c'>8.\mp c'8. <g c'>8-. c'-_ <g ees'>-_ <g g'>8.-> r16 |
  <bes f'>8. g'16 f'8( ees') <f d'>-_ q-_ bes8 r |
  c'4-- c'8-_ c'-. c'-_ <aes ees'>-_ <g g'>8.-> r16 |
  <d' bes'>8-_ <f' bes'>4-> <g' c''>8-. <d' bes'>4-_ f'8( aes') |
  \withReply {
    << { \voiceOne g'2-- r4 }
       \new Voice { \voiceTwo <bes ees'>4 bes8.( bes16 b4) } >> \oneVoice
  } { <bes ees' g'>2-- r4 }
  g'8-_\mf g'-_ | \break
  \barNumberCheck #33
  << { \voiceOne c''2->~ c''8 c''-_ d''-_ bes' }
     \\ { \voiceTwo ees'4\mp( g'8 ees' c'4) f'4 } >> \oneVoice |
  <g' c''>2--\mf <c' ees'>4-- g'8-_ g'-_ |
  <aes' c''>2-- c'8 ees''-_ <f' d''>-_ bes'-_ |
  bes'8( <ees' c''>4.--) r4 <c' aes'>8\mp g' |
  <aes f'>8-_ <aes f'>4.-- r8 aes'-. <f' c''>4 | \pageBreak
  \barNumberCheck #38
  <ees' g'>2-- \withReply { c'16( ees' f' g') } { g8( c') }
  <c' aes'>8 g' |
  <aes f'>4.-- ees'8-_ <aes f'>4-_
  << { \voiceOne aes'8(\< c''~ | c''4 d''2.\f)~ | d''2-- r2 }
     \\ { \voiceTwo c'8 ees'~ | ees'4 g'4\mp f'8. g'8. f'8 |
          \withReply { g'4( f'8 ees' d'4) r4 } { g'4 f' d'8-. r8 r4 } } >> \oneVoice | \break
  % Leave the title turn clear, then bring the bass back under B-flat.
  <ees c'>4\mf c'8-_ c'-. c'-_ <g ees'>-_ <g g'>8.-> r16 |
  <bes f'>8. g'16 f'8( ees') <f d'>-_ q-_ bes8 r |
  <ees c'>4 d' <aes ees'>4.-- c'8 |
  <aes f'>4 f'8 <c' aes'>
  \withReply {
    << { \voiceOne g'2-- }
       \new Voice { \voiceTwo b4\<( d'8 f'\!) } >> \oneVoice
  } { <b g'>2--\< } | \break
  <g g'>8\f <d' d''>4 <ees' ees''>8 <d' d''>4-_ <bes bes'>8. r16 |
  \withReply {
    << { \voiceOne ees''2-- d''-- }
       \new Voice { \voiceTwo ees'4( aes' d' f') } >> \oneVoice
  } { <ees' ees''>2-- <d' d''>-- } |
  << { \voiceOne c''1~ | c''2..-- r8 }
     \\ { \voiceTwo <e' g'>4.\mp g'8~ g'2 | e'4.( d'8 c'2) } >>
  \oneVoice \break
  % The bass descends C–B-flat–A-flat–G. Echo D–E-flat–C–G above it.
  \barNumberCheck #50
  <g ees'>2\mf( <bes d'>4 <g c'>) |
  <f d'>4.( ees'8 <g c'>4 <d g>) |
  <ees c'>2\mp( <ees bes>4 <ees aes>) |
  <e g>4.( c'8~ c'4 <e bes>) | \break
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

  % 62–71. Sing above the bass octaves. Save the weight for the cadence.
  \barNumberCheck #62
  \tempo "II. Con moto" 4 = 136
  r2 r4 g,8-_\mp g,-_ |
  c2-- r8 c-_ d( bes,) |
  c2-- r4 g,8-_ g,-_ |
  c2-- r8 d-_ ees-_ c |
  <ees g>2~ q8 r8 aes( g) | \break
  <c f>2~ q8 f( ees) f |
  << { \voiceOne g2..--\< r8\! }
     \\ { \voiceTwo d4( ees d c) } >> \oneVoice |
  d2--\mf bes,-- |
  c1~ | c2.-- r4 | \break
  % 72–76. Keep A1's five Cs and the dotted turn light over the march.
  \barNumberCheck #72
  c8.\mp c16-. c8-. c-. c-_ ees-_ <ees g>8.-> r16 |
  <d f>8. g16 f8( ees) d-_ d-_ bes,8 r |
  c8-- c-. c-_ c-. c-_ ees-_ <ees g>8.-> r16 |
  <d bes>8-_ <f bes>4-> c'8-. <d bes>4-_ f8( aes) |
  <ees g>2-- r4 g8-_\mp g-_ | \pageBreak
  % 77–80. Put the weight of the second C in both hands together.
  \barNumberCheck #77
  <g c'>2--~ q8 c'-_ d'-_ bes |
  <ees c'>2-- r4 g8-_ g-_ |
  c'2-- r8 ees'-_ d'-_ bes-_ |
  bes8( <ees c'>4.--) r4 aes8\mp g | \break
  f8-_ <aes, f>4.-- r8 aes-. <f c'>4 |
  <ees g>2-- r4 aes8 g |
  <d f>4.-- ees8-_ f4-_ aes8(\< c'~ |
  c'4 <g d'>2.\f)~ | q2-- r2 | \break
  \barNumberCheck #86
  c4\mf c8-_ c-. c-_ ees-_ <ees g>8.-> r16 |
  <d f>8. g16 f8( ees) d-_ d-_ bes,8 r |
  c4 d ees4.-- c8 |
  <c f>4 f8 aes <d g>2--\< | \break
  g8\f d'4 ees'8 d'4-_ bes8. r16 |
  <aes ees'>2-- <f d'>-- |
  <ees c'>1~ | q2..-- r8 | \bar "||" \break
  % 94–97. A1's title call answers over the same moving accompaniment.
  \barNumberCheck #94
  \tempo "Risposta" 4 = 132
  <c' c''>4--\mf c''2 <f' d''>4 |
  <g' c''>2 g'2 |
  % Each half now lasts a whole bar of the preceding march.
  \tempo "Largamente" 4 = 66
  <aes' ees''>2--\> <fis' d''>2-- |
  <g' c''>2--\p g'4( ees') | \bar "||" \pageBreak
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

  % 112–143. One stream of semiquavers. Follow the tenuto notes across the staves.
  \barNumberCheck #112
  \tempo "III. Onde" 4 = 96
  \tag #'print { \mark \markup \italic "il canto fra le due mani" }
  r2 ees16\mp( g c' ees' d' bes g d) |
  c2-- g16( c' ees' g' f' d' bes f) |
  c2-- f16( aes c' f' ees' c' bes d') |
  c'2-- g16( c' g' f' ees' g' ees' c') | \break
  g2-- bes16( ees' g' bes' aes' ees' g' ees') |
  f'2--~ f'8 c'16( aes' g' ees' aes' c') |
  g2--\< bes16( ees' g' bes' g' ees' bes g) |
  d2--\mf f16( bes d' f' d' bes g d) | \break
  c'2-- ees16( g c' ees' g' ees' c' g) |
  f16( ees d c) <b, d>4 <d f> <b, f> |
  % Keep the first four Cs together. On their return the left catches the third C.
  \barNumberCheck #122
  \tempo "Più mosso" 4 = 106
  c8.--\mf c8.-- c8-- c-- ees-- g4-- |
  f8.-- g16-- f8-- ees-- f16( bes d' f' d' bes f d) |
  c'4-- c'8-- aes16( c' ees' aes' c'' aes' ees' c') aes( ees') | \break
  bes8-- bes4-- c'8-- bes16--( f' d' bes) f8-- aes-- |
  g2-- g16( bes ees' g') g'8-- g'-- |
  % Let the high C fall an octave onto the left thumb at the reattack.
  \barNumberCheck #127
  c''2--\f g'16( ees' g' c'' bes' f' <bes d'>-- f') |
  c'4-- r8 g16( bes d' f' bes' f') g8-- g-- | \break
  c'2-- ees'16( aes' c'' aes' bes' f' d' bes) |
  bes8-- c'4.-- ees'16( c' aes c') aes8--\mf g-- |
  f'8-- f'4.-- aes16( c' f' aes' f' aes' c'' f') |
  g2-- g16( c' ees' g' ees' c' ees' c') | \break
  f'4.-- ees'8-- f'4-- aes'8--\< c''--~ |
  c''4 <f' d''>2.--\ff~ |
  q2 f'16( d' b g f d g b) | \bar "||" \pageBreak
  % Pass the repeated C down. The two Gs before the title answer an octave apart.
  \barNumberCheck #136
  \tempo "Pesante" 4 = 96
  % The fanfare answers the left thumb. G–C–D here, D–F–G one bar later.
  c'4--\mf c'8-- c'-- g16( c' d' ees' g' ees' c' ees') |
  f'8.-- g'16-- f'8-- ees'-- d'16( f' g' f' d' bes f d) |
  c4-- d-- aes16( c' ees' aes' ees' c' aes ees) |
  f4-- f8-- aes-- b16\<( d' g' b' d'' b' g' d') | \break
  g'8--\f d''4-- ees''8-- <d' d''>4-- <bes bes'>4-- |
  <ees' ees''>2-- <d' d''>-- |
  c''4.-- r8 g16( c' ees' g' c'' g' ees' c') |
  g16\>( ees c g,) <c ees>4 <ees g> <g c'>\mp | \bar "||" \break

  % 144–151. The sixth grows out of the last C minor arpeggio in Onde.
  \barNumberCheck #144
  \tempo "Sviluppo. Sotto voce" 4 = 96
  g8\p( ees'4. d'8 c' bes g) |
  <ees c'>2( <f bes>4 <ees aes>8 g) |
  f8( des'4. c'8 bes aes f) |
  <d bes>4.( c'8) <f aes>4( <d f>8 bes,) | \break
  \barNumberCheck #148
  \tag #'play { \tempo 4 = 101 }
  g8\mp( ees'4. d'8 bes g ees) |
  aes8( f'4. ees'8 c' aes f) |
  d16-.\< d-. d8-. <f bes>-. <aes d'>-. <g ees'>4( <f d'>) |
  <bes ees'>2\mf( \tag #'play { \tempo 4 = 88 } des'8\> bes g ees)\! | \break

  % 152–159. A new phrase in groups of three, three and two eighths.
  \barNumberCheck #152
  \key aes \major
  \tempo "Cantabile" 4 = 108
  <ees c'>4.\p( ees' <g bes>4 |
  <ees bes>4. des'8~ des'4 c'8 bes) |
  \tag #'play { \tempo 4 = 112 }
  <aes c'>4.( <aes f'> <aes ees'>4 |
  <g ees'>2) r8 ees'8( f' g') | \break
  \tag #'play { \tempo 4 = 104 }
  <aes aes'>4.\mp( f'8~ f'4 <f' bes'>4 |
  <ees' aes'>4. ees'8~ ees'4 c'8 bes) |
  <f des'>4.( f' <bes des'>4 |
  \tag #'play { \tempo 4 = 110 }
  <g bes>4. aes8~ aes4 g8 ees) | \pageBreak

  % 160–167. Five short strokes interrupt the sixth. Exchange roles every bar.
  \barNumberCheck #160
  \key c \minor
  \tempo "Agitato" 4 = 120
  c'16\mp( aes' g' f' c' aes f aes) c'8-. <aes f'>4( <g ees'>8) |
  f16-. f-. f8-. <f bes>-. <bes des'>-. f'16( des' bes f des f bes des') |
  \tag #'play { \tempo 4 = 126 }
  bes16( g' f' ees' d' ees' c' g) bes8-. <g ees'>4( <f des'>8) |
  ees16-. ees-. ees8-. <ees aes>-. <aes c'>-. ees'16( c' aes ees f g f ees) | \break
  \barNumberCheck #164
  \tempo 4 = 132
  aes16\mf( f' ees' des' aes f des f) aes( des' f' aes' f' des' aes f) |
  d16( f aes b d' f' d' b) aes( f d f aes b d' f') |
  <g e'>8-> g16( c' e' g' c'' g') <bes e'>8-> g16( bes c' e' g' bes') |
  <aes f' aes'>4-> c'16( aes' g' f') \tag #'play { \tempo 4 = 116 } <aes c' f'>4( <g bes e'>) | \break

  % 168–175. The singing rhythm returns above the running bass.
  \barNumberCheck #168
  \tempo "Con fuoco" 4 = 136
  <c' aes' c''>4.\f <f' c'' f''> <c' f' aes'>4 |
  <bes des' f'>4. <des' f' bes'> <aes des' f'>4 |
  g16( ees' d' c' bes g ees g) bes( ees' g' bes' ees'' bes' g' ees') |
  % C–D–E-flat–C in the middle of the new 3+3+2 rhythm.
  << { \voiceOne c''4.( aes'8~ aes'4 ees') }
     \\ { \voiceTwo c'4( d' ees' c') } >> \oneVoice | \break
  <f aes des'>8-. aes16( des' f' aes' des'' aes') <des' f' aes'>8-. f'16( des' aes f des f) |
  <aes c' f'>4. <bes d' aes'>8~ q4 <d' f' bes'>4 |
  \tag #'play { \tempo 4 = 126 }
  <b d' g'>16-.\< q-. q8-. <d' f' b'>-. <f' b' d''>-. <g' c'' ees''>4-> <f' b' d''>-> |
  \tag #'play { \tempo 4 = 112 }
  <ees' aes' c''>4->\ff ees''16( c'' aes' ees')
  \tag #'play { \tempo 4 = 92 } c'8\>( aes ees c)\! | \pageBreak

  % 176–183. The second idea, now in the low voice. The upper answers lengthen.
  \barNumberCheck #176
  \tempo "Lontano" 4 = 80
  r8\pp ees'16( aes' c''8 ees''~ ees''4) <des' g'>8( bes') |
  <c' f'>4.( g'8 f') c'16( f' ees'8 c') |
  <aes des' f'>4.( aes'8 <bes des'>4) r8 f8 |
  g8( ees'4. d'4 c'8 bes) | \break
  \barNumberCheck #180
  \tempo "Poco più mosso" 4 = 92
  <f aes>4.( des' <aes c'>4) |
  <f b>4.( d'8) f'8( d' aes f) |
  \tag #'play { \tempo 4 = 101 }
  % The ascent curls around C–D–E-flat–C before the prelude falls away.
  g16\mp( c' d' ees' c' g' c'' ees'')
  \tag #'play { \tempo 4 = 87 }
  \tuplet 6/4 { g''16( ees'' c'' g' ees' c') }
  \tuplet 6/4 { ees'16( c' g ees c g,) } |
  <b, d>2( \tag #'play { \tempo 4 = 75 } f8 ees d b,) | \break

  % 184–191. Break the leap into shorter and shorter entries over low G.
  \barNumberCheck #184
  \tempo "Stringendo" 4 = 108
  g8\p( ees'4. d'8 c' bes g) |
  aes8( f'4. ees'8 d' c' aes) |
  \tempo 4 = 120
  g8\mp( ees' d' c') aes( f' ees' d') |
  b8( g' f' d') c'( aes' g' ees') | \break
  \barNumberCheck #188
  \tempo 4 = 132
  d'16\mf( b' aes' g' f' d' b d') f'( d' b aes f d b, d) |
  ees16( c' bes aes g ees c ees) f( d' c' b f g f d) |
  \tempo 4 = 144
  g16-.\< g-. g8-. <g c' ees'>-. <c' ees' g'>-. <d' f' aes'>4-> <f' aes' b'>-> |
  <f' b' d''>4->\ff \tuplet 6/4 { b'16( aes' f' d' b aes) }
  <b, d f>4--\p r4 | \bar "||" \pageBreak

  % 192–200. Keep the two calls and their quick high answers distinct.
  \barNumberCheck #192
  \tempo "IV. Ritorno" 4 = 144
  <g, g>4->\mf q <c c'>2~ |
  q4 << { \voiceOne c'4( d' bes) } \\ { \voiceTwo ees8( g f4 d) } >> \oneVoice |
  <c c'>4-> c''8\p( bes' g'' f''16 ees'' d''8) d''16-. d''-. |
  <g, g>4->\mf q <c c'>2~ |
  q4 << { \voiceOne d'4( ees' c') } \\ { \voiceTwo f8( bes g4 ees) } >> \oneVoice | \break
  <g g'>4-> c''8\p( g' ees'' d''16 c'' bes'8) bes'16-. bes'-. |
  <c' aes'>4( <bes g'> <aes f'>) aes'8( f' |
  aes'8 g'16 f') <c' f'>4( <bes ees'> <aes f'>) |
  <g g'>4-> f'8( ees' f' g' g') g'16-. g'-. | \break
  \barNumberCheck #201
  % The sixth under the held notes returns on beat three of 206.
  << { \voiceOne d'1-- | bes-- | c'-- }
     \\ { \voiceTwo d4\mp f8( bes a4 g) |
          bes,8( g4. f8 ees d bes,) | c4.( ees8~ ees4 g) } >> \oneVoice |
  r2 r4 ees16\p( g c' g') | \break

  % The thumb leaves the third C to the bass and rejoins on the fourth.
  \barNumberCheck #205
  << { \voiceOne g4.^\markup \italic "ben ritmato"( g8~ g4 g) }
     \\ { \voiceTwo c4.\mf( c8 ees4 c) } >> \oneVoice |
  <c g c'>4( <ees bes> g8 ees') c''8-.\p c''-. |
  << { \voiceOne d'4.( bes8~ bes4 g) }
     \\ { \voiceTwo f4.\mp( g8 f4 ees) } >> \oneVoice |
  <d f>4( <d f> <bes, f>8 d') bes'\p( aes') | \break
  % The Gs take the rhythm of the Cs. Bring out C–E♭–G above them in 210.
  \barNumberCheck #209
  << { \voiceOne c'4.( ees'8~ ees'4 c') }
     \\ { \voiceTwo g4.\mp( g8 g4 g) } >> \oneVoice |
  <g c'>4( <bes ees'> <c' g'>8 ees') c''\p( ees'') |
  <d' f'>4\mp( <d' bes'> f'8 d' <ees' g'>4) |
  f'4( d'8 c'~ c'4 ees') | \break
  \barNumberCheck #213
  <g d'>8\mf c16( g bes d' c' bes c' bes aes g f ees d c) |
  r2 r4 g8\pp( ees') | \break

  % Both hands pick out G–G–C inside the rocking fifth.
  \barNumberCheck #215
  << { \voiceOne c'8( g' c' g' ees' g' c'' g') }
     \\ { \voiceTwo g4\mf( g c'2) } >> \oneVoice |
  << { \voiceOne g'8( c'' g'4~ g'4 f') }
     \\ { \voiceTwo r4 c'4( d' bes) } >> \oneVoice |
  <g c'>8( ees'4 d'16 c' bes8 g c' ees') |
  << { \voiceOne g'4.( ees'8~ ees'4) c''8( bes') }
     \\ { \voiceTwo g8( c' g bes c' g ees' c') } >> \oneVoice | \break
  << { \voiceOne g'4( bes'8 g' f'4 d') }
     \\ { \voiceTwo c'8( g ees' bes d' c' bes f) } >> \oneVoice |
  c'8( g ees' g' ees'4 d'8 c') |
  <c' aes'>8\mp( c'' g' ees' f'4 ees'8 c') |
  f'8( ees' f' c' aes' ees' c'' aes') | \break
  \barNumberCheck #223
  << { \voiceOne g'4.( c''8~ c''4) aes'8( g'16 aes') }
     \\ { \voiceTwo c'8( bes c' ees' g' ees' c' ees') } >> \oneVoice |
  g'8\<( ees' f' c' f' aes' ees' g') |
  f'8( c' f' g' aes' bes' c'' bes'16 c'') |
  d''4->\mf c''8( g' d'' a' d'' b') | \break

  % 227–230. The right thumb picks up the march. The descant folds into it.
  \barNumberCheck #227
  << { \voiceOne c'4.\mp( bes8~ bes4 g) |
       g8( c'4.~ c'8 bes c' ees') |
       c'4.( bes8 d'4 g) |
       f8( bes4. aes8 f d f) }
     \\ { \voiceTwo c2-- c4-- c-- |
          c4-- ees-- g2-- |
          f4.-- g8-- f4-- ees-- |
          d4-- d-- bes,2-- } >> \oneVoice | \pageBreak
  \barNumberCheck #231
  % Bring the tune to the surface. Let the suspended C resolve inside the G.
  << { \voiceOne c'2--\mf d'-- | ees'2.-- c'4-- | f'4--\< f'-- aes'2-- | g'1--\! }
     \\ { \voiceTwo ees4.( g8 f4 bes) | g8( bes4. g4 aes) |
          aes4.( c'8~ c'4 ees') | <g c'>2( <g b>) } >> \oneVoice | \break
  \barNumberCheck #235
  <g g'>4\f( <d' g' d''>2 <ees' ees''>4 |
  <d' d''>2 <bes bes'>) |
  % One last sixth inside the high E-flat.
  << { \voiceOne ees''1-- } \\ { \voiceTwo ees'8( c''4. bes'4 aes') } >> \oneVoice |
  << { \voiceOne d''1-- } \\ { \voiceTwo <d' fis'>2( <d' f'>) } >> \oneVoice | \break
  <c' g' c''>1->\ff~ | q1 |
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
  <bes, f>4--\mf <bes, f>-- <bes, g>-- <bes, f>8( <bes, g>) |
  bes,4-. <f bes d'>-. bes,-. <d f bes>-. |
  % Keep the fifth open under the trumpet’s E-flat–D turn.
  bes,4-. <ees g bes>-. bes,-. <bes, f>8( <f bes>) |
  <bes, f>4-. bes,8( f bes d') <g, d f>4-> |
  <aes, ees>4 <g, ees>8 <ges, ees> <g, d>4 <g, d> |
  <f, c>4 <g, d f>8 q <ees g>4 <c g> |
  % TV 0:12. Low G for the kick, short replies for the snare.
  \barNumberCheck #15
  <g,, g,>16->\f <c g>-. q-. r <g, c g>8-> <g d'>-.
  <g,, g,>8-> <d g>16-. <g, d g>->~ q <g c'>-. <g, d g>8-. |
  <g, d g>16-> <g b d'>-. r8 <g, g>16-> <g b d'>-. r8
  <g, d f>8.-> <g, d g>8-> <d f b>16-. <g, d g>8-> |
  <c, g, c>8->\f <ees g c'>-. <g, g>-- <d g b>-. <c, c>-> <ees g c'>-. <g, g>-- <d g b>-. |
  \barNumberCheck #18
  <c g>8-> <c ees g>-. g,4--\> <c g>-- <g, d>8\p r8 |
  c,8( g, c <ees g>) c-- <ees g>-. bes,-- <d f>-. |
  f,8( c c' bes) aes4 g,8( d) |
  c,8( g, c <ees g>) g,-- <d g>-. c-- <ees g>-. |
  ees,8( bes, ees g) <bes des'>4 c'8( bes) |
  aes,8( ees aes c') f( c ees f) |
  \tuplet 3/2 { <g, d>4\mp( <f, c> <ges, des> }
  \tuplet 3/2 { <g, d> <aes, ees> <a, e>) } |
  bes,8( f bes f) g,( d g d) |
  c,8( g, c g c' g c g,) |
  c16-. c-. c8-. c-. c-. <ees g>4-. d8( g,) |
  \barNumberCheck #28
  c,8--\mp <ees g>-. g,-- <ees g>-. c-- <g c'>-. g,-- <ees g>-. |
  bes,8-- <f bes>-. f-- <bes f'>-. bes,-- <d f>-. f( d) |
  aes,8-- <ees aes>-. ees-- <aes c'>-. aes,-- <c' ees'>-. ees-- <g c'>-. |
  bes,8-- <f bes>-. f-- <bes d'>-. bes,-- <d' f'>-. d( f) |
  ees,8( bes, ees g) g,( d) <b, f>4 |
  \barNumberCheck #33
  c,8\mp( g, c ees) g( ees) bes,( f) |
  c,8( g, c ees) g( c' d' bes) |
  aes,8( ees aes c') ees'( c') bes,( f) |
  ees8( aes c' ees') aes( f ees c) |
  des,8( aes, des f) aes( c' f' c') |
  \barNumberCheck #38
  c,8( g, c ees) g( c' f ees) |
  d8( f aes c') f( aes c' aes) |
  g,8( c d g) b4 d8( f) |
  g,8. d16 g8( b) d'4-- d8( b,) |
  c,8--\mp <ees g>-. g,-- <ees g>-. c-- <g c'>-. g,-- <ees g>-. |
  bes,8-- <f bes>-. f-- <bes f'>-. bes,-- <d f>-. f( d) |
  aes,8( ees) bes,( f) c( aes ees c) |
  f,8( c f aes) g,-- <b, f>-. d-- <b, f>-. |
  <g, g>2--\mf r4 <bes, f>4-- |
  aes,8\mp( ees aes4) bes,8( f bes4) |
  c,8( g, c e) g( c' g e) |
  c8( g c' g) e( c d g,) |
  \barNumberCheck #50
  c8\mp( g c' g f bes ees g) |
  bes,8( f bes f g d bes, d) |
  aes,8( ees aes c' bes aes ees c) |
  g,8( c e g bes g e c) |
  f,8( c f aes bes, f bes aes) |
  ees,8( bes, ees g d g bes g) |
  aes,8( ees aes c' f aes c' aes) |
  g,8( d g a b g f d) |

  \barNumberCheck #58
  ees,8\mp( bes, ees f bes g ees bes,) |
  f,8( c f aes d f bes d) |
  c,8( g, c ees aes, ees aes c) |
  g,8( d g b d' b g d) |
  \barNumberCheck #62
  % Give the tenor a low octave to lean on. Keep the answers above the fifth.
  g,8\mp( d g f) <g, d f>4-- <g,, g,>8( d,) |
  <c, g, c>4->\mf <g, ees g>8( ees) <c g>4-- <bes, f>8( d) |
  <f,, f,>4-- <c f aes>8( f) <f, c>4 <g,, g,>8( d,) |
  <c, g, c>4-> g,8( <c ees g>) <c, g, c>4-- <g, ees>8( c) |
  <ees, bes, ees>4-- bes,8( <ees g bes>) <bes, g>4 <f, c f>8( <ees, bes, ees>) |
  <aes,, ees, aes,>4-- <aes, ees aes>8( ees) <f, c f>4-- <c aes>8( f) |
  <g,, d, g,>4->\< <c ees g>8( ees) <g, d g>4-- <bes, f>8( g,)\! |
  <bes,, f, bes,>4->\f <f, bes, d>8( f,) <g,, d, g,>4-- <bes, d g>8( d) |
  <c, g, c>4->\mf g,8( <c ees g>) <bes,, bes,>4-- <bes, d f>8( d) |
  <aes,, ees, aes,>4-- <aes, c ees>8( c) <g,, g,>4-- <g, d f>8( b,) |
  \barNumberCheck #72
  % March in two. Let the pedal carry the low octaves through the replies.
  <c, g, c>4->\mf <c ees g>-- <g, c g>-- <c ees g>-. |
  <bes,, f, bes,>4->_\markup \italic "sost. ped. B♭" <bes, f bes>-- <bes, d f>-- <f, bes, d>-. |
  <aes,, ees, aes,>4-> <aes, c ees>-- <ees, aes, ees>-- <aes, ees g>-. |
  <bes,, f, bes,>4-> <bes, d f>-- <f, bes, f>-- <bes, d f>-. |
  <ees, bes, ees>4-- bes,8( <ees g>) <g, d>8( b,) <g, d f>8 r8 |
  \barNumberCheck #77
  % More room above the bass. Keep the tied third beat and the shared pickup.
  <c, g, c>8\mp( g, c ees~ ees <c g>) <bes, f>4 |
  <c, c>8( g, c ees) <c g>8( ees) <g, d>8( d) |
  <aes, ees aes>8( ees aes c'~ c' <ees aes>) <bes, f>4 |
  <aes, ees>8( aes c' aes) <f, c f>8( c) f( ees) |
  <des, aes, des>8( aes, des f) aes( f aes c') |
  <c, g, c>8( g, c g) ees( c) <f, c>8( ees) |
  <d, aes, d>8\<( aes c' aes) <f, c f>4 <c aes>8( f) |
  <g,, d, g,>4->\mf <c g>8( d) <g, d f>4-- b,8( d) |
  <g, d g>8( d g b) <f d'>8( b g d) |
  \barNumberCheck #86
  % On the return, delay the answering chord by an eighth.
  <c, g, c>4->\f g,8( <c ees g>) <g, c g>4-- <c ees g>8( g,) |
  <bes,, f, bes,>4->_\markup \italic "sost. ped. B♭" f,8( <bes, f bes>) <bes, d f>4-- <f, bes, d>8( f,) |
  <aes,, ees, aes,>4-> <bes,, f, bes,>-- <c, g, c>-- <c ees g>8( ees) |
  <f,, f,>4-- <c f aes>8( f) <g,, d, g,>4-> <g, b, f>8( d) |
  <g,, d, g,>4-> <g, d g>8( <g, c ees>) <bes,, f, bes,>4-- <bes, d f>8( bes,) |
  <aes,, ees, aes,>4-> <aes, c ees>8( aes,) <bes,, f, bes,>4-> <bes, d f>8( bes,) |
  <c, g, c>4->\mf g,8( c) <ees g c'>4-- g8( ees) |
  <c, c>8( g, c ees) g( ees c bes,) |
  \barNumberCheck #94
  % Let the bass rolls open out under A1's high answer, then release into Lontano.
  <aes,, aes,>8\mp( ees aes c' ees' c') <bes, f>8( d) |
  <c, g, c>8( g, c ees g c' g ees) |
  <ees, bes, ees>8-- bes,16( ees aes bes ees' bes) <d, a, d>8-- a,16( d fis a d' a) |
  <c, c>16\p( g, c ees g c' g ees) g8( ees c g,) |
  \barNumberCheck #98
  <c g>2\p( <ees g>4 g8 bes) |
  <c g>4( f <c aes> <ees g>) |
  % Carry C–B-flat–A-flat–G under the tied melody. Release E-flat before G.
  <f, c>4( <ees g>)
  << { \voiceOne ees2~ | ees4 d ees( g8 ees) }
     \\ { \voiceTwo c4( bes, | aes, g,) s2 } >> \oneVoice |
  aes,4\mp( ees8 aes c'4 aes8 ees) |
  f,4( c8 f <ees g>2) |
  g,8( d g bes f4 ees8 d) |
  f,4( c8 f aes4 f8 c) |
  aes,8( ees aes c' aes4 ees8 c) |
  g,8( d g bes g4 f8 ees) |
  g,8( d f d b,4 d8 b,) |
  c8( ees g bes g4 ees8 g) |
  c,8( g, c ees g4 ees8 c) |
  g,8\>( d g bes f d bes, g,)\! |

  \barNumberCheck #112
  <c, c>16\mp( g, c ees g c' g c') r4 g8-- g-- |
  <c, c>16( g, c ees g ees c g,) r8 c-- d-- bes,-- |
  <f, f>16( c f aes f c aes, c) f8( c') g'8-- g'16-. r |
  <c, c>16( g, c ees g bes g ees) c8 d'-- ees'-- c'-- |
  <ees, ees>16( bes, ees g bes g bes ees') g4 aes'8-- g'-- |
  <f, f>16( c f aes c' aes f c) <aes, aes>( c') f'8-- ees'-- f'-- |
  <ees, ees>16( bes, ees g bes ees' bes g) <ees, ees>4 <f, f>8 <a, f> |
  <bes,, bes,>16( f, bes, d f bes f d) bes2-- |
  <c, c>16( g, c ees g ees g bes) <c g>2 |
  <g, d>4 g,16( b, d f g f d b, g, d, f, g,) |
  \barNumberCheck #122
  <c, c>16\mf( g, c ees g ees c g,) c,( g, c ees g bes g ees) |
  <bes,, bes,>16( f, bes, d f bes f bes) d'8-- d'-- bes-- r |
  <aes,, aes,>16( ees, aes, c ees aes) c'8-- c'-- ees'-- g'8-- r8 |
  <bes,, bes,>16( f, bes, d f bes d' f') <bes, f>4 f16( c f aes) |
  <ees, ees>16( bes, ees g bes g ees g) bes16( ees' g' bes') b'( g' f' d') |
  \barNumberCheck #127
  <c, c>16\f( g, c ees g c' ees' g') \clef treble ees'8 c''-- d''-- r | \clef bass
  <bes,, bes,>16( f, bes, d f bes) r8 <bes, f>4 bes16( f d bes,) |
  <aes,, aes,>16( ees, aes, c ees aes c' ees') aes8 ees'-- d'-- bes-- |
  <aes,, aes,>16( ees, aes, c ees aes c' ees') <aes, ees>4 aes16( ees c aes,) |
  <des, des>16( aes, des f aes des' aes f) des'8 aes'-- c''8-- r8 |
  <c, c>16( g, c ees g c' g ees) c8( ees') aes'8-- g'16-. r |
  <d, d>16( aes, d f aes c' aes f) <d, d>( aes, d f aes c' aes f) |
  <g,, g,>16( d, g, c d g c' g) <g, g>( d g b d' b g d) |
  <g,, g,>16( d, g, b, d g b d') <g, d>16-. q-. q8-. q-. q-. |
  \barNumberCheck #136
  <c, c>16\mf( g, c ees g bes g ees) c'8-- ees'-- g'8-- r8 |
  <bes,, bes,>16( f, bes, d f bes f bes) d'8-- d'-- bes-- r |
  % Answer C–D with the bass A-flat–B-flat. Leave E-flat to the thumb.
  <aes,, aes,>16( ees, aes, c) bes,( d f bes) <ees aes ees'>4.-- c'8-- |
  <f, f>16( c f aes c' aes c' f') <g g'>4.-- r8 |
  <g,, g,>16\f( d, g, d g b c' g') g16( f d f bes, f, bes, d) |
  <aes,, aes,>16( ees, aes, c ees aes ees c) <bes,, bes,>( f, bes, d f bes f d) |
  <c, c>16( g, c ees g c' ees' g') <c g>2 |
  c4 c,16( g, c ees g bes c' bes g ees d g,) |

  \barNumberCheck #144
  % Answer the sixth with D–E-flat–C–G in the tenor.
  c,8\p( g, c ees) d( ees c g,) |
  c8( aes4. g8 f ees c) |
  des,8( aes, des f) aes4( f8 des) |
  bes,8( f bes d') bes( aes f d) |
  \barNumberCheck #148
  ees,16-.\mp ees,-. ees,8-. bes,-. ees-. g8( bes ees' bes) |
  f,16-. f,-. f,8-. c-. f-. f8.( g16 f8 ees) |
  bes,8( f bes aes) g( ees bes, f) |
  ees,8( bes, ees g) des( bes, g, ees,) |

  \barNumberCheck #152
  \key aes \major
  \tuplet 3/2 4 {
    aes,8\p( ees aes c' aes ees) c( ees aes c' aes ees) |
    g,( ees g bes g ees) bes,( ees g bes g ees) |
    f,( c f aes c' aes) f( g f ees c aes,) |
    % A compressed title turn among the triplets.
    ees,( bes, ees g bes d'!) ees'( d'-. bes g ees bes,) |
    des,( aes, des f aes des') f'( des' aes f des aes,) |
    c,( aes, c ees aes ees) c'( d'! ees' c' aes ees) |
    bes,,( f, bes, des f bes) des'( bes f des bes, f,) |
    ees,( bes, ees g bes des') c'( aes ees bes, ees g) |
  }
  \barNumberCheck #160
  \key c \minor
  f,16-.\mp f,-. f,8-. c-. f-. aes16( f' ees' c' aes f c aes,) |
  bes,16( f bes des' bes f des bes,) des8-. bes,4( f8) |
  ees,16-. ees,-. ees,8-. bes,-. ees-. g16( ees' des' bes g ees bes, g,) |
  aes,16( ees aes c' aes ees c aes,) c8-. aes,4( ees8) |
  \barNumberCheck #164
  des,16-.\mf des,-. des,8-. aes,-. des-. f4( ees8 des) |
  <b,, b,>4-> f8( aes) b,( d f aes) |
  <c, c>4-> g,8( c) <bes,, bes,>4-> g,8( c) |
  aes,16( c f aes c' aes f c) f,( c f aes g e c g,) |

  \barNumberCheck #168
  % Turn down before the bass entries. The right hand keeps the high arc.
  <f, f>16\f( c f aes c' f' c' aes) f( c aes, c f c aes, f,) |
  bes,,16( f, bes, des f bes des' bes) f( des bes, f, bes, des f bes,) |
  <ees, ees>4-> bes,8-. ees-. g16( bes ees' bes g ees bes, ees,) |
  aes,,16( ees, aes, c bes, f bes f) c( g, c ees aes, c aes, ees,) |
  des,4-> aes,8-. des-. f16( aes des' f' des' aes f des) |
  d,16( aes, d f aes f d aes,) bes,,( f, bes, d f d bes, f,) |
  <g,, g,>8-. d-. g-. b-. <g, c>4 <d b> |
  <aes,, aes,>4->\ff ees,8( aes,) c( ees aes, ees,) |

  \barNumberCheck #176
  <aes, c>4.\pp( <aes ees'> <ees bes>4 |
  <f aes>4. <f c'>8~ q4 g8 aes) |
  <des f>4.( aes <bes, des>4) |
  ees,8( bes, ees g) d'( ees' d' bes) |
  \barNumberCheck #180
  f,8( c f aes) des( aes, f, aes,) |
  d,8( aes, d f) g,( d f b,) |
  <c, c>2\mp g,4 c, |
  <g,, g,>4 d8( g) c4( b,8 g,) |

  \barNumberCheck #184
  g,,8\p( d, g, c) d( ees c g,) |
  g,,8( d, g, d) f( d g, d,) |
  g,,8\mp( g, c ees) g,,( g, d f) |
  g,,8( g, d f) g,,( g, c ees) |
  \barNumberCheck #188
  <g,, g,>4->\mf d8-. g-. <g,, g,>4-> d8-. f-. |
  g,,16( g, g,, g,) c8-. ees-. g,,16( g, g,, g,) d8-. f-. |
  g,,16( g, g,, g, g,, g, g,, g,) <g,, g,>8-. d-. f-. b-. |
  <g,, g,>2->\ff g,4--\p r4 |
  \barNumberCheck #192
  g,,16\mf( g, g,, g, g,, g, g,,8) <c, c>8 g, c g, |
  ees8( g, c bes,) <bes,, bes,>( f, f bes,) |
  <c, c>4 r8 q8 r8 q16 r q r q r |
  g,,16( g, g,, g, g,, g, g,,8) <c, c>8 g, c g, |
  ees8( g, d bes,) <ees, ees>4 <c, c> |
  <g, g>4 r8 q8 r8 q16 r q r q r |
  <aes, ees aes>4 <g, ees> f,8( c f aes) |
  f,4 <c f aes> <ees, bes,> <f, c> |
  <g, g>4 c g g, |
  \barNumberCheck #201
  <d, d>4 g, d g, |
  <bes,, bes,>4 ees, bes, ees, |
  <c, c>4 g,8 c f4 ees8 d |
  c8( ees g c') c16( ees g c') r4 |

  % The third C starts a turn. Rise to G here, fall to G in 209.
  \barNumberCheck #205
  <c, c>8\mf( g, ees c) c16( ees g8 c g,) |
  c8( g, ees c) g4( ees8 c) |
  <f, f>8( bes, d g) f( bes, ees c) |
  <g, d>8( bes, d f,) <bes,, bes,>4( f,8 bes,) |
  \barNumberCheck #209
  <c c'>8( g ees c') c'16( bes g8 c' bes) |
  <ees c'>8( g ees' bes) g'4( ees'8 c') |
  \clef treble <d' bes'>4( bes'8 f' d' f' c'' g') |
  bes'8( f' d' bes f' c' aes' c') |
  \clef bass
  \barNumberCheck #213
  <g, c>1 |
  bes8\mp( aes16 g f8 ees16 f g2) |

  % G–G–C first falls inside the arpeggio. At 218 keep C under the thumb
  % across the bar line while the lower fingers continue the figure.
  \barNumberCheck #215
  <g, c g>8\mf( c g ees) <c c'>4.( g8 |
  ees g <c c'> g) d'8( f bes d) |
  << { \voiceOne c'1 } \\ { \voiceTwo c4( g8 ees c4 g) } >> \oneVoice |
  << { \voiceOne g4( g c'2~ | c'4 ees' d' bes) }
     \\ { \voiceTwo g,8( c ees c) c4( ees8 g) | c4( g f d) } >> \oneVoice |
  <c c'>4( g8 ees c g ees c) |
  \clef treble <aes aes'>8( ees' g' ees' f'4. c'8 |
  aes c' f' c' aes' ees' c'' aes') |
  \barNumberCheck #223
  << { \voiceOne g'2.( aes'4) } \\ { \voiceTwo g8( c' ees' c' g c' aes ees') } >> \oneVoice |
  <g g'>8( ees' <f f'> c' aes c' ees' bes) |
  <f f'>4( c'8 f' aes' ees' c'' aes') |
  <d' g' d''>4 c' d'8 d' d' d' |

  \clef bass \barNumberCheck #227
  c,8\mp( g, c bes,16 g,) c,8( g, c bes,16 g,) |
  g,8( c ees f16 ees) g8( c' g f16 c) |
  f,8( c f g16 f) bes,8( f bes f16 ees) |
  d8( bes, d c16 d) bes,8( f, bes, c16 bes,) |
  \barNumberCheck #231
  aes,8( ees aes ees16 c) bes,8( f bes f16 d) |
  c8( g, c ees16 g) aes,8( ees aes ees16 c) |
  f,8( c f aes16 f) aes,8( ees aes ees16 c) |
  g,8( g d g16 g,) <g,, g,>8( d f b,) |
  \barNumberCheck #235
  <c c'>4\f g8 c <bes, bes>4 <ees bes ees'> |
  % Reach the top of each roll on beat four, then turn back towards the bass.
  bes,8( d f bes d' f' aes') bes-. |
  ees,8( aes, c ees aes c' ees') aes-. |
  d,8( a, d fis) g( b d' f) |
  c,8( ees, g, c ees g bes4) | c'1 |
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
