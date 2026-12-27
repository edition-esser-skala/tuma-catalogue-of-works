\version "2.24.2"
\include "header.ly"

ViolinoSolo = {
  \relative c' {
    \clef treble
    \twofourtime \key d \major \time 2/4 \tempoMarkup "Andante"
    \mvTr h''16( a) g( fis) d'( cis) h ais
    \appoggiatura ais8 h8. g16 \appoggiatura g8 fis8. h,16 \gotoBar "15"
    h4 r
    R2*3
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \twofourtime \key d \major \time 2/4 \autoBeamOff \tempoMarkup "Andante"
    R2*2 \gotoBar "15"
    h'16([^\solo a) g( fis)] d'([ cis)] h[ ais] %15
    h8 fis r h
    cis[ ais] fis e'
    d16[ cis] h8 r d
  }
}

SopranoLyrics = \lyricmode {
  Be -- _ ne --
  di -- ctus, qui
  ve -- nit, qui
  ve -- nit in
}

Organo = {
  \relative c {
    \clef bass
    \twofourtime \key d \major \time 2/4 \tempoMarkup "Andante"
    h4-\solo h'8 cis
    d4 r8 g, \gotoBar "15"
    h,4 h'8 cis %15
    d d16 cis d8 h
    ais4 r8 fis
    h, h'16 cis d8 h~
  }
}

BassFigures = \figuremode {
  r4. <6\\>8
  r2
  r4. <6\\>8
  <6>2
  r4. <7>8
  r2
}

\score {
  <<
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "vl" "solo" }
        \ViolinoSolo
      }
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "S"
        \new Voice = "Soprano" { \dynamicUp \Soprano }
      }
      \new Lyrics \lyricsto Soprano \SopranoLyrics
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
