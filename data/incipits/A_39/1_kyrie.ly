\version "2.24.2"
\include "header.ly"

ViolinoI = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    a'4. a8 a cis16( d) d( e) e( a)
    a,8 a a d d h16( d) e( g) g( h,)
    a4 a8 a h2
    r8 ais16( h) h( cis) cis( d) e8 e e d
    d4 d4. cis8 h4
  }
}

ViolinoII = {
  \relative c' {
    \clef treble
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    fis4. fis8 e a16( h) h( cis) cis8
    a fis fis fis g4 g~
    g fis2 e4
    r8 fis16( gis) gis( ais) ais( h) cis4. h8
    h4 h8 a gis a4 gis8
  }
}

Soprano = {
  \relative c' {
    \clef soprano
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    a'4.^\tutti a8 a4 r
    r8 a a d d4 h
    a4 a8 a h2
    ais4 r r8 e' e d
    d4 d4. cis8 h4
  }
}

SopranoLyrics = \lyricmode {
  Ky -- ri -- e
  e -- le -- i -- son, e --
  lei -- son, e -- lei --
  son, e -- le -- i --
  son, e -- _ "lei -"
}

Alto = {
  \relative c' {
    \clef alto
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    fis4.^\tutti fis8 e4 r
    r8 fis fis fis g4 g
    g fis8 fis fis4 e
    fis r r8 cis cis fis
    gis4 gis e2
  }
}

AltoLyrics = \lyricmode {
  Ky -- ri -- e
  e -- le -- i -- son, e --
  lei -- son, e -- lei -- _
  son, e -- le -- i --
  son, e -- "lei -"
}

Tenore = {
  \relative c' {
    \clef tenor
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    d4.^\tutti d8 e4 r
    r8 d d d d4 e
    e d8 d d4 h
    cis r r8 ais ais h
    h4 h8[ a] gis a4 gis8
  }
}

TenoreLyrics = \lyricmode {
  Ky -- ri -- e
  e -- le -- i -- son, e --
  lei -- son, e -- lei -- _
  son, e -- le -- i --
  son, e -- lei -- _ \hy
}

Basso = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \autoBeamOff \tempoMarkup "Adagio"
    d4.^\tutti d8 cis4 r
    r8 c c c h4 e
    cis d8 d g,2
    fis4 r r8 fis' fis fis
    eis4 e e2
  }
}

BassoLyrics = \lyricmode {
  Ky -- ri -- e
  e -- le -- i -- son, e --
  lei -- son, e -- lei --
  son, e -- le -- i --
  son, e -- "lei -"
}

Organo = {
  \relative c {
    \clef bass
    \key d \major \time 4/4 \tempoMarkup "Adagio"
    d4.-\tutti d8 cis4 r
    r8 c c c h4 e
    cis d g,2
    fis4 r r8 fis' fis fis
    eis4 e e2
  }
}

BassFigures = \figuremode {
  r2 <6>
  r8 <4 2>4. <6>2
  <6 5> <7>4 <6>
  <_+>2 r8 <7> <\t> \bc <6>
  <7! 5!>4 <7 _+> <\t \t>8 <6 4> <5 \t> <\t _+>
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
