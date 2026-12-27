\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 3/4 \tempoMarkup "Allegro"
    R2.*2
    d'4 fis a
    d d, r
    e e, r8 e'
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 3/4 \tempoMarkup "Allegro"
    R2.*2
    d'4 fis a
    d d, r
    cis cis, r
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 3/4 \autoBeamOff \tempoMarkup "Allegro"
    R2.*2
    d'4.^\tutti d8 d4
    R2.
    cis4. cis8 cis4
  }
}

SopranoLyrics = \lyricmode {
  Glo -- ri -- a,

  glo -- ri -- a,
}

Alto = {
  \relative c' {
    \clef alto
    \key d \major \time 3/4 \autoBeamOff \tempoMarkup "Allegro"
    R2.*2
    fis4.^\tutti fis8 fis4
    R2.
    e4. e8 e4
  }
}

AltoLyrics = \lyricmode {
  Glo -- ri -- a,

  glo -- ri -- a,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key d \major \time 3/4 \autoBeamOff \tempoMarkup "Allegro"
    R2.*2
    a4.^\tutti a8 a4
    R2.
    a4. a8 a4
  }
}

TenoreLyrics = \lyricmode {
  Glo -- ri -- a,

  glo -- ri -- a,
}

Basso = {
  \relative c {
    \clef bass
    \key d \major \time 3/4 \autoBeamOff \tempoMarkup "Allegro"
    R2.*2
    d4.^\tutti d8 d4
    R2.
    a'4. a8 a4
  }
}

BassoLyrics = \lyricmode {
  Glo -- ri -- a,

  glo -- ri -- a,
}

Organo = {
  \relative c {
    \clef bass
    \clef bass
    \key d \major \time 3/4 \tempoMarkup "Allegro"
    d8-\tutti fis16 e d8 fis16 e d e fis g
    a8 cis16 h a8 cis16 h a h cis a
    d4 d, r
    d8 fis16 e d8 fis16 e d e fis g
    a8 cis16 h a8 cis16 h a h cis a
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
