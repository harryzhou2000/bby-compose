\version "2.26.0"
\language "nederlands"

% https://www.youtube.com/watch?v=r5Yw-PST0gE  •  Yamato Sorrow (2202)
% Concert pitch. Print starts with the pickup. The MIDI starts at video time 0.
\header {
  title = "Yamato Sorrow"
  subtitle = "Space Battleship Yamato   •   Melody in concert pitch"
  composer = "Theme by Hiroshi Miyagawa"
  poet = "D minor   /   0:06–2:27"
  tagline = ##f
}
#(set-global-staff-size 18)
\paper {
  #(set-paper-size "a4")
  top-margin = 14\mm
  bottom-margin = 15\mm
  left-margin = 17\mm
  right-margin = 17\mm
  ragged-last-bottom = ##f
}

% Each segment gives a number of quarter notes and its elapsed milliseconds.
elapsed =
#(define-music-function (beats ms) (number? integer?)
   #{
     \set Score.tempoWholesPerMinute = #(/ (* 15000 beats) ms)
     s4*#beats
   #})
pickup = { \tag #'play { s2. } \tag #'print { \partial 4 } }

theme = \fixed c' {
  \key d \minor \time 4/4
  \tag #'print { \tempo "Adagio" 4 = 54 }
  \pickup a,8\p a, |
  d2~ d8 d e c | d2. a,8 a, |
  d2~ d8 e f d | a2. bes8 a | \break
  % 5 • The lower strings move under the held A.
  g2~ g8 g f g |
  << { a1 } \\ { r4 g,8\pp f, e,4. d,8 } >> |
  e2 c | d1~ | d1 | \break
  % 10 • One bowed D in place of the four syllables in the opening.
  \mark \markup \box "0:48"
  \clef bass
  d,2~\mp d,8 f, a,4 | g,8.( a,16 g,8) f, e,4 c, |
  d,2~ d,8 f, a,4 | c4. d8 c4 g,8 bes, | a,2. \clef treble a4 | \break
  % 15
  \mark \markup \box "1:10"
  d'2~\mf d'8 d' e' c' | d'2. a4 |
  d'2~ d'8 f' e' c' | d'2. bes8 a | \break
  % 19 • Continue following the lower staff through the violin answer.
  \mark \markup \box "1:28"
  \clef bass
  g,2~ g,8 bes,4 d8 | a,2. bes,8 a, |
  g,2~ g,8 bes,4 d8 | e1 |
  % 23
  d,2~ d,8 f, a,4 | \break
  \mark \markup \box "1:52"
  g,8.( a,16 g,8) f, e,4 c, |
  \clef treble d'4\f e' f'4. d'8 | g'4. bes'8 a'2 | \break
  % 27
  \mark \markup \box "2:06"
  e'4. f'8 e'4 c' | f'2 e' | d'1\fermata \bar "|."
}

answer = \fixed c' {
  \key d \minor
  \pickup s4 s1*18
  r4 g'8\mp f' e'4. d'8 | r4 f'8 e' d'2~ |
  d'4. c'8 f' e' d'4 | r8 a d' a' g' c'' bes'4 |
  a'2~ a'8 r8 r4 | s1*6
}

clockTrack = {
  \elapsed 3 6640 \elapsed 1 1220 |
  \elapsed 4 4540 \elapsed 4 4440 \elapsed 4 4390 \elapsed 4 4540
  \elapsed 4 4230 \elapsed 4 4780 \elapsed 4 4550 \elapsed 4 4530 \elapsed 4 4500
  % 10 • 48.360 s
  \elapsed 4 4400
  % The bows linger on the short A, especially on the return in bar 24.
  \elapsed #3/4 755 \elapsed #1/4 380 \elapsed 1 1060 \elapsed 2 2185
  \elapsed 4 4400 \elapsed 4 4560 \elapsed 4 4450
  \elapsed 4 4410 \elapsed 4 4560 \elapsed 4 4350 \elapsed 4 4730
  % 19 • 88.600 s
  \elapsed 4 4380 \elapsed 4 4520 \elapsed 4 4520
  \elapsed 1 1640 \elapsed 1 1180 \elapsed 2 2620
  % 23 • 107.460 s
  \elapsed 4 4700
  \elapsed #3/4 730 \elapsed #1/4 465 \elapsed #1/2 405 \elapsed #1/2 630 \elapsed 2 2390
  \elapsed 4 4600 \elapsed 4 5120
  \elapsed 2 2190 \elapsed 1 1310 \elapsed 1 1370
  \elapsed 2 2630 \elapsed 2 3620 \elapsed 4 9180
}

music = <<
  \new Staff \with {
    \RemoveAllEmptyStaves
    midiInstrument = "flute"
  } \answer
  \new Staff \with { midiInstrument = "clarinet" } <<
    \theme
    \tag #'play \clockTrack
  >>
>>

\score {
  \keepWithTag #'print \music
  \layout {
    indent = 0
    \context { \Score \override BarNumber.break-visibility = ##(#f #f #t) }
  }
}
\score {
  \keepWithTag #'play \music
  \midi {}
}
