\version "2.24.2"
\include "header.ly"

ViolinoIeII = {
  \relative c' {
    \clef treble
    \key e \minor \time 4/4 \tempoMarkup "[no tempo]"
    h''4~ h16 h g dis e dis e8~ e16 g e h
    c h c8~ c16 e c gis a gis a8~ a16 c h a \gotoBar "7"
    e'16 g, fis e h8 dis' e e, r4
    R1*2
  }
}

Alto = {
  \relative c' {
    \clef alto
    \key e \minor \time 4/4 \autoBeamOff \tempoMarkup "[no tempo]"
    R1*2 \gotoBar "7"
    r2 h'4.^\solo g16[ fis]
    e[ dis] e4 g16 e c[ h] c4 a'8
    dis,[ fis] h a g16[ fis] e8 r g
  }
}

AltoLyrics = \lyricmode {
  Be -- ne -- di -- ctus,
  be -- ne -- di -- ctus,
  be -- ne -- di -- ctus, qui
}

Organo = {
  \relative c {
    \clef bass
    \key e \minor \time 4/4 \tempoMarkup "[no tempo]"
    e'8-\solo e,16. dis32 e8. fis16 g8 e16 fis g8 gis
    a a,16 h c8. h16 a8 fis'16 e dis8 h \gotoBar "7"
    h4 h8 h e, e'16 dis e8 fis
    g g16 fis g8 e a a16 g a8 fis
    h h,16 cis dis8 h e fis g e
  }
}

BassFigures = \figuremode {
  r4.. <6\\>16 <6>4. q8
  r4 <6>8. <6\\>16 r4 <6>
  <6 4>4 <5 \t>8 <\t _+> r2
  <6>1
  <_+>4 <6>2.
}

\score {
  <<
    \new StaffGroup <<
      \new Staff {
        \set Staff.instrumentName = \markup \center-column { "vl" "1, 2" }
        \ViolinoIeII
      }
    >>
    \new ChoirStaff <<
      \new Staff {
        \set Staff.instrumentName = "A"
        \new Voice = "Alto" { \dynamicUp \Alto }
      }
      \new Lyrics \lyricsto Alto \AltoLyrics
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
