\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \minor \time 3/2 \tempoMarkup "Andante"
    R1.*2
    r4 a'' c, a' h, gis'
    a2 a, r
    R1.
    r4 c' e, c' d, h'
    c2 c, r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \minor \time 3/2 \tempoMarkup "Andante"
    R1.*2
    r4 a'' c, a' h, gis'
    a2 a, r
    R1.
    r4 c' e, c' d, h'
    c2 c, r
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key a \minor \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    r2 e'^\solo c
    d c h
    c4 h c2 r
    r e e
    f e d
    e4 d e2 r
    R1.
  }
}

SopranoLyrics = \lyricmode {
  Be -- ne --
  di -- ctus, qui
  ve -- _ nit,
  be -- ne --
  di -- ctus, qui
  ve -- _ nit
}

Tenore = {
  \relative c' {
    \clef tenor
    \key a \minor \time 3/2 \autoBeamOff \tempoMarkup "Andante"
    r2 c^\solo a
    h a gis
    a4 gis a2 r
    r c c
    d c h
    c4 h c2 r
    r r e
  }
}

TenoreLyrics = \lyricmode {
  Be -- ne --
  di -- ctus, qui
  ve -- _ nit,
  be -- ne --
  di -- ctus, qui
  ve -- _ nit
  in
}

Organo = {
  \relative c {
    \clef bass
    \key a \minor \time 3/2 \tempoMarkup "Andante"
    a1.-\solo
    d1 e2
    a,1 e'2
    a,1 a'2
    f g g,
    c1 g'2
    c, e c
  }
}

BassFigures = \figuremode {
  r1.
  <6>2 <5> <_+>
  r1 q2
  r1.
  <6>2 <6 4> <5 3>
  r1.
  r
}

\score {
  <<
    \new StaffGroup <<
      \new GrandStaff <<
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
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics

      \new Staff {
        \set Staff.instrumentName = "T"
        \new Voice = "Tenore" { \dynamicUp \Tenore }
      }
      \new Lyrics \lyricsto Tenore \TenoreLyrics
    >>
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "org" "b" }
        \Organo
      }
    >>
    \new FiguredBass { \BassFigures }
  >>
}
