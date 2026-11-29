\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    R1
    r2 r16 d'' d f, e d' c8
    r16 c c e, d c' h8 r16 h h d, c h' a8
    r16 a a c, h h' e, d cis a d e e8. d16
    d4 r r2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    R1
    r2 r4 r16 g' e' e
    e,4 r16 g d' d d,4 r16 e c' c
    d,4 r8 h' e, d4 cis8
    d4 r r2
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    g'8^\solo a16 h c8 h16[ a] h8 g d' e16[ fis]
    g8 e c4 h r
    R1*3
  }
}

SopranoLyrics = \lyricmode {
  Glo -- ri -- a in ex -- cel -- sis, in ex --
  cel -- sis De -- o.
}

Alto = {
  \relative c' {
    \clef alto
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*4
    d8^\solo e16 fis g8 fis16[ e] fis8 d a' h16[ c!]
  }
}

AltoLyrics = \lyricmode {
  Glo -- ri -- a in ex -- cel -- sis, in "ex -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*5
  }
}

TenoreLyrics = \lyricmode {
  %tacet
}

Basso = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*5
  }
}

BassoLyrics = \lyricmode {
  %tacet
}

Organo = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \tempoMarkup "[no tempo]"
    g'4-\solo e8 fis g g, g' fis
    e4 e8 fis g h c4
    a h g a
    fis g g8 fis16 g a8 a,
    d4 h8 cis d e fis d
  }
}

BassFigures = \figuremode {
  r4 <6>2.
  q2 r8 q <9> <8>
  r4 <9>8 <8> r4 <9>8 <8>
  <6 5>4 <5>8 <6> <4\+ 2> <6> <4> <_+>
  r4 <6>2.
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
