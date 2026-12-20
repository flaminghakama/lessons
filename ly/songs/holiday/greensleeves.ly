\version "2.24.0"

titleLeft = "Green "
titleRight = "sleeves"
titleFull = "Greensleeves"
composerName = "Trad."
arranger = ""
copyright = ""

%{

killPreview ; rm greensleeves*pdf ;  lilypond ly/songs/holiday/greensleeves.ly  ; for file in greensleeves*.pdf ; do op $file ; done  

killPreview
rm greensleeves*pdf
lilypond ly/songs/holiday/greensleeves.ly
mv greensleeves*.pdf pdf/songs/holiday
for file in pdf/songs/holiday/greensleeves*.pdf ; do op $file ; done  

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
  markup-system-spacing.padding = #2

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


structure = \relative c' { 


    \key e \minor
    \tempo 4=128
    \time 3/4
    \set Timing.beamExceptions = #'()
    \set Timing.beatStructure = 1,1,1


    \startSection "Intro"
    s2.*8

    \startSection "Interlude"
    \startRepeat
    s2.*8

    \startSection "A"
    s2.*8

    \startSection "A"
    s2.*8

    \startSection "B"
    s2.*8

    \startSection "B"
    s2.*8
    \endRepeat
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
    \once \override Score.MetronomeMark.extra-offset = #'( 0 . 0 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \once \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "Intro"
    s2.*8 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "Interlude"
    s2.*8 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -2 )
    % "A"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -2 )
    % "A"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -2 )
    % "B"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -2 )
    % "B"
    s2.*8 \break

}

rehearsalMarkTweaksForHorns = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( 0 . 0 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \once \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "Intro"
    s2.*8 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "Interlude"
    s2.*8 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "A"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "A"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "B"
    s2.*8 \break

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -3 )
    % "B"
    s2.*8 \break

}

rehearsalMarkTweaksForEb = \relative c' { 
    \rehearsalMarkTweaksForC
}

chordsIntro = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t
    e2.:m | s | s | s | s| s | s | s |   
}
chordsInterlude = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t
    e2.:m | s | s | s | 
    e2.:m9 | b:7 | b:7 | s ||
}
chordsInterludeHorns = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t
    s2.*6 | b2.:7 | s2. ||
}

chordsForm = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    e2.:m9 | g:maj7 | d:1.3.5.6.9 | b:m9 | 
    e2.:m6.9 | c:6 | b:7 | b:aug7.9- ||

    e2.:m9 | g:maj7 | d:1.3.5.6.9 | b:m9 | 
    e2.:m6 | b:7 | e:m9 | s2. || 

    g2.:maj7 | cs:m7.5-/g | d:6.9 | b:m9 | 
    e2.:m6.9 | c:6 | b:7 | b:aug7.9- ||

    g2.:maj7 | cs:m7.5-/g | d:6.9 | b:m9 | 
    e2.:m6.9 | b:7 | e:m6 | e:m7 ||

}

chordsCoda = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    % \set noChordSymbol = ##t
}

bassIntroLickOne = \relative c, { 
    e8 b' e g4 8 ~ | 8 4 b,8 g4 |       
}
bassIntroLickTwo = \relative c, { 
    e8 b' e g4 8 ~ | 8 4 b,8 fs4 |       
}
bassIntro = \relative c { 
    \repeat percent 4 {
        \bassIntroLickOne
    }

    % \repeat percent 3 {
    %     \bassIntroLickTwo
    % }
    % r8 b4. ~ 4 ~ | 2. ||     
}
bassACommon = \relative c, { 
    e8 b' e g4 8 ~ | 8 4 fs8 d4 | fs,8 a d fs4 8 ~ | 8 4 d8 b4 | 
}

bassBCommon = \relative c { 
    g8 d' fs g4 8 ~ | 8 4 e8 cs4 | fs,8 a d fs4 8 ~ | 8 4 d8 b4 | 
}

