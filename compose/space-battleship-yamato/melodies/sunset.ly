\version "2.26.0"
\language "nederlands"

% https://www.youtube.com/watch?v=b1ACOtREJig  •  夕陽に眠るヤマト
% Concert pitch. Print starts with the pickup. The MIDI starts at video time 0.
\header {
  title = "Yūhi ni nemuru Yamato"
  subtitle = "Space Battleship Yamato   •   Melody in concert pitch"
  composer = "Theme by Hiroshi Miyagawa"
  poet = "D minor   /   0:00–1:18"
  tagline = ##f
}
#(set-global-staff-size 20)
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
#(define-music-function (beats ms) (integer? integer?)
   #{
     \set Score.tempoWholesPerMinute = #(/ (* 15000 beats) ms)
     s4*#beats
   #})
pickup = { \tag #'play { s2. } \tag #'print { \partial 4 } }

theme = \fixed c' {
  \key d \minor \time 4/4
  \tag #'print { \tempo "Andante marziale" 4 = 80 }
  \pickup a,8\mf a, |
  d2~ d8 d e c | d2. a,8 a, |
  d2~ d8 e f d | a2. bes8 a | \break
  % 5 • Small notes show the upper reply over A here and again in bar 15.
  g2~ g8 g f g | << { s2 \tiny d'2\mp } \\ { a1 } >> | e2 c | d1~ | d2. a8 a | \break
  % 10
  \mark \markup \box "0:28"
  d'2~\f d'8 d' e' c' | d'2. a4 |
  d'2~ d'8 f' e' c' | d'2. bes8 a | \break
  % 14
  g2 bes4 bes8 d' |
  << { s2 \tiny d'2\mp } \\ { a2. bes8 a } >> |
  g4. f8 g8 bes4 d'8 | e'1~ | e'1 | \break
  % 19 • The short upper neighbour on the first beat of bar 20
  % becomes F–G–F when transposed down to the TV key.
  \mark \markup \box "0:55"
  d4\mf d8 d d f a4 | g8.( a16 g8) f e e c4 |
  d4 e f4. d8 | g4 bes a2 | \break
  % 23
  \mark \markup \box "1:07"
  e'4.\f f'8 e'4 c' | f'2 e' | d'1\fermata \bar "|."
}

clockTrack = {
  \elapsed 3 460 \elapsed 1 790 |
  \elapsed 4 2900 \elapsed 4 2930 \elapsed 4 2900 \elapsed 4 2940
  \elapsed 4 3020 \elapsed 4 2950 \elapsed 4 3070 \elapsed 4 3040 \elapsed 4 3020
  % 10 • 28.020 s
  \elapsed 4 2980 \elapsed 4 2960 \elapsed 4 3000 \elapsed 4 3000
  \elapsed 4 3000 \elapsed 4 3040 \elapsed 4 3030 \elapsed 4 3020 \elapsed 4 3005
  % 19 • 55.055 s
  \elapsed 4 3045 \elapsed 4 2990 \elapsed 4 2990 \elapsed 4 3030
  \elapsed 4 3110 \elapsed 2 1570 \elapsed 2 1660 \elapsed 4 4150
}

music = \new Staff \with { midiInstrument = "clarinet" } <<
  \theme
  \tag #'play \clockTrack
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
