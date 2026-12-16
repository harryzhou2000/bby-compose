% Video-only engraving. The link rectangles carry printed positions and exact
% quarter-note times into the PDF. They are never opened or sent anywhere.
#(define (bby-cursor-mark kind)
   (grob-transformer 'stencil
     (lambda (grob original)
       (let* ((t (* 4 (ly:moment-main (grob::when grob))))
              (link (format #f "https://score.invalid/~a/~a" kind t))
              (x (ly:stencil-extent original X))
              (y (ly:stencil-extent original Y)))
         (ly:stencil-add (ly:make-stencil `(url-link ,link ,x ,y) x y) original)))))
\layout {
  \context { \Voice
    \override NoteHead.stencil = #(bby-cursor-mark "note")
    \override Rest.stencil = #(bby-cursor-mark "rest")
  }
  \context { \Staff
    \override StaffSymbol.stencil = #(bby-cursor-mark "staff")
    \override BarLine.stencil = #(bby-cursor-mark "bar")
  }
}
\include "@SCORE@"
% Isolate systems for cropping while keeping slurs and dynamics intact.
\paper {
  bookTitleMarkup = ##f
  scoreTitleMarkup = ##f
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  system-system-spacing.padding = #6
  system-system-spacing.minimum-distance = #34
  ragged-last-bottom = ##t
}
