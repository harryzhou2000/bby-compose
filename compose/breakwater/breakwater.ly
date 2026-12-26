\version "2.26.0"
\language "english"
\header { title = "Breakwater" }

% Eight bars in concert pitch. All names are independent sampler parts.
% The drum staves use the trigger keys in VPO's individual percussion patches.
clock = {
  \time 4/4
  \tempo 4 = 108 s1*4 |
  \tempo 4 = 116 s1*2 |
  s2 \tempo 4 = 104 s2 |
  \tempo 4 = 90 s1
}

\score {
  <<
    \new Staff = "Flute" {
      R1 | r2 fs''8\mp( e'' d'' cs'') |
      b'4( d''8 e'' fs''4) d'' | e''2 r4 e''8( a'') |
      a''2\mf fs''4( e''8 d'') | b''4. a''8 g''4( fs''8 e'') |
      d''4( fs''8 a'' g''4 e'') | fs''2. r4 |
    }
    \new Staff = "Oboe" {
      r4 a'8\mf( d'' e''4. fs''8) | d''4.( cs''8 b'4) fs'8( a') |
      g'4( b'8 d'' e''4 d''8 b') | a'2. r4 |
      r2 a'8( d'' e'' fs'') | d''2 b'4( d'') |
      fs''4. d''8 cs''4( b'8 cs'') | d''2. r4 |
    }
    \new Staff = "Clarinet" {
      fs'2\mp( e') | fs'4( a' b' d'') |
      d''2( b'4 g') | a'4. b'8 cs''4 r4 |
      d''2. a'4 | b'2( g') |
      b'2 a'4( g') | fs'1 |
    }
    \new Staff = "Bassoon" {
      R1 | b,2\p( fs) | g2( d) | a,4 e fs e |
      fs2\mf d | g e | b, a, | d1 |
    }
    \new Staff = "Horn I" {
      R1 | r2 d'2\mp | g'2( fs'4 d') | d'2 cs'4 r4 |
      a'2\f fs'4 e'8( d') | g'4. fs'8 e'4( d'8 e') |
      fs'4.( d'8 e'4 cs') | d'1 |
    }
    \new Staff = "Horn II" {
      R1*2 | b2\mp( d') | a2( e') |
      fs'2\mf( d') | d'2 b | d'2 cs'4 a | a1 |
    }
    \new Staff = "Trumpets" {
      R1*3 | r2 r4 e'8\mf( a') |
      d''4. a'8 fs'4 a' | b'2 r4 b'8( d'') |
      fs''4. d''8 e''4 cs'' | d''2. r4 |
    }
    \new Staff = "Trombones" {
      R1*4 | a2\mf d' | b2 g | fs e | fs1 |
    }
    \new Staff = "Tuba" {
      R1*4 | fs,2\mf r2 | g,2 e, | b,2 a, | d,1 |
    }
    \new Staff = "Timpani" {
      R1*3 | r2 a,4\mp a,8 a, | d4\mf r2. | R1 |
      r2 a,4 a,8 a, | d2. r4 |
    }
    \new Staff = "Snare" {
      R1*3 | r2 r4 cs16\p cs cs cs |
      r4 cs8.\mp cs16 r4 cs8 cs16 cs | r4 cs r4 cs8. cs16 |
      cs8 cs16 cs r8 cs cs4 cs16 cs cs cs | cs8 r8 r2. |
    }
    \new Staff = "Bass drum" {
      R1*4 | c,4\mf r2. | R1 | r2 c,4 r4 | c,4\f r2. |
    }
    \new Staff = "Cymbals" {
      R1*4 | fs'4\mp r2. | R1*2 | fs'4\mf r2. |
    }
    \new Staff = "Glockenspiel" {
      R1 | r2 fs'''4\p d''' | R1*2 |
      a'''2\mp fs''' | R1 | r2 e'''4 cs''' | d'''4 r2. |
    }
    \new Staff = "Harp" {
      d8\mp a d' fs' a' e'' fs'' a'' | b, fs b d' fs' a' b' d'' |
      g, d g b d' g' b' d'' | a, e a d' e' a' cs'' e'' |
      fs, d fs a d' fs' a' d'' | g, d g b e b e' g' |
      b, fs b d' a, e a cs' | <d a d' fs'>2. r4 |
    }
    \new Staff = "Violins I" <<
      \clock
      {
        a'2\mp( fs'4 e') | d'4 fs'8( a' b'4.) a'8 |
        b'4.( d''8 e''4 fs''8 g'') | fs''4( e''8 d'' cs''4) a'8( cs'') |
        d''4.\f a'8 fs'4 a'8( d'') | g''4. fs''8 e''4 d''8( e'') |
        fs''4.( d''8 e''4 cs'') | d''1 |
      }
    >>
    \new Staff = "Violins II" {
      r8 fs'\mp a' fs' r e' a' e' | r d' fs' d' r fs' a' fs' |
      r g' b' g' r g' b' g' | r a' d'' a' r a' cs'' a' |
      a'2\mf( fs') | b'2( g') | d''2 e''4( a') | a'1 |
    }
    \new Staff = "Violas" {
      r8 a\p r d' r a r d' | r b r d' r b r fs' |
      r b r d' r b r d' | r d' r e' r cs' r e' |
      d'4\mf a8 d' fs'4 d' | d'4 b8 d' e'4 b |
      b4 d'8 fs' e'4 g' | fs'1 |
    }
    \new Staff = "Cellos" {
      d4\mp a8 d' r4 a | b,4 fs8 b r4 fs |
      g4 d8 g r4 d | a,4 e8 a r4 e |
      fs4.\mf a8 d'4 a | g2 e | b,4 fs a, e | d1 |
    }
    \new Staff = "Basses" {
      d,4\mp r2. | b,,4 r2. | g,,4 r4 d, r | a,,4 r e, r |
      fs,2\mf d, | g, e, | b,, a,, | d,1 |
    }
  >>
  % Each staff has a track. Track identity, not MIDI channel, selects its SFZ.
  \midi { \context { \Score midiChannelMapping = #'instrument } }
}
