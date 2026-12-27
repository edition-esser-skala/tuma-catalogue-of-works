\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key e \minor \time 4/4 \tempoMarkup "Tempo moderato"
    R1*2
    r8 e g'4 fis4. \tuplet 3/2 8 { gis16 a h }
    e,4~ e8 \tuplet 3/2 8 { a16 h c } fis,8 e fis, dis'\trill
    e e, r \tuplet 3/2 8 { g'16 fis e } \appoggiatura e dis8 h'16( g) h( fis) h( e,)
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key e \minor \time 4/4 \tempoMarkup "Tempo moderato"
    R1*2
    r8 h' e4~ e8 d16( cis) d4~
    d8 c16( h) c4\trill h c8 h~
    h a16 g a8 ais h e d( c)
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key e \minor \time 4/4 \autoBeamOff \tempoMarkup "Tempo moderato"
    R1*2
    h'4 e e8[ d16 cis] d4~
    d8 c16[ h] c4 h8 h c h16 h
    h8[ a16 g] a8 ais h r r4
  }
}

SopranoLyrics = \lyricmode {
  Be -- ne -- di -- ctus, __
  qui ve -- nit in no -- mi -- ne
  Do -- _ mi -- ni,
}

Alto = {
  \relative c' {
    \clef alto
    \key e \minor \time 4/4 \autoBeamOff \tempoMarkup "Tempo moderato"
    R1*2
    g'4. g8 fis4 fis8 fis
    e4 e8 a a[ g] fis fis
    e4. e8 fis r r4
  }
}

AltoLyrics = \lyricmode {
  Be -- ne -- di -- ctus, qui
  ve -- nit in no -- mi -- ne
  Do -- mi -- ni,
}

Tenore = {
  \relative c' {
    \clef tenor
    \key e \minor \time 4/4 \autoBeamOff \tempoMarkup "Tempo moderato"
    R1*2
    e4. e8 cis d r d
    h c r e fis[ e] e dis
    e e,4 e'8 dis r r4
  }
}

TenoreLyrics = \lyricmode {
  Be -- ne -- di -- ctus, qui
  ve -- nit in no -- mi -- ne
  Do -- _ mi -- ni,
}

Basso = {
  \relative c {
    \clef bass
    \key e \minor \time 4/4 \autoBeamOff \tempoMarkup "Tempo moderato"
    R1*2
    e4. c'8 ais h r h
    gis a r a dis, e16 e a,8[ h]
    c4. c8 h r r4
  }
}

BassoLyrics = \lyricmode {
  Be -- ne -- di -- ctus, qui
  ve -- nit in no -- mi -- ne Do --
  _ mi -- ni,
}

Organo = {
  \relative c {
    \clef bass
    \key e \minor \time 4/4 \tempoMarkup "Tempo moderato"
    e8-\solo e' r16 e c16. h32 ais8 h h,16 d' h16. a32
    gis8 a a,16 c' a16. fis!32 dis8 e a, h
    e-\tutti e' r16 e c16. h32 ais8 h h,16 d' h16. a32
    gis8 a a,16 c' a16. fis!32 dis8 e a, h
    c c c c h r r4
  }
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
  >>
  \layout { \override Score.SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/16) }
}
