\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Menuet"
    d'8-! b'-! b( a) a( gis)
    a( e) e( f) f( d)
    es( d) d( cis) cis( d)
    d4 d, r
    \tuplet 3/2 { f'8 e d } b'2
    a4 c,, r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \minor \time 3/4 \tempoMarkup "Menuet"
    d'8-! b'-! b( a) a( gis)
    a( e) e( f) f( d)
    es( d) d( cis) cis( d)
    d4 d, r
    \tuplet 3/2 { f'8 e d } b'2
    a4 c,, r
  }
}

Viola = {
  \relative c' {
    \clef alto
    \key d \minor \time 3/4 \tempoMarkup "Menuet"
    f2 r4
    e a2
    b4 e,2
    f4 a g
    a f f
    e2 r4
  }
}

Continuo = {
  \relative c {
    \clef bass
    \key d \minor \time 3/4 \tempoMarkup "Menuet"
    d2 r4
    cis2 d4
    g2 a4
    d, f e
    d d' d
    c2 b8 a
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
