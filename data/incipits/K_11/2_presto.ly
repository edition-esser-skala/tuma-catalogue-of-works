\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \minor \time 6/8 \tempoMarkup "Presto"
    d'8( c b) a( g f)
    b( a g) f( e f)
    a( g f) e( d cis)
    d d'( e) f( e d)
    e( d e) a( g a)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \minor \time 6/8 \tempoMarkup "Presto"
    d'8( c b) a( g f)
    b( a g) f( e f)
    a( g f) e( d cis)
    d d'( e) f( e d)
    e( d e) a( g a)
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key d \minor \time 6/8 \tempoMarkup "Presto"
    R2.*3
    f4. b
    g e4 r8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 6/8 \tempoMarkup "Presto"
    R2.*3
    d4. d'~
    d c
  }
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff \with { \smallGroupDistance } <<
        \set GrandStaff.instrumentName = "vl"
        \new Staff {
          \set Staff.instrumentName = "1"
          \ViolinoI
        }
        \new Staff {
          \set Staff.instrumentName = "2"
          \ViolinoII
        }
      >>
      \new Staff {
        \set Staff.instrumentName = "vla"
        \Viola
      }
      \new Staff {
        \set Staff.instrumentName = "bc"
        \Continuo
      }
    >>
  >>
}
