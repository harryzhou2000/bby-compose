\version "2.26.0"
\language "nederlands"

\header {
  title = "Space Battleship Yamato"
  subtitle = "宇宙戦艦ヤマト (STAR BLAZERS 2199 Opening)"
  composer = "Hiroshi Miyagawa (宮川 泰)"
  poet = "Yuu Aku (阿久 悠)"
  tagline = "Canonical 49-Bar Performance Transcription"
}

\paper {
  #(set-paper-size "a4")
  top-margin = 15\mm
  bottom-margin = 15\mm
  left-margin = 15\mm
  right-margin = 15\mm
}

global = {
  \time 4/4
  \key c \minor
}

% ============================================================
% Calibrated Tempo Track (Matching 2199 recording timestamps)
% ============================================================
tempoTrack = {
  % m.1-10: Intro (0.09s - 18.99s)
  \tempo 4 = 125
  s1*4 |
  \tempo 4 = 126
  s1*4 |
  \tempo 4 = 128
  s1 |
  \tempo 4 = 130
  s1 |

  % m.11-19: Vocal Prelude (18.99s - 35.57s)
  \tempo 4 = 130
  s1*9 |

  % m.20-28: Main March Theme (35.57s - 52.06s)
  \tempo 4 = 131
  s1*9 |

  % m.29-38: Chorus (52.06s - 70.26s)
  \tempo 4 = 132
  s1*10 |

  % m.39-43: Climax (70.26s - 79.37s)
  \tempo 4 = 133
  s1*5 |

  % m.44-49: Outro Coda (79.37s - 89.33s)
  \tempo 4 = 125
  s1 |
  \tempo 4 = 112
  s1 |
  \tempo 4 = 95
  s1*4 |
}

% ============================================================
% 1. Lead Vocal Melody (Represented by Trumpet for clarity)
% ============================================================
leadMelody = \relative c' {
  \global
  \clef treble

  % Intro: m.1-10 (Tacet during fanfare and scat chorus)
  R1*10 | \break

  % Vocal Prelude: m.11-19 (0:19 - 0:36, Solemn recitative)
  r4 c4\f c c |
  c4. c8 c2 ~ |
  c2. r4 |
  r4 c c c |
  g'4. g8 f2 ~ |
  f2. r4 |
  r4 f g g |
  d'2. bes4 |
  c1 | \break

  % Main March Theme: m.20-28 (0:36 - 0:52, Played ONCE)
  c8\ff c c c c4 ees8 g ~ |
  g1 |
  f8 g f ees d4 d8 bes ~ |
  bes1 |
  c8 c c c c4 ees8 g ~ |
  g1 |
  bes4 bes2 c'4 |
  bes2 f4 aes |
  g1 | \break

  % Chorus: m.29-38 (0:52 - 0:70)
  r2 r4 g,4\ff |
  c4 c d bes |
  c1 |
  r2 r4 g |
  c4 c ees bes |
  c1 |
  aes4. g8 f2 ~ |
  f4. f8 aes4 c |
  g2. aes8 g |
  f2 aes4 c | \break

  % Grand Climax: m.39-43 (0:70 - 0:79, "Uchuu senkan YA-MA-TO!")
  c,2\ff ees |
  d4. bes8 ees2 |
  c'4 c2 d4 |
  c2 g |
  c1 ~ | \break

  % Outro Coda: m.44-49 (0:79 - 0:89)
  c2. r4 |
  R1*5 |
  \bar "|."
}

leadLyrics = \lyricmode {
  % Vocal Prelude (0:19 - 0:36)
  Sa -- ra -- ba Chi -- kyuu yo __
  Ta -- bi -- da -- tsu fu -- ne wa __
  U -- chuu sen -- kan Ya -- ma -- to

  % Main March Theme (0:36 - 0:52)
  U -- chuu no ka -- na -- ta __
  I -- su -- kan -- da -- ru e __
  Sa -- da -- me se -- o -- i __
  I -- ma to -- bi -- ta -- tsu

  % Chorus (0:52 - 0:70)
  Ka -- na -- ra -- zu ko -- ko e
  Ka -- e -- tte ku -- ru to
  Te wo fu -- ru hi -- to ni
  E -- ga -- o de ko -- ta -- e
  Gin -- ga wo ha -- na -- re

  % Climax (0:70 - 0:79)
  U -- chuu sen -- kan
  Ya -- ma -- to __
  Ya -- ma -- to __
}