bassInterludeLick = \relative c, { 
    e8 b' e g4 8 ~ | 8 4 b,8 g4 |
}
bassInterlude = \relative c { 
    \bassInterludeLick
    \bassInterludeLick
    \bassIntroLickTwo
    r8 b4. ~ 4 ~ | 2. ||
}

bassLine = \relative c, { 

    \bassIntro

    \bassInterlude

    \bassACommon
    e8 b' e g4 8 ~ | 8 4 e8 c4 |  fs,8 b ds fs4 8 | ds4 b fss ||

    \bassACommon
    e8 b' e g4 8 ~ | 8 4 b,8 fs4 |  e4 fs g | b a af ||

    \bassBCommon 
    e8 b' e g4 8 ~ | 8 4 e8 c4 | fs,8 b ds fs4 8 | ds4 fss, b | 

    \bassBCommon
    e,8 b' e g4 8 ~ | 8 4 b,8 fs4 | e4 g b | e, fs g ||
}


melodyIntroTop = \relative c'' { 
    <>\xp R2.*8 
    
    % r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | 
    % r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 ~ | 4. r ||
}

melodyInterlude = \relative c' { 
    <>\xp R2.*4 | 
    r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 ~ | 2 r8 
}

harmonyATop = \relative c'' { 
    r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | 
    r8 fs4. ~ 4 | r8 e4. ~ 4 | r8 ds4. ~ 4 | css4 ds fss ||

    r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | r8 fs4. ~ 4 | 
    r8 fs4. ~ 4 | r8 fs4. ~ 4 | fs2. | 2. ||
}

melodyA = \relative c' { 
    e8 ||
    g2 a4 | b8 d cs4 b | a4. fs4 r8 | d2 \tuplet 3/2 { b8 e fs } |
    g4. e4 r8 | e8 ds4 e8 ~ 4 | fs2 ds8 fs16 ds | b2 r8 e8 ||

    g8 4. a8 b ~ | 4. cs8 b a ~ | 4 fs a8 d, ~ | 4. e8 fs g | 
    r8 fs4. e4 | ds cs ds | e2. | 2. || 
}

melodyBridge = \relative c'' { 
    d2. | 4. cs8 b4 | a2 fs4 | d4. e8 fs4 | 
    g2 e4 | 4. ds8 e4 | fs2 ds4 | b2. ||

    d'2. | 4. cs8 b4 | a2 fs4 | d4. e8 fs4 | 
    g4 fs e | ds cs ds | e2. | 2. || 
}



melodyIntroMiddle = \relative c'' { 
    <>\xp R2.*8 
    
    % r8 d4. ~ 4 | r8 ds4. ~ 4 | r8 d4. ~ 4 | r8 ds4. ~ 4 | 
    % r8 d4. ~ 4 | r8 ds4. ~ 4 | r8 ds4. ~ 4 ~ | 4. r ||
}

melodyMiddleInterlude = \relative c' { 
    <>\xp R2.*4 | 
    r8 d4. ~ 4 | r8 ds4. ~ 4 | r8 ds4. ~ 4 ~ | 2 r8    
}

melodyMiddle = \relative c' { 
    e8 ||
    e2 fs4 | g8 b a4 g | fs4. d4 r8 | cs2 \tuplet 3/2 { b8 cs d } |
    e4. cs4 r8 | c8 cs4 c8 ~ 4 | ds2. | c2 r8 e8 ||

    fs8 e4. cs8 d ~ | 4. a'8 g fs ~ | 4 d b8 cs ~ | 4. cs8 d e | 
    r8 d4. cs4 | b a cs | d2. | 2. || 
}

melodyBrigeMiddle = \relative c' { 
    fs2. | e4. d8 g4 | fs2 b,4 | cs2. | 
    cs2 4 | c2 4 | ds2 fs4 | fss2. | 

    fs2. | e4. d8 g4 | fs2 b,4 | a4. b8 cs4 | 
    b4 d cs | b a b | cs2. | b || 
}

