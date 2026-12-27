\version "2.24.2"
\include "header.ly"

ClarinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    e'4 r8 d e4 r8 d
    e4 r8 g a g f d
    e4 r r2
    g4 r8 d e g4 fis8\trill
    g r r4 r2
  }
}

ClarinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c'4 r8 g g4 r8 g
    g4 r8 e' f c d4
    c r r2
    e4 r8 g, g4 c8 d
    d r r4 r2
  }
}

Timpani = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c4 r8 g c4 r8 g
    c4 r r r8 g
    c4 r r2
    c4 r8 g c4 r
    g8 r r4 r2
  }
}

ViolinoI = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c'16 c' h a g-! a( g f) e-! a( g f) e-! f( e d)
    c-! g'( f e) c'-! g( f e) a8 c4 h8
    c g16( g,) a( f') f( a,) g8 e'16( g,) f( d') d( f,)
    e-! e'( d c) g' g, h d e8 g4 fis8\trill
    g d'16( d,) e( c') c( e,) d8 h'16( d,) c( a') a( c,)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c16 e' d c e-! f( e d) c-! f( e d) c-! a( g f)
    e-! g'( f e) c'-! g( f e) d8 e f4\trill
    e8 r c' r c r c( h)\trill
    c16-! e,( d c) g' g, h d e8 d c4\trill
    h8 r g' r g r g( fis)\trill
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1
    c'4. c8 d e f4\trill
    e8 r r4 r2
    c4. d8 e d c[ h16 a]
    h8 r r4 r2
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
  Ky -- ri -- e e -- lei --
  son,
}

Alto = {
  \relative c' {
    \clef alto
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1
    g'4. g8 a g a[ g]
    g r r4 r2
    g4. g8 g a16[ h] c4
    h8 r r4 r2
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
  Ky -- ri -- e e -- lei --
  son,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1
    e4. e8 d c c[ h]
    c r r4 r2
    e4. d8 c d e[ d]
    d r r4 r2
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
  Ky -- ri -- e e -- lei --
  son,
}

Basso = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \autoBeamOff \tempoMarkup "Vivace"
    R1
    c4. e8 f e d[ g]
    c, r r4 r2
    c4. h8 c h a[ d]
    g, r r4 r2
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri -- e e -- lei --
  son,
  Ky -- ri -- e e -- lei --
  son,
}

Organo = {
  \relative c {
    \clef bass
    \key c \major \time 4/4 \tempoMarkup "Vivace"
    c4-\solo r8 h c4 r8 h
    c-\tutti d e c f e d g
    c,4 f8-\solo r e r d r
    c-\tutti d e h c h a d
    g,[ h']-\solo c r h r a r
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
