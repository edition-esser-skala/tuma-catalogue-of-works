\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c'8. c16 c8 c d16 c h a g f' e d
    e d c d e d e fis g8 g16 fis e8 h
    c a d d, g g' g f
    e4 r8 c h16 c d c h d c h
    c8 c c4 h2
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    R1
    r2 g'8. g16 g8 g
    a16 g fis e d c' h a h a g a h g a h
    c8 c16 h a8 e f d g h,
    c e16 f g fis g a d,4 r8 g
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    c'8.^\tutti c16 c8 c d16[ c h a] g[ f' e d]
    e[ d c d] e[ d e fis] g8 g16[ fis] e8 h
    c[ a d d,] g g' g[ f]
    e4 r8 c h d4 c16[ h]
    c8 c c4 h2
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei -- _
  _ _ son, Chri -- ste e --
  lei -- son, e -- lei --
  son, e -- lei -- _ _
  son, e -- lei -- son,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1
    r2 g'8.^\tutti g16 g8 g
    a16[ g fis e] d[ c' h a] h[ a g a] h[ g a h]
    c8 c16[ h] a8 e f[ d g g,]
    c e16[ f] g[ fis g a] d,4 r8 g
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri -- e e --
  lei -- _ _ _
  son, Chri -- ste e -- lei --
  son, e -- lei -- son, "e -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*3
    c8.^\tutti c16 c8 c d16[ c h a] g[ f' e d]
    e[ d c d] e[ d e fis] g8 g16[ fis] e8 h
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri -- e e -- lei -- _
  _ _ son, Chri -- ste "e -"
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*4
    r2 g'8.^\tutti g16 g8 g
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri -- e "e -"
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c8-\tutti c'16 h a8 e f d g g,
    c c'16 h c8 a g \clef soprano << {
      g''16 fis e8 h
      c a d16 c h a h8 g' g f
    } \\ {
      g,8 g g
      a16 g fis e d8 d g g16 a h g a h
    } >>
    \clef tenor c,8. c16 c8 c d16 c h a g f' e d
    e d c d e d e fis \clef bass g,8. g16 g8 g
  }
}

BassFigures = \figuremode {
  r2 <6 5>
  r4. <6\\>8 r2
  r1
  r4 <6>8 <5> <6>2
  r2. <6>8 <5>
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
        \set Staff.instrumentName = "Basso"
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