harmonyMiddle = \relative c'' { 
    r8 d4. ~ 4 | r8 d4. ~ 4 | r8 d4. ~ 4 | r8 cs4. ~ 4 | 
    r8 cs4. ~ 4 | r8 c4. ~ 4 | r8 b4. a | b4 c css ||

    r8 d4. ~ 4 | r8 d4. ~ 4 | r8 d4. ~ 4 | r8 cs4. ~ 4 | 
    r8 cs4. ~ 4 | r8 ds4. ~ 4 | d2. | 2. ||
}


melodyIntroBottom = \relative c'' { 
    <>\xp R2.*8 
    
    % r8 g4. ~ 4 | r8 a4. ~ 4 | r8 g4. ~ 4 | r8 a4. ~ 4 | 
    % r8 g4. ~ 4 | r8 a4. ~ 4 | r8 a4. ~ 4 ~ | 4. r ||
}

melodyBottomInterlude = \relative c' { 
    <>\xp R2.*4 | 
    r8 g4. ~ 4 | r8 a4. ~ 4 | r8 a4. ~ 4 ~ | 2 r8 
}

melodyBottom = \relative c' { 
    e8 ||
    cs2 d4 | fs8 g fs4 d | e4. b4 r8 | a2 \tuplet 3/2 { b8 cs b } |
    cs4. b4 r8 | a8 b4 g8 ~ 4 | a2. | fss2 r8 e'8 ||

    b8 cs4. fs8 8 ~ | 4. 8 d e ~ | 4 b g8 a ~ | 4. 8 b cs | 
    r8 g4. fs4 | b cs a | g2. | 2. || 
}

harmonyBridgeBottom = \relative c' { 
    b2. | cs4. fs8 e4 | cs2 d4 | a4. gs8 a4 | 
    b2 g4 | 2 a4 | a2 b4 | css2. | 

    b2. | cs4. fs8 e4 | cs2 d4 | cs4. fs,8 d4 | 
    cs4 e g | a g fs | g2. | 2. || 
}

harmonyBottom = \relative c' { 
    r8 g4. ~ 4 | r8 b4. ~ 4 | r8 b4. ~ 4 | r8 a4. ~ 4 | 
    r8 g4. ~ 4 | r8 a4. ~ 4 | r8 fs4. ~ 4 | fss4 a fs ||

    r8 g4. ~ 4 | r8 b4. ~ 4 | r8 b4. ~ 4 | r8 a4. ~ 4 | 
    r8 g4. ~ 4 | r8 a4. ~ 4 | g2. | 2. ||
}



\book {
  \bookOutputSuffix "bass"
    \header {
        title = \title
        composer = \composerName
        poet = "Bass"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsIntro
                \chordsInterlude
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
                    \bassLine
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroTop
                        \melodyInterlude
                        \melodyA
                        \melodyBridge
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroTop
                        \melodyInterlude
                        \melodyA
                        \melodyBridge
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroTop
                        \melodyInterlude
                        \melodyA
                        \melodyBridge
                    }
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
  \bookOutputSuffix "harmony-middle-for-C-bass"
    \header {
        title = \title
        composer = \composerName
        poet = "Middle Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroMiddle
                        \melodyMiddleInterlude
                        \melodyMiddle
                        \melodyBrigeMiddle
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroMiddle
                        \melodyMiddleInterlude
                        \melodyMiddle
                        \melodyBrigeMiddle
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroMiddle
                        \melodyMiddleInterlude
                        \melodyMiddle
                        \melodyBrigeMiddle
                    }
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
  \bookOutputSuffix "harmony-bottom-for-C-bass"
    \header {
        title = \title
        composer = \composerName
        poet = "Bottom Harmony"
        instrumentName = \poet
        subtitle = ""
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroBottom
                        \melodyBottomInterlude
                        \melodyBottom
                        \harmonyBridgeBottom
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroBottom
                        \melodyBottomInterlude
                        \melodyBottom
                        \harmonyBridgeBottom
                    }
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
                s2.*8
                \chordsInterludeHorns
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
                    \rehearsalMarkTweaksForHorns
                    {
                        \melodyIntroBottom
                        \melodyBottomInterlude
                        \melodyBottom
                        \harmonyBridgeBottom
                    }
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
