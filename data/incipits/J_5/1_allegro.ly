\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    a''8( e) fis( d) cis16 a, h cis d e fis gis
    a8 e' fis( d) cis16 a, h cis d e fis gis
    a8 e'( d cis) e, d'( cis h)
    e, e'( d cis) h16 e, fis gis a h cis d
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    cis'4 d8( h) a16 a, h cis d e fis gis
    a8 cis d( h) a16 a, h cis d e fis gis
    a8 cis( h a) r h( a gis)
    r cis( h a) gis16 e fis gis a h cis d
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    e4 r e r
    cis r e r
    cis8 a' h cis r gis a h
    r a fis4 h, r8 h'
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    a4 r a r
    a r a r
    a r8 a' gis4 r
    a d, e4. d8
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
