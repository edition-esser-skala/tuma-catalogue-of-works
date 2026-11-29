\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r4 d'2 d4
    d2 c8. a16 c16. a32 c16. e32
    a4 c,2 c4
    c2 h8. g16 h16. g32 h16. d32
    g4 b,2 b4
  }
}

ViolinoII = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r2 g'
    gis2 a8. a16 c16. a32 c16. e32
    a4 r e, fis
    fis2 g8. g16 h16. g32 h16. d32
    g4 r g,2
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r4 d'2^\tutti d4
    d2 c4 r
    r c2 c4
    c2 h4 r
    r b2 b4
  }
}

SopranoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
}

Alto = {
  \relative c' {
    \clef alto
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 g'4^\tutti g
    gis2 a4 r
    r2 e4 fis
    fis2 g4 r
    r2 g4 g
  }
}

AltoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 h4^\tutti h
    h e e r
    r2 c4 a
    a d d r
    r2 d4 es
  }
}

TenoreLyrics = \lyricmode {
  San -- ctus,
  san -- _ ctus,
  san -- ctus,
  san -- _ ctus,
  san -- ctus,
}

Basso = {
  \relative c {
    \clef bass
    \key g \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    r2 g'4^\tutti f
    e2 a,4 r
    r2 a'4 fis!
    d2 g,4 r
    r2 g'4 es
  }
}

BassoLyrics = \lyricmode {
  San -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
  san -- ctus,
}

Organo = {
  \relative c {
    \clef soprano
    \key g \major \time 4/4 \tempoMarkup "Adagio"
    r4 d''-\tutti \clef bass g,, f
    e2 a,4 r
    \clef soprano r4 c'' \clef bass a, fis!
    d2 g,4 r
    \clef soprano r b'' \clef bass g, es
  }
}

BassFigures = \figuremode {
  r2. <4 2>4
  <7 _+>1
  r2. <5>4
  <7 _+>1
  r2 <_->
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
