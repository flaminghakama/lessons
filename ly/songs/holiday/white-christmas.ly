\version "2.24.0"

titleLeft = "White "
titleRight = "Christmas"
titleFull = "White Christmas"
composerName = "I. Berlin"
arranger = "arr. Elaine Paul"
copyright = ""

%{

killPreview ; rm white-christmas*pdf ;  lilypond ly/songs/holiday/white-christmas.ly  ; for file in white-christmas*.pdf ; do op $file ; done  

killPreview
rm white-christmas*pdf
lilypond ly/songs/holiday/white-christmas.ly
mv white-christmas*.pdf pdf/songs/holiday
for file in pdf/songs/holiday/white-christmas*.pdf ; do op $file ; done  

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
  markup-system-spacing.padding = #0

  % Subsequent page spacing after header
  top-system-spacing.minimum-distance = #24

  % Spacing in between systems
  system-system-spacing.padding = #3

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

atCoda = <>^\markup { \translate #'( 1.5 . 1.75) \huge \bold \musicglyph #"scripts.coda" }

structure = \relative c' { 
 
    \key c \major
    \tempo 4=168
    \time 4/4
    

    \startSection "A"
    \startRepeat
    s1*8

    \startSection ""
    s1*8

    \startSection "B"
    s1*8

    \startSection ""
    s1*3 s2... \atCoda s16 
    s1*4
    \endRepeat
}

structureCoda = \relative c' { 
    \noPageBreak
    \time 4/4
    \override Score.RehearsalMark.self-alignment-X = #LEFT 
    \key c \major 
    \once \override Score.RehearsalMark.extra-offset = #'( -12 . -2 ) 
    \once \override Score.RehearsalMark.font-size = #8 
    \mark \markup { \musicglyph #"scripts.coda" }
    s1*5
    \bar "|."
}

rehearsalMarkTweaksForC = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( -5 . -2 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \once \override Score.RehearsalMark.extra-offset = #'( 1 . -2 )
    % "A"
    s1*4 \break
    s1*4 \break
    s1*4 \break
    s1*4 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "B"
    s1*4 \break
    s1*4 \break
    s1*4 \break
}

rehearsalMarkTweaksForHorns = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( -5 . -2 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \once \override Score.RehearsalMark.extra-offset = #'( 1 . -2 )
    % "A"
    s1*4 \break
    s1*4 \break
    s1*4 \break
    s1*4 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "B"
    s1*4 \break
    s1*4 \break
    s1*4 \break
}

rehearsalMarkTweaksForEb = \relative c' { 
    \rehearsalMarkTweaksForC
}

chordsForm = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    c1:6 | d4:m7.5- c:maj7 b:7 c:maj7 | d1:m7 | fs4:6 g2.:7 | 
    f1:maj7 | d2:m7 g:7 | c1:6 | d2:m7 g:7 || 

    c1:maj7 | g2:m6 c:7 | f1:m7 | f:m6 | 
    e1:m7 | a:m7 | d:m7 | df:7 || 

    c1:6 | d4:m7.5- c:maj7 b:7 c:maj7 | d1:m7 | fs4:6 g2.:7 | 
    f1:maj7 | d2:m7 g:7 | c1:6 | d2:m7 g:7 || 

    c1:maj7 | g2:m6 c:7 | f1:m7 | f:m6 | 
    d1:m7 | g:7 | c2 ef:7 | af:7 df:7 || 

}

chordsCoda = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    % \set noChordSymbol = ##t
    d1:m7 | g:7 | c2:maj9 ef:maj9 | af:maj9 df:maj7.11+ | c1:maj9 ||
}

melodyA = \relative c' { 
    e4 r r r8 g | r e4. ds4 e | f r r r8 fs | r g4. ~ 4 r | 
    r8 a4. b4 c | d8 c r b r a r g ~ | 1 | r4 r8 c, ~ 4 d | 

    e2 4. 8 | r4 a2 g4 | c,2 4. 8 | r4 g'2 f4 | 
    e2 4. f8 | r e r d ~ 4 \turn c4 | d1 | R1 ||
}
melodyB = \relative c' { 
    e4 r8 a, d g gf f | r e4. ds4 e | f8 e f f ~ 4 fs8 f | fs g r g ~ 2 | 
    r4 r8 a b c r d | r c r d, b'8 bf a g ~ | 4 r r \tuplet 3/2 { a8 e' cs } | d4 af8 g ~ 4 f8 e ~ | 

    e2. \tuplet 3/2 { f8 g gs } | a8 g r f r e r c' ~ | 1 | \tuplet 3/2 { bf8 d, f } g8 af ~ 8 c, d e ~ | 
    e4 4 8 af, \tuplet 3/2 { a8 c d } | a'8 f fs g ~ 8 d b c ~ | 4 r r2 | R1 || 
}
melodyCoda = \relative c' { 
    e4\repeatTie e4 8 af, \tuplet 3/2 { a8 c d } | a'8 f fs g ~ 8 bf b c ~ | 
    c1 ~ | 1 | b1 || 
}


