\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    g'2 a
    g g16(\p a) e( f) g( c) h( a)
    h2\f c
    h d16(\p e) h( c) d( e) h( c)
    d4\f h a2
    gis a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    e2 f
    e e16(\p f) c( d) e8 fis
    g1~\f
    g2 h16(\p c) g( a) h( c) gis( a)
    h4\f gis e2~
    e e4. e8
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    g'2^\tutti a
    g r
    h c
    h r
    h a
    gis a4 a8 a
  }
}

SopranoLyrics = \lyricmode {
  San -- _
  ctus,
  san -- _
  ctus,
  san -- _
  ctus Do -- mi -- nus
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    e2^\tutti f
    e r
    g1
    g2 r
    gis e
    e e4 e8 e
  }
}

AltoLyrics = \lyricmode {
  San -- _
  ctus,
  san --
  ctus,
  san -- _
  ctus Do -- mi -- nus
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    c1^\tutti
    c2 r
    d e
    d r
    d c
    h c4 c8 c
  }
}

TenoreLyrics = \lyricmode {
  San --
  ctus,
  san -- _
  ctus,
  san -- _
  ctus Do -- mi -- nus
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    c1^\tutti
    c2 r
    g'1
    g2 r
    e1
    e2 c4 c8 c
  }
}

BassoLyrics = \lyricmode {
  San --
  ctus,
  san --
  ctus,
  san --
  ctus Do -- mi -- nus
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Adagio"
    c2-\tutti c
    c r
    g'1
    g2 r
    e1
    e2 c
  }
}

BassFigures = \figuremode {
  <5 3>2 <6 4>
  <5 3>1
  <5 3>2 <6 4>
  <5 3>1
  <_+>2 <6 4>
  <5 _+> <6>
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
