\version "2.24.0"

titleLeft = "Blues "
titleRight = "March"
titleFull = "Blues March"
composerName = "B. Golson"
arranger = ""
copyright = ""

%{

killPreview ; rm blues-march*pdf ;  lilypond ly/songs/jazz/blues-march.ly  ; for file in blues-march*.pdf ; do op $file ; done  

killPreview
rm blues-march*pdf
lilypond ly/songs/jazz/blues-march.ly
mv blues-march*.pdf pdf/songs/jazz
for file in pdf/songs/jazz/blues-march*.pdf ; do op $file ; done  

git add . ; git commit -m"fixing pitch" ; git push 
lynx http://altjazz.org/cgi-bin/pullLessons.pl

%}

\include "../../../../engraving/flaming-libs/flaming-standard.ily"
\include "../../../../engraving/flaming-libs/flaming-chords.ily"
\include "../../../../engraving/flaming-libs/flaming-fonts.ily"

\paper {

  top-margin = #2
  right-margin = #14

  % First page spacing after header
  markup-system-spacing.padding = #6

  % Subsequent page spacing after header
  top-system-spacing.minimum-distance = #24

  % Spacing in between systems
  system-system-spacing.basic-distance = #0

  % Space after score, before the next score
  score-system-spacing.minimum-distance = #0

  page-breaking = #ly:minimal-breaking

  ragged-bottom = ##t
  ragged-last-bottom = ##t

  #(define fonts
    (make-pango-font-tree "Marker Felt" 
                          "Highlander ITC TT" 
                          "LilyJAZZText"
                           (/ myStaffSize 20)))
}

\include "ly/ily/layout-songs.ily"


\layout {
    \context {
        \Staff
            \override VerticalAxisGroup.default-staff-staff-spacing = #'(
                (basic-distance . 0)
                (minimum-distance . 0)
                (padding . 0)
            )
    }
    \context {
        \RhythmicStaff
            \override VerticalAxisGroup.default-staff-staff-spacing = #'(
                (basic-distance . 0)
                (minimum-distance . 0)
                (padding . 1)
            )
    }
    \context {
        \ChordNames
            \override VerticalAxisGroup.default-staff-staff-spacing = #'(
                (basic-distance . 0)
                (minimum-distance . 0)
                (padding . 0)
            )
    }
}

structure = \relative c' { 

    \key bf \major
    \tempo 4=128
    \time 4/4

    \partial 16 
    s16 

    \repeat volta 2 {
        \bar "S[|:"
        s1*4 \break
        s1*4 \break
        s1*3
    }
    \alternative {
        { s1 \endRepeat }
        { s1 }
    }
    \bar "||"
}

atCoda = <>^\markup { \translate #'( -10 . 1.75) \huge \bold \musicglyph #"scripts.coda" }

structureCoda = \relative c' { 
    \noPageBreak
    \time 3/4
    \override Score.RehearsalMark.self-alignment-X = #LEFT 
    \key af \major 
    \once \override Score.RehearsalMark.extra-offset = #'( -12 . -2 ) 
    \once \override Score.RehearsalMark.font-size = #8 
    \mark \markup { \musicglyph #"scripts.coda" }
    s2.*19
    \bar "|."
}

rehearsalMarkTweaksForC = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( -4 . 1 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT
 
    s16
    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    s1*4 \break 
    s1*4 \break 
    s1*5
}

rehearsalMarkTweaksForBb = \relative c' { 
    \rehearsalMarkTweaksForC
}

rehearsalMarkTweaksForEb = \relative c' { 
    \rehearsalMarkTweaksForC
}

chordsIntro = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t
}

chordsForm = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    s16
    bf1:7 | ef:7 | bf:7 | s | 
    ef1:7 | s | g2:m7.5- af:13 | a:13 bf:7.8+.9+ | 
    ef1:m7/c | f:7 | bf2:7 df:13 | gf:13 cf:9 || bf2:7 cf:m11 ||
}
chordsFormForFlats = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    s16
    bf1:7 | ef:7 | bf:7 | s | 
    ef1:7 | s | g2:m7.5- af:13 | bff:13 bf:7.8+.9+ | 
    ef1:m7/c | f:7 | bf2:7 df:13 | gf:13 cf:9 || bf2:7 cf:m11 ||
}

chordsFormArr = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    s16
    bf1:9 | ef:9 | bf:9 | bf:aug7.9- | 
    ef2:9 af:13| df:9 gf:13 | g2:m7.5- af:13 | a:13 bf:aug7.9- | 
    c1:m7.5- | f:13.9- | bf2:9 df:9 | gf:13 b:9 || gf2:7 b:9 ||
}
chordsFormArrForFlats = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    s16
    bf1:9 | ef:9 | bf:9 | bf:aug7.9- | 
    ef2:9 af:13| df:9 gf:13 | g2:m7.5- af:13 | bff:13 bf:aug7.9- | 
    c1:m7.5- | f:13.9- | bf2:9 df:9 | gf:13 cf:9 || gf2:7 cf:9 ||
}

chordsCoda = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    % \set noChordSymbol = ##t
}


melodyPartOne = \relative c'  {
    f16 || 
    bf2 d16 bf r8 r8. bf16 | df2 ef16 df r8 r8. f,16 | 
    bf2. d8. 16 | bf2 af4 \glissando \hideNotes \grace { ef4 } \unHideNotes r8. f16 |
    
    bf8. 16 df8. 16 \tuplet 3/2 4 { ef8 ff ef df bf df } | bf8. 16 af8. 16 gf8. 16 df8. ef16 | 
}

melodyPartTwo = \relative c' { 
    f2 ~ \tuplet 3/2 4 { f4 8 af f af } | fs2 r8. g16 cf8. df16 | 

    bf4. af16 gf?  bf4. af16 gf | a4-. 
}
melodyPartTwoForFlats = \relative c' { 
    f2 ~ \tuplet 3/2 4 { f4 8 af f af } | gf2 r8. g16 cf8. df16 | 

    bf4. af16 gf?  bf4. af16 gf | a4-. 
}
harmonyPartTwo = \relative c'  {
    bf2 c | cs d | 

    gf4. f16 ef  gf4. f16 ef | f4-.
}
harmonyPartTwoForFlats = \relative c'  {
    bf2 c | df d | 

    gf4. f16 ef  gf4. f16 ef | f4-.
}

melodyPartThree = \relative c'' { 
    f8. f16 \tuplet 3/2 { ef8 c a } f8. ef16 | 
    d8 bf'2.. ~ | 2. r8. f16 || bf2.\repeatTie r4 ||  
}

melody = { 
    \melodyPartOne
    <<
        \melodyPartTwo \\
        \harmonyPartTwo
    >>
    \melodyPartThree
}
melodyForFlats = { 
    \melodyPartOne
    <<
        \melodyPartTwoForFlats \\
        \harmonyPartTwoForFlats
    >>
    \melodyPartThree
}

\book {
  \bookOutputSuffix "for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Lead Sheet"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsFormArr
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structure
                    \rehearsalMarkTweaksForC
                    \melody
                    \noPageBreak
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }
}

\book {
  \bookOutputSuffix "for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Lead Sheet"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsFormArr
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structure
                    \rehearsalMarkTweaksForC
                    \melody
                    \noPageBreak
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }
}

\book {
  \bookOutputSuffix "for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Lead Sheet"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsFormArrForFlats
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structure
                    \rehearsalMarkTweaksForC
                    \melodyForFlats
                    \noPageBreak
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }
}