harmonyMiddleA = \relative c' { 
    c4 r r r8 d | r c4. a4 b | c r r r8 bf | r b4. ~ 4 r | 
    e4 4 2 | 4 4 2 | e4 g c,4. d8 | e2 r | 

    c2 b4. bf8 | r4 d2 e4 | a,2 4. af8 | r4 c2 d4 | 
    b2 4. c8 | r c r a ~ 4 \turn g4 | a1 | R1 ||
}
harmonyMiddleB = \relative c' { 
    c4 r8 e, a c ef d | r c4. a4 b | c4 a8 c ~ 4 cs | cs8 b r b ~ 2 | 
    r2 g'8 a r f | r d r a' f4 f8 e ~ | 4 r r \tuplet 3/2 { e8 gf e } | f4 gf8 f ~ 4 b,8 c ~ | 

    c2 b | bf8 f' r c r bf r a' ~ | 1 | af4 ef8 d ~ 4 r8 c ~ | 
    c4 d e8 af, \tuplet 3/2 { a8 c d } | a'8 f d b ~ 8 f fs g ~ | 4 r r2 | R1 || 
}
harmonyMiddleCoda = \relative c' { 
    c4\repeatTie d e8 af, \tuplet 3/2 { a8 c d } | a'8 f d b ~ 8 d ef e ~ | 
    e2 d | ef f | e1 ||
}


harmonyBottomA = \relative c' { 
    a4 r r r8 af | r g4. fs4 g | d r r r8 cs | r d4. ~ 4 r | 
    c'4 4 2 | 4 4 2 | c4 e a,4. b8 | c2 r | 

    g2 4. 8 | r4 bf2 4 | f2 e4. d8 | r4 af'2 4 | 
    g2 4. a8 | r g r f ~ 4 \turn e4 | f1 | R1 ||
}
harmonyBottomB = \relative c' { 
    a4 r8 c, e a bf a | r g4. fs4 g | a4 f8 d ~ 4 ef8 a | bf8 g r f ~ 2 | 
    r2 f'8 e r a, | r f r f' g,8 a b c ~ | 4 r r \tuplet 3/2 { c8 df b } | c4 8 b ~ 4 d8 g, ~ | 

    g1 | f8 d r g r c r f ~ | 2 e | d4 af8 c ~ 4 r8 a ~ | 
    a4 f e8 af, \tuplet 3/2 { a8 c d } | a'8 e fs f ~ 8 g ds e ~ | 4 r r2 | R1 || 
}
harmonyBottomCoda = \relative c' { 
    a4 f e8 af, \tuplet 3/2 { a8 c d } | a'8 e fs f ~ 8 ef af g ~ |  
    g1 ~ | 1 | g1 ||
}

\book {
  \bookOutputSuffix "melody-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Melody"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \melodyA
                        \melodyB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \melodyCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "melody-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Melody"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \melodyA
                        \melodyB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \melodyCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "melody-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Melody"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \melodyA
                        \melodyB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \melodyCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-middle-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Middle Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyMiddleA
                        \harmonyMiddleB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyMiddleCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-middle-for-C-bass"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Middle Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                \clef bass
                <<
                    \structure
                    \rehearsalMarkTweaksForC
                    {
                        \harmonyMiddleA
                        \harmonyMiddleB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \clef bass
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyMiddleCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-middle-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Middle Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose bf,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyMiddleA
                        \harmonyMiddleB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose bf,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyMiddleCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-middle-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Middle Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyMiddleA
                        \harmonyMiddleB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyMiddleCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}


\book {
  \bookOutputSuffix "harmony-bottom-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Bottom Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyBottomA
                        \harmonyBottomB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose c, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyBottomCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-bottom-for-C-bass"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Bottom Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                \clef bass
                <<
                    \structure
                    \rehearsalMarkTweaksForC
                    {
                        \harmonyBottomA
                        \harmonyBottomB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \clef bass
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyBottomCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-bottom-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Bottom Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose bf,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyBottomA
                        \harmonyBottomB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose bf,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyBottomCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}

\book {
  \bookOutputSuffix "harmony-bottom-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Bottom Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose ef,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsForm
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
                    {
                        \harmonyBottomA
                        \harmonyBottomB    
                    }
                >>
            }
        >>
        \layout { 
            short-indent = 0.25\cm
            indent = 0.25\cm
        }
    }

    \noPageBreak

    \score {
        \transpose ef,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsCoda
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                <<
                    \accidentalStyle modern-cautionary
                    \structureCoda
                    \harmonyBottomCoda
                >>
            }
        >>
        \layout { 
            short-indent = .25\cm
            indent = 1.25\cm
            ragged-right = ##f
        }
    }
}


