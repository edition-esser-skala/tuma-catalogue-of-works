\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 3/2 \tempoMarkup "[no tempo]"
    a'1 a2
    h1 h2
    h1 r2
    a'4( h) a( h) a( d)
    a( h) a( h) a( d)
    a1\trill a,2
    h1 h2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 3/2 \tempoMarkup "[no tempo]"
    fis1 fis2
    fis1 fis2
    g1 r2
    fis'4( g) fis( g) fis2
    fis4( g) fis( g) fis2
    fis1\trill fis,2
    fis1 fis2
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 3/2 \autoBeamOff \tempoMarkup "[no tempo]"
    a'1^\tutti a2
    h1 h2
    h1.
    a2 r r
    R1.
    a1 a2
    h1 h2
  }
}

SopranoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san --
  ctus,

  san -- ctus,
  san -- ctus,
}

Alto = {
  \relative c' {
    \clef alto
    \key d \major \time 3/2 \autoBeamOff \tempoMarkup "[no tempo]"
    fis1^\tutti fis2
    fis1 fis2
    g1.
    fis2 r r
    R1.
    fis1 fis2
    fis1 fis2
  }
}

AltoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san --
  ctus,

  san -- ctus,
  san -- ctus,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key d \major \time 3/2 \autoBeamOff \tempoMarkup "[no tempo]"
    d1^\tutti d2
    d1 d2
    d1.
    d2 r r
    R1.
    d1 d2
    d1 d2
  }
}

TenoreLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san --
  ctus,

  san -- ctus,
  san -- ctus,
}

Basso = {
  \relative c {
    \clef bass
    \key d \major \time 3/2 \autoBeamOff \tempoMarkup "[no tempo]"
    d1^\tutti d2
    h1 h2
    g1.
    d'2 r r
    R1.
    d1 d2
    h1 h2
  }
}

BassoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san --
  ctus,

  san -- ctus,
  san -- ctus,
}

Organo = {
  \relative c {
    \clef bass
    \key d \major \time 3/2 \tempoMarkup "[no tempo]"
    d1-\tutti d2
    h1 h2
    g1.
    d2 r r
    d' r r
    d1 d2
    h1 h2
  }
}

BassFigures = \figuremode {
  %tacet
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
