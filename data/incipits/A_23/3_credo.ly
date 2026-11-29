\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    R1*5
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    R1*5
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    d'4^\solo h8 d e d c4
    h r8 h h a16[ g] a8[ d]
    h a g4 fis r
    R1
    r4 d'8 d d4 h
  }
}

SopranoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten --
  tem, fa -- cto -- rem coe --
  li et ter -- rae,

  et in u -- num,
}

Alto = {
  \relative c' {
    \clef alto
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    r2 r4 r8 a'^\solo
    a g16[ fis] g4 fis r8 fis
    g fis e4 d r
    R1
    r2 r4 g8 a
  }
}

AltoLyrics = \lyricmode {
  fa --
  cto -- rem coe -- li, coe --
  li et ter -- rae,

  et in
}

Tenore = {
  \relative c' {
    \clef tenor
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*2
    r2 r4 d8^\solo d
    h4 c8 d e e16 e c8 c
    c h a8. g16 g4 r
  }
}

TenoreLyrics = \lyricmode {
  vi -- si --
  bi -- li -- um o -- mni -- um et in --
  vi -- si -- bi -- li -- um,
}

Basso = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*2
    r4 a'8^\solo a d,4 e8 fis
    g8. g16 g4 g4. a8
    fis g g fis g4 r
  }
}

BassoLyrics = \lyricmode {
  vi -- si -- bi -- li -- um
  o -- mni -- um et in --
  vi -- si -- bi -- li -- um,
}

Organo = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    g4-\solo g'8 h c g4 fis8
    g8. a16 h8 g d8. e16 fis8 d
    g d4 cis8 d c h a
    g g'16 f e8 d c d e c
    d g, d' d, g' a h a
  }
}

BassFigures = \figuremode {
  r4. <6> <2>8 <6>
  r4 <6>2.
  r4 <2>8 <6> r2
  r4 <6> r2
  <7 _+>4 <5 4>8 <\t _+> r2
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
