\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "[no tempo]"
    R1
    r2 d'4 h
    r8 e d cis d4 cis
    r8 a a a fis d fis g
    a4 cis d r
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "[no tempo]"
    R1
    a'4 fis r8 a d, e16 fis
    g4 fis8 r r e e e
    cis a h cis d16 e fis8 a g16 fis
    e4 e8 e fis fis16 fis h8 h
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1
    r2 d'4^\tutti h
    r8 e d cis d4 cis
    r8 a a a fis[ d] fis g
    a a cis4 d8 d r4
  }
}

SopranoLyrics = \lyricmode {
  Pa -- trem
  o -- mni -- po -- ten -- tem,
  fa -- cto -- rem coe -- li et
  ter -- rae, et ter -- rae,
}

Alto = {
  \relative c' {
    \clef alto
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1
    a'4^\tutti fis r8 a d, e16[ fis]
    g4 fis8 r r e e e
    cis[ a] h cis d16[ e] fis8 a g16[ fis]
    e4 e8 e fis fis16 fis h8 h
  }
}

AltoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po --
  ten -- tem, fa -- cto -- rem
  coe -- li et ter -- rae, vi -- si --
  bi -- li -- um o -- mni -- um et "in -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    a4^\tutti fis r8 h g e
    r e' d cis16[ h] a8 fis h4
    h8 h a cis h4 a
    r2 d8 d d d16 d
    cis8 h16 a cis8 cis d d16 d d8 e
  }
}

TenoreLyrics = \lyricmode {
  Cre -- do in u -- num,
  in u -- num De -- um, Pa --
  trem o -- mni -- po -- ten -- tem,
  vi -- si -- bi -- li -- um
  o -- mni -- um, vi -- si -- bi -- li -- um et "in -"
}

Basso = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    r4 d^\tutti h r8 e
    cis h16[ a] d8 e fis4 g
    r8 e fis16[ gis] a8 a[ gis] a4
    R1
    a8 a a a16 a fis8 e16 d g8 e
  }
}

BassoLyrics = \lyricmode {
  Cre -- do in
  u -- num De -- um, Pa -- trem
  o -- mni -- po -- ten -- tem,

  vi -- si -- bi -- li -- um o -- mni -- um et "in -"
}

Organo = {
  \relative c {
    \clef tenor
    \key d \major \time 4/4 \tempoMarkup "[no tempo]"
    a'4-\tutti \clef bass d, h r8 e
    cis h16 a d8 e fis4 g
    e fis16 gis a8~ a8 gis a4
    \clef soprano << { r8 a' a a } \\ { cis, a h cis } >> \clef tenor d d d d
    \clef bass a a a a fis e16 d g8 e
  }
}

BassFigures = \figuremode {
  r1
  <6>2 q
  r2 <2>
  r1
  r2 <6>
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
