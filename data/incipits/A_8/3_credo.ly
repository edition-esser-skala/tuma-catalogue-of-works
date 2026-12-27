\version "2.24.2"
\include "header.ly"

ClarinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    g''4 r g8 f16 e d4
    e r r e
    d r r2
    \pa e8 e16 e e4 \pd r \pa d8 d
    d4 \pd r r \pa e8 fis \pd
  }
}

ClarinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    e'4 r e8 d16 c g4
    g r r c
    g r r2
    e'8 e16 e e4 r d8 d
    d4 r r e8 d
  }
}

Timpani = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    c4 r r r8 g
    c4 r8 g c4 r8 c
    g4 r r2
    R1
    g8 r r4 r2
  }
}

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    c'16 g' f e g f e d c g' f e d e f d
    e c, e f g d' e f e g a h c g f e
    d g, g' a h a gis a gis fis e d e d c h
    c a h c d e fis g a c, h g' a, fis'!( e fis)
    g, g' a h c a e fis g h, c d e c h a
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    c'16 g' f e g f e d c g' f e d e f d
    e c, e f g d' e f e g a h c g f e
    d g, g' a h a gis a gis fis e d e d c h
    c a h c d e fis g a c, h g' a, fis'!( e fis)
    g, g' a h c a e fis g h, c d e c h a
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    c'4 h8 c c c c h
    c4 d8 d e[ d] c4
    h h8 h h h h h
    c2~ c8[ h] a8. a16
    g8 r r4 r2
  }
}

SopranoLyrics = \lyricmode {
  Cre -- do in u -- num Do -- mi --
  num Je -- sum Chri -- stum,
  Fi -- li -- um De -- i u -- ni --
  ge -- _ ni --
  tum,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    g'4 g8 e g a g g
    e g g g16 g g8[ f] e8. e16
    d8 g g gis gis4 gis
    e a~ a8 g fis8. fis16
    g8 r r4 r2
  }
}

AltoLyrics = \lyricmode {
  Cre -- do ex Pa -- tre na -- tum
  an -- te o -- mni -- a sae -- _ cu --
  la, De -- um de De -- o,
  lu -- men __ de lu -- mi --
  ne,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    e8 e d c e4 d8 d
    e e d h g8. g16 g8 g
    g g d' d d d d d
    c16[ h] c8 c e d d16 d d8 d
    h r r4 r2
  }
}

TenoreLyrics = \lyricmode {
  Cre -- do De -- um ve -- rum
  de De -- o ve -- ro, ge -- ni -- tum non
  fa -- ctum, con -- sub -- stan -- ti -- a -- lem
  Pa -- tri, per quem o -- mni -- a fa -- cta
  sunt,
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Allegro"
    c'4 g8 a e f g4
    c,8 c h g c[ d] e f
    g g, g' f e4 e8 e
    a a,16 a a'8 g! fis g d8. d16
    g,8 r r4 r2
  }
}

BassoLyrics = \lyricmode {
  Pa -- trem o -- mni -- po -- ten --
  tem, fa -- cto -- rem coe -- li et
  ter -- rae, vi -- si -- bi -- li -- um
  o -- mni -- um et in -- vi -- si -- bi -- li --
  um,
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Allegro"
    c8-\tutti c' g a e f g g,
    c c h g c d e f
    g g, g' f e fis gis e
    a a, a' g fis g d d
    g, r r c'-\solo h r c, d
  }
}

\score {
  <<
    \new StaffGroup <<
      \new Staff <<
        \set Staff.instrumentName = \markup \center-column { "clno" "1, 2" }
        \partCombine #'(0 . 10) \ClarinoI \ClarinoII
      >>
    >>
    \new Staff {
      \set Staff.instrumentName = "timp"
      \Timpani
    }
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
  >>
}
