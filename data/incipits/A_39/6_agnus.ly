\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    a'4 a h2
    ais8 fis ais cis fis4 a,
    a a g8 a h4
    h ais h8 h d fis
    h4 h,8 h a4 a
    gis2 fis8 fis a cis
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    fis4 fis fis( e)
    fis8 fis ais cis fis4 fis,
    fis fis e fis
    e2 fis8 h d fis
    h4 fis,8 fis fis4 fis
    fis eis fis8 fis a cis
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    a'4^\tutti a h2
    ais r4 a
    a a8 a g[ a] h4
    h ais h2
    r4 h8 h a4 a
    gis2 fis
  }
}

SopranoLyrics = \lyricmode {
  A -- gnus De --
  i, qui
  tol -- lis pec -- ca -- ta
  mun -- _ di:
  Mi -- se -- re -- re
  no -- bis.
}

Alto = {
  \relative c' {
    \clef alto
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    fis4^\tutti fis fis e
    fis2 r4 fis
    fis fis8 fis e4 fis
    e2 fis
    r4 fis8 fis fis4 fis
    fis eis fis2
  }
}

AltoLyrics = \lyricmode {
  A -- gnus De -- _
  i, qui
  tol -- lis pec -- ca -- ta
  mun -- di:
  Mi -- se -- re -- re
  no -- _ bis.
}

Tenore = {
  \relative c' {
    \clef tenor
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    d4^\tutti d d h
    cis2 r4 cis
    h h8 h h[ cis] d4
    e cis d2
    r4 d8 d dis4 dis
    cis2 cis
  }
}

TenoreLyrics = \lyricmode {
  A -- gnus De -- _
  i, qui
  tol -- lis pec -- ca -- ta
  mun -- _ di:
  Mi -- se -- re -- re
  no -- bis.
}

Basso = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    d4^\tutti d g,2
    fis r4 fis'
    dis dis8 dis e4 d
    cis2 h
    r4 h8 h his4 his
    cis2 fis,
  }
}

BassoLyrics = \lyricmode {
  A -- gnus De --
  i, qui
  tol -- lis pec -- ca -- ta
  mun -- di:
  Mi -- se -- re -- re
  no -- bis.
}

Organo = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    d2-\tutti g,
    fis r4 fis'
    dis2 e4 d
    cis2 h
    r4 h his2
    cis fis,
  }
}

BassFigures = \figuremode {
  r2 <7>4 <6>
  <_+>2. <_!>4
  <6 5>2. <6>4
  <7> <6\\> r2
  r <7! 5 _+>2
  <4>4 <_+>2.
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
