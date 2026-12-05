\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \minor \time 4/4 \tempoMarkup "Presto"
    R1
    r2 r4 f'16( e f) g-!
    e( d e) f-! d( c d) e-! c( b c) d-! b( a b) c-!
    a8 f r4 r a'16( g a) b-!
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \minor \time 4/4 \tempoMarkup "Presto"
    d'8-! a-! d-! a-! d-! a-! r a-!
    f-! a-! e-! a-! f-! d-! r4
    R1
    c'8-! f,-! c'-! f,-! c'-! f,-! r4
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key d \minor \time 4/4 \tempoMarkup "Presto"
    f4 r d r
    d r r d'16( cis d) e-!
    c( b c) d-! b( a b) c-! a( g a) b-! g( f g) a-!
    f4 r r f16( e f) g-!
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 4/4 \tempoMarkup "Presto"
    d4 r f cis
    d cis d d
    a' b f4. e8
    f4 a8 b a4 f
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
