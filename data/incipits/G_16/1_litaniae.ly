\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    a''8-\solo a,16 h cis8 d e16 cis a8~ a h
    cis4 cis8 d e fis16 gis a8 d,
    cis4 h a r
    R1
    r2 r4 h8 h
    cis16 dis e8 e dis e e e e
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    r2 a''8-\solo a,16 h cis8 d
    e16 cis a8~ a h cis4 cis8 h
    a4 gis a r
    R1
    r2 r4 gis8 gis
    a e fis4 e8 e h' h
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key a \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    R1*2
    r2 e'8^\solo a,16[ h] cis8 d
    e16[ cis] a4 h8 cis4. d8
    e[ fis16 e] d8[ cis] h4 h8 h
    cis16[ dis] e8 e[ dis] e4 e8 e
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri -- e e --
  lei -- son, Chri -- ste e --
  lei -- _ son, Ky -- ri --
  e e -- lei -- son, Chri -- ste
}

Alto = {
  \relative c' {
    \clef alto
    \key a \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    R1*4
    r2 r4 gis'8 gis
    a e e[ fis] e4 gis8 gis
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri --
  e e -- lei -- son, Chri -- ste
}

Tenore = {
  \relative c' {
    \clef tenor
    \key a \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    R1*3
    e8^\solo a,16[ h] cis8 d e16[ cis] a4 h8
    cis d16[ cis] h8[ a] gis4 e'8 e
    e h h4 h h8 h
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri -- e e -- lei -- son, Chri --
  ste e -- lei -- son, Ky -- ri --
  e e -- lei -- son, Chri -- ste
}

Basso = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    R1*4
    r2 r4 e8 e
    a gis16[ a] h8[ h,] e4 e8 e
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri --
  e e -- lei -- son, Chri -- ste
}

Organo = {
  \relative c {
    \clef bass
    \key a \major \time 4/4 \tempoMarkup "Allegro"
    a4.-\solo h8 cis4. h8
    a4 r a4. d8
    e2 a,4 s
    s1*3
  }
}

BassFigures = \figuremode {
  r2.. <6>8
  r2.. q8
  <6 4>4 <5 _+>2.
  r1*3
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
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
