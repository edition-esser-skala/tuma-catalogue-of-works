\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 2/2 \tempoMarkup "Vivace"
    g'1
    a2 c
    h a
    g r8 d'( e) f-!
    e4( c') r c
    d,( c') r h\trill
    c( c,) r g'
    f( d,) r d'
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 2/2 \tempoMarkup "Vivace"
    R1
    c
    d2 f
    e d
    c c'~
    c h
    e1
    d
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 2/2 \autoBeamOff \tempoMarkup "Vivace"
    g'1
    a2 c
    h a
    g a4 h
    c g c2~
    c h
    c1
    R
  }
}

SopranoLyrics = \lyricmode {
  Al --
  le -- _
  lu -- _
  ia, al -- _
  le -- _ _
  lu --
  ia,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 2/2 \autoBeamOff \tempoMarkup "Vivace"
    R1
    c
    d2 f
    e d
    c e
    d g4 f
    e1
    f2 d
  }
}

AltoLyrics = \lyricmode {
  Al --
  le -- _
  lu -- _
  ia, al --
  le -- _ _
  lu --
  ia, "al -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 2/2 \autoBeamOff \tempoMarkup "Vivace"
    R1*5
    g1
    a2 c
    h a
  }
}

TenoreLyrics = \lyricmode {
  Al --
  le -- _
  lu \hy
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 2/2 \autoBeamOff \tempoMarkup "Vivace"
    R1*6
    c1
    d2 f
  }
}

BassoLyrics = \lyricmode {
  Al --
  le \hy
}

Organo = {
  \relative c {
    \clef soprano
    \key c \major \time 2/2 \tempoMarkup "Vivace"
    g''1
    << {
      a2 c
      h a
      g a4 h
      c g c2
    } \\ {
      c,1 %2
      d2 f
      e d
      c e
    } >>
    \clef tenor g,1
    \clef bass c,
    d2 f
  }
}

BassFigures = \figuremode {
  r1
  r
  r
  r
  r
  <5 4>2 <\t 3>
  <6> <5>
  <6> <6 3>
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
