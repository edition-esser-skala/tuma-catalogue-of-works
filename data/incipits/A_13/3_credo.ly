\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c'8 c h4 c r
    r c8 c c h16 a h8 h
    e d c d16 c h8 a16 g h8 a16 h
    c h c8 d c16 d e8 e c e
    a,4 a8 a h c4 h8
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c'8 c h4 c r
    r c8 c c h16 a h8 h
    e d c d16 c h8 a16 g h8 a16 h
    c h c8 d c16 d e8 e c e
    a,4~ a8 a h c4 h8
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    c'8^\tutti c16 c h8 h c c r4
    r c8 c c h16[ a] h8 h
    e d c d16 c h a g8 h a16 h
    c[ h] c8 d c16 d e8 e16 e c8 e
    a,4 a8 a h c c[ h]
  }
}

SopranoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten -- tem,
  et ex Pa -- tre na -- tum
  an -- te o -- mni -- a sae -- cu -- la, De -- um de
  De -- o, lu -- men de lu -- mi -- ne, De -- um
  ve -- rum de De -- o "ve -"
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    g'8^\tutti g16 g g8 g g g16 g g8 g
    g e16 f g8 g, g' g g g16 g
    g8 g16 g g8 fis g g g8. g16
    g4 r8 g g g g g16 g
    f4 f8 f g g g8. g16
  }
}

AltoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten -- tem, fa -- cto -- rem
  coe -- li et ter -- rae, vi -- si -- bi -- li -- um
  o -- mni -- um et in -- vi -- si -- bi -- li --
  um, in u -- num Do -- mi -- num,
  Fi -- li -- um u -- ni -- ge -- "ni -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    e8^\tutti e16 e d8 d e e r d16 d
    e8 e e e16 e d8 d d c16[ h]
    c8 d16 d e8 c d d d8. d16
    c4 r8 h c c16 c c8. c16
    c4 d8 d d e16 e d4
  }
}

TenoreLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten -- tem, et in
  u -- num Do -- mi -- num Je -- sum Chri -- stum,
  Fi -- li -- um De -- i u -- ni -- ge -- ni --
  tum, qui pro -- pter nos ho -- mi --
  nes, pro -- pter no -- stram sa -- "lu -"
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    c8^\tutti c16 c g'8 g, c c r4
    r2 g'8. g16 f8 g
    c, h a8. a16 g8 g' f f
    e c h g c4 e8 e
    f4 f8 d g4. g8
  }
}

BassoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten -- tem,
  ge -- ni -- tum non
  fa -- ctum, con -- sub -- stan -- ti -- a -- lem
  Pa -- tri, per quem o -- mni -- a,
  o -- mni -- a fa -- cta
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "[no tempo]"
    c4-\tutti g'8 g, c4 h
    c4. c8 g'4. g8
    c, h a4 g8 g' f4
    e8 c h g c4 e
    f8 e f d g c, g' g,
  }
}

BassFigures = \figuremode {
  r1
  r2 <4>8 <3>4.
  r8 <6> <7> <6\\>4. <4>4
  <6>1
  r2. <4>8 <3>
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
