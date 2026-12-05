\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Andante"
    c'4 h c8 c d4
    e r r2
    R1*3
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Andante"
    c'4 h c8 c d4
    e r r2
    R1*3
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    c'4^\tutti h c8 c \appoggiatura e8 d4\trill
    e e^\solo d4. c16[ h]
    c8 a d4 c4. h16[ a]
    h8 g d'4 d8[ c16 h] c4~
    c h \appoggiatura h8 a2\trill
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son, e -- lei -- _
  _ son, e -- lei -- _
  _ son, e -- lei -- son, __
  e -- "lei -"
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    g'4^\tutti g e8 g a[ g]
    g4 r8 e^\solo fis4 gis
    a r8 d, e4 fis
    g! r8 d e4. a16[ g]
    fis4 g g fis
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son, e -- lei -- _
  son, e -- lei -- _
  son, e -- lei -- _
  son, e -- lei \hy
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    e4^\tutti d c8 c c[ h]
    c4 r r2
    R1*3
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Andante"
    c'4^\tutti g a8 e f[ g]
    c,4 r r2
    R1*3
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Andante"
    c'4-\tutti g a8 e f g
    c,4 c'-\solo h2
    a4 h a2
    g4 r8 h, c2
    d4 e c d
  }
}

BassFigures = \figuremode {
  r2 r8 <6> <6 5>4
  r2 <5\+>4 <6\\>
  r2 <5>4 <6\\>
  r2 <9>4 <8>
  <7 _+>2 <6 5>4 <_+>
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
        \set Staff.instrumentName = "A"
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics

      \new Staff {
        \set Staff.instrumentName = "T"
        \new Voice = "Tenore" { \dynamicUp \Tenore }
      }
      \new Lyrics \lyricsto Tenore \TenoreLyrics

      \new Staff {
        \set Staff.instrumentName = "B"
        \new Voice = "Basso" { \dynamicUp \Basso }
      }
      \new Lyrics \lyricsto Basso \BassoLyrics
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