% ============================================================
% 2. Intro Scat Choir ("choir aahs" - m.5-8 only)
% ============================================================
scatChoir = \relative c'' {
  \global
  \clef treble

  % Intro Fanfare: m.1-4
  R1*4 |

  % Female Scat Chorus: m.5-8
  g2.\mf c4 |
  bes2. d4 |
  aes2. c4 |
  b1\p |

  % m.9-49: Tacet
  R1*41 |
}

scatLyrics = \lyricmode {
  Ah __ _
  Ah __ _
  Ah __ _
  Ah __
}

% ============================================================
% 3. Brass Section & Countermelodies
% ============================================================
brassSection = \relative c'' {
  \global
  \clef treble

  % Intro Fanfare: m.1-4
  g4\ff g c2 |
  d4 bes <c, ees g c>2 |
  g'4 g c4. d8 |
  ees4 c <g, c ees g>2 |

  % Sustained pads behind vocalise: m.5-8
  <ees' g c>1\mp |
  <d f bes>1 |
  <c ees aes>1 |
  <d f b>1 |

  % March rhythm accents: m.9-10
  c4\mf r g r |
  c8 c c c g4 r |

  % Vocal Prelude Backing: m.11-19 (Sustained solemn brass chords)
  <c ees g>1\p |
  <c ees g>1 |
  <c f aes>1 |
  <bes d f>1 |
  <c ees g>1 |
  <d f g b>1 |
  <c ees g>1 ~ |
  <c ees g>1 |
  r4 c8\f d ees4 f8 g |

  % Main March Theme: m.20-28
  R1*7 |
  bes2 f4 aes |
  <d, f g b>1\ff |

  % Chorus: m.29-38
  <c ees g>1\f |
  <bes d f>1 |
  <c ees g>1 |
  <bes d f>1 |
  <aes c ees>1 |
  <g c ees>1 |
  <f aes c>1 |
  <f aes c>2 <aes c f> |
  <c ees g>1 |
  <d f g b>1 |

  % Climax: m.39-43
  <c ees g>1\ff |
  <bes ees g>2 <c ees aes> |
  <c ees g c>4 <c ees g c>2 <d f g d'>4 |
  <c ees g c>2 <g c ees g> |
  <c ees g c>1 ~ |

  % Outro Fanfare: m.44-49
  <c ees g c>2. r4 |
  c,4\ff ees g c |
  b2 c |
  d2 c |
  <aes c ees aes>1 |
  <c ees g c>1\fermata |
}

% ============================================================
% 4. Strings & Harmony Accompaniment
% ============================================================
accompaniment = \relative c' {
  \global
  \clef treble

  % Intro: m.1-4
  <c ees g>1\mp |
  <c ees aes>2 <c ees g> |
  <b d g>1 |
  <c ees g>1 |

  % Scat Chorus: m.5-8
  <c ees g>2 <c ees g> |
  <bes d f>2 <bes d f> |
  <aes c ees>2 <aes c ees> |
  <g b d>2 <g b f'> |

  % March Transition: m.9-10
  <c ees g>4\mf <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <c ees g>8 <c ees g> <c ees g> <c ees g> <b d g>4 r |

  % Vocal Prelude: m.11-19
  <c ees g>1\p |
  <c ees g>1 |
  <c f aes>1 |
  <bes d f>1 |
  <c ees g>1 |
  <d f g b>1 |
  <c ees g>1 ~ |
  <c ees g>1 |
  r2 <d f g b>2\mf |

  % Main March Theme: m.20-28 (Driving march chords)
  <c ees g>4\f <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <c f aes>4 <c f aes>8 <c f aes> <c f aes>4 <c f aes> |
  <bes d f>4 <bes d f>8 <bes d f> <bes d f>4 <bes d f> |
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <d f bes>4 <d f bes>8 <d f bes> <ees aes c>4 <ees aes c> |
  <d f bes>4 <d f bes> <c f aes> <c f aes> |
  <c ees g>1 |

  % Chorus: m.29-38
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <bes d f>4 <bes d f>8 <bes d f> <c ees g>4 <c ees g> |
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <bes d f>4 <bes d f>8 <bes d f> <c ees g>4 <c ees g> |
  <aes c ees>4 <aes c ees>8 <aes c ees> <aes c ees>4 <aes c ees> |
  <g c ees>4 <g c ees>8 <g c ees> <g c ees>4 <g c ees> |
  <f aes c>4 <f aes c>8 <f aes c> <f aes c>4 <f aes c> |
  <f aes c>4 <f aes c> <aes c f> <aes c f> |
  <c ees g>1 |
  <d f g b>1 |

  % Climax: m.39-43
  <c ees g>4 <c ees g>8 <c ees g> <c ees g>4 <c ees g> |
  <bes ees g>4 <bes ees g> <c ees aes> <c ees aes> |
  <c ees g c>4 <c ees g c>2 <d f g d'>4 |
  <c ees g c>2 <g c ees g> |
  <c ees g c>1 ~ |

  % Outro: m.44-49
  <c ees g c>2. r4 |
  <c ees g>1 |
  <b d g>2 <c ees g> |
  <d f g>2 <c ees g> |
  <c ees aes>1 |
  <c ees g c>1\fermata |
}

