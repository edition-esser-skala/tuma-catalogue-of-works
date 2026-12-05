\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Gagliarda"
    \tuplet 3/2 8 { a''16\f gis fis } e8 d
    cis16( h) a4
    e16( fis) fis( gis) gis( a)
    a8 a,8. cis'16
    h8 e,8. d'16
    cis8 e,8. e'16
    e8 fis16 e d cis
    cis8\trill h r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 3/8 \tempoMarkup "Gagliarda"
    \tuplet 3/2 8 { a''16\f gis fis } e8 d
    cis16( h) a4
    e16( fis) fis( gis) gis( a)
    a8 a, a
    a gis16 a h8~
    h a16 h cis8
    cis' d16 cis h a
    a8\trill gis r
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 3/8 \tempoMarkup "Gagliarda"
    cis8\f e e
    e16( d) cis4
    e,16( fis) fis( gis) gis( a)
    a8 a e'
    e e, e
    e cis' r
    a4 a8
    e'4 r8
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 3/8 \tempoMarkup "Gagliarda"
    a8\f cis' gis
    a a, r
    e'16( fis) fis( gis) gis( a)
    a8 a, a'
    e e gis,
    a a a'
    a, d8. dis16
    e8 e, r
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
