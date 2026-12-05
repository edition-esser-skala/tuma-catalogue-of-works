\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    R1*5
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    R1*5
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    r4 r8 d'^\solo e[ c16 h] a8 h
    c c16 c c8 c16 c h8 c16 c c8 h
    c g g a a g4 fis8
    g4 r r d'8 d16 d
    c8 d e d16[ c] \appoggiatura c8 h4\trill a
  }
}

SopranoLyrics = \lyricmode {
  Lau -- da -- _ mus
  te, be -- ne -- di -- ci -- mus te, ad -- o -- ra -- mus
  te, glo -- ri -- fi -- ca -- _ mus
  te, Do -- mi -- ne
  De -- us, A -- gnus De -- i,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    g'8^\solo e f g c, e f8. f16
    e8 g4 g8 g g a[ g]
    g4 r r2
    d8 d16 d g8 f e a a gis
    a4 e8 f f[ e] e4
  }
}

AltoLyrics = \lyricmode {
  Et in ter -- ra pax ho -- mi -- ni --
  bus bo -- nae vo -- lun -- ta --
  tis,
  Do -- mi -- ne Fi -- li u -- ni -- ge -- ni --
  te, Je -- su Chri -- ste,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1
    r4 e8^\solo e16 e d8 e16 e d4
    e e8 e d c16[ h] c8 h16 a
    h[ a] g8 r4 r2
    r4 a8 a16 a a8[ gis] a e'^\tutti
  }
}

TenoreLyrics = \lyricmode {
  Gra -- ti -- as a -- gi -- mus ti -- %2
  bi pro -- pter ma -- gnam glo -- ri -- am
  tu -- am,
  Fi -- li -- us Pa -- tris, qui
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*2
    c4^\solo c8 c h e a, d
    g, g g h c c16 c h8. h16
    a4 r r2
  }
}

BassoLyrics = \lyricmode {
  Do -- mi -- ne De -- us, Rex coe --
  le -- stis, De -- us Pa -- ter o -- mni -- po --
  tens,
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c4.-\solo h8 c4 d
    c4. c8 g' e f g
    c,4. c8 h e a, d
    g,4. g8 c4 h
    a8 h c d e4 a,
  }
}

BassFigures = \figuremode {
  r4 <2>8 <6>4. <5>8 <6>
  r2. <6 5>4
  r4. <6>8 <7>4 q8 <_+>
  r2 <5>8 <6> <7> <6\\>
  r4 <6>8 <5> <5 4> \bc <\t _+>4.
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