% ============================================================
% 5. Bass Line (Walking March)
% ============================================================
bassLine = \relative c {
  \global
  \clef bass

  % Intro: m.1-4
  c1\p ~ |
  c1 |
  g1 |
  c1 |

  % Scat Chorus: m.5-8
  c2 c |
  bes2 bes |
  aes2 aes |
  g2 g |

  % March Transition: m.9-10
  c4\mf r g r |
  c8 c c c g4 r |

  % Vocal Prelude: m.11-19
  c1\p |
  c1 |
  c1 |
  c1 |
  f,1 |
  bes,1 |
  c1 ~ |
  c1 |
  g2\mf g4 r |

  % Main March Theme: m.20-28
  c4\f g c g |
  c4 g c g |
  f4 c' f, c' |
  bes,4 f' bes, f' |
  c4 g c g |
  c4 g c g |
  bes4 f' aes, ees' |
  bes4 f' f, c' |
  c4 g c g |

  % Chorus: m.29-38
  c4 g c g |
  bes4 f' c g |
  c4 g c g |
  bes4 f' c g |
  aes4 ees' aes, ees' |
  g,4 ees' g, ees' |
  f,4 c' f, c' |
  f,4 c' f, c' |
  c4 g c g |
  g4 d' g, d' |

  % Climax: m.39-43
  c4 g c g |
  ees'4 bes aes ees' |
  c4 g d' g, |
  c2 g |
  c1 ~ |

  % Outro: m.44-49
  c2. r4 |
  c,4 ees g c |
  g,2 c |
  g2 c |
  aes,4 ees' aes, ees' |
  c1\fermata |
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Vocal Lead (Trumpet)"
      shortInstrumentName = "Vo."
      midiInstrument = "trumpet"
    } {
      << \new Voice = "lead" { \leadMelody } { \tempoTrack } >>
    }
    \new Lyrics \lyricsto "lead" {
      \leadLyrics
    }

    \new Staff \with {
      instrumentName = "Intro Scat Choir"
      shortInstrumentName = "Sc."
      midiInstrument = "choir aahs"
    } {
      \new Voice = "scat" { \scatChoir }
    }
    \new Lyrics \lyricsto "scat" {
      \scatLyrics
    }

    \new Staff \with {
      instrumentName = "Brass Section"
      shortInstrumentName = "Br."
      midiInstrument = "brass section"
    } {
      \new Voice { \brassSection }
    }

    \new Staff \with {
      instrumentName = "Strings Ensemble"
      shortInstrumentName = "Str."
      midiInstrument = "string ensemble 1"
    } {
      \new Voice { \accompaniment }
    }
    \new Staff \with {
      instrumentName = "Bass"
      shortInstrumentName = "Bs."
      midiInstrument = "electric bass (finger)"
    } {
      \new Voice { \bassLine }
    }
  >>
  \layout { }
  \midi { }
}
