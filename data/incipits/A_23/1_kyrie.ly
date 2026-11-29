\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r4 d'2 d4
    d2 r
    r4 d d8( cis) c4
    h4. h8 a2
    g4 a h8 c d4
    c d e d
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r4 h'2 h4
    h2 r4 g
    g8( fis) f4 e4. fis8
    g d g2 fis4
    e fis g8 a h4
    a g g4. a8
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r4 d'2^\tutti d4
    d2 r
    r4 d d8[ cis] c4
    h4. h8 a2
    g4 a h8[ c] d4
    c d e d
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri --
  e
  e -- lei -- _
  son, e -- lei --
  son, e -- lei -- _
  _ son, "e -"
}

Alto = {
  \relative c' {
    \clef alto
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r4 g'2^\tutti g4
    g2 r4 g
    g8[ fis] f4 e4. fis8
    g[ d] g2 fis4
    e fis g8[ a] h4
    a g g4. a8
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri --
  e e --
  lei -- _ son, e --
  lei -- _ _
  son, e -- lei -- _
  _ _ son, "e -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r4 h2^\tutti h4
    h2 r
    R1
    r2 r4 d
    d8[ cis] c4 h g
    a h c c~
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri --
  e

  e --
  lei -- _ son, e --
  lei -- _ son, "e -"
}

Basso = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r4 g'2^\tutti g4
    g2 r
    R1*2
    r2 r4 g
    g8[ fis] f4 e4. fis8
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri --
  e

  e --
  lei -- _ son, "e -"
}

Organo = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r4 g2-\tutti g4
    g2 r4 \clef soprano << {
      r
      r d''' d8 cis c4
      h4. h8 a4
    } \\ {
      g4
      g8 fis f4 e4. fis8
      g d g2
    } >> \clef tenor d4
    d8 cis c4 h \clef bass g
    g8 fis f4 e4. fis8
  }
}

BassFigures = \figuremode {
  r1
  r
  r
  r
  <4 2>8 <5!> <6 4>4 <6>2
  <4 2>8 <5!> <6 4>4 r4. <6 5>8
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
        \set Staff.instrumentName = \markup \center-column { "A" "trb 1" }
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics

      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "T" "trb 2" }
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
