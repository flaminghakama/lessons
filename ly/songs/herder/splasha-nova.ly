\version "2.24.0"

titleLeft = "Splasha"
titleRight = "Nova"
titleFull = "Splasha Nova"
composerName = "C. Herder"
arranger = ""
copyright = ""

%{

killPreview ; rm splasha-nova*pdf ;  lilypond ly/songs/herder/splasha-nova.ly  ; for file in splasha-nova*.pdf ; do op $file ; done  

killPreview
rm splasha-nova*pdf
lilypond ly/songs/herder/splasha-nova.ly
mv splasha-nova*.pdf pdf/songs/paul
for file in pdf/songs/herder/splasha-nova*.pdf ; do op $file ; done  

git add . ; git commit -m"single and double page versions" ; git push 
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
  top-system-spacing.minimum-distance = #19

  % Spacing in between systems
  system-system-spacing.basic-distance = #0
  system-system-spacing.padding = #3.4

  % Space after score, before the next score
  score-system-spacing.minimum-distance = #13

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

    \key c \major
    \tempo "open, light latin" 8=88
    \time 2/4

    s2*4 \break

    \startSection ""
    \repeat volta 2 { 
        \startRepeat
        s2*4
        s2*4 \break 
        s2*4 
        s2*4 \break
        s2*4 
    }
    \alternative {
        { 
            s2*4 
            \endRepeat
        }
        { 
            s2*4 
            \endRepeat
        }
    }
}

rehearsalMarkTweaksForC = \relative c' { 

    % \once \override Score.MetronomeMark.extra-offset = #'( -3 . 2 )
    % \override Score.RehearsalMark.self-alignment-X = #LEFT

    % \override Score.RehearsalMark.extra-offset = #'( -3 . -3 )
}

rehearsalMarkTweaksForBb = \relative c' { 
    % \once \override Score.MetronomeMark.extra-offset = #'( -3 . 2 )
    % \override Score.RehearsalMark.self-alignment-X = #LEFT

    % \override Score.RehearsalMark.extra-offset = #'( -3 . -3 )
}

rehearsalMarkTweaksForEb = \relative c' { 
    % \once \override Score.MetronomeMark.extra-offset = #'( -3 . 2 )
    % \override Score.RehearsalMark.self-alignment-X = #LEFT

    % \override Score.RehearsalMark.extra-offset = #'( -3 . -3 )
}


chordsForm = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    d2:1.4.5 | s2*3 ||

    g2:1.4.5 | s | c/g | s | 
    fs2:1.4.5 | s | b/fs | s | 
    f2:1.4.5 | s | bf/f | s | 
    e2:1.4.5 | s | a/e | s | 
    ef2:1.4.5 | s | af/ef | s | 

    d2:1.4.5 | s2 | d2:1.4.5 | s2||
    d2:1.4.5 | s2*3 ||

}
chordsFormForFlats = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    d2:1.4.5 | s2*3 ||

    g2:1.4.5 | s | c/g | s | 
    gf2:1.4.5 | s | cf/gf | s | 
    f2:1.4.5 | s | bf/f | s | 
    e2:1.4.5 | s | a/e | s | 
    ef2:1.4.5 | s | af/ef | s | 

    d2:1.4.5 | s2 | d2:1.4.5 | s2||
    d2:1.4.5 | s2*3 ||
}

introLick = \relative c {
    r16 g d' g  fs e cs a 
}

melodyIntro = \relative c'' {
    \temporary \override NoteHead.style = #'slash
    \temporary \override NoteHead.font-size = #-1
    c2 ~ | 2 | c16-. [ r8  c16 ~ ] 4 ~ | 2 ||
    \revert NoteHead.style 
    \revert NoteHead.font-size
}

melody = \relative c' {
    \customScripts #flaming-articulations
    \accidentalStyle modern-cautionary

    \melodyIntro

    r8. a'16  a f f a | a4  r16 f a f | r8. g16  g e e g | 4 r | 
    r8. b16  b gs gs b | b8. 16  \tuplet 3/2 { b8 gs b } | as2 | R2 | 
    r8. bf16  bf g g bf | bf8. g16  bf8 g | r4 a16 g f g | a4 r | 
    r4 \tuplet 3/2 { a8 fs a } | b4  r16 a gs fs | e2 | R2 | 
    r4 \tuplet 3/2 { af8 f af } | bf4  r16 af g f | r8. g16  \tuplet 3/2 { g8 ef g } | g4 r | 

    \melodyIntro
    \melodyIntro
}

melodyForFlats = \relative c' {
    \customScripts #flaming-articulations
    \accidentalStyle modern-cautionary
    \melodyIntro

    r8. a'16  a f f a | a4  r16 f a f | r8. g16  g e e g | 4 r | 
    r8. cf16  cf af af cf | cf8. 16  \tuplet 3/2 { cf8 af cf } | bf2 | R2 | 
    r8. bf16  bf g g bf | bf8. g16  bf8 g | r4 a16 g f g | a4 r | 
    r4 \tuplet 3/2 { a8 fs a } | b4  r16 a gs fs | e2 | R2 | 
    r4 \tuplet 3/2 { af8 f af } | bf4  r16 af g f | r8. g16  \tuplet 3/2 { g8 ef g } | g4 r | 

    \melodyIntro
    \melodyIntro
}

bassline = \relative c' { 
    s2*3 | \introLick

    <>^"start 2nd X"
    g16 g g r  r g g g | r4  r16 g g g | r8. g16  g g r8 | r16 g g g  r4 | 
    fs16 fs fs r  r fs fs fs | r4  r16 fs fs fs | r8. fs16  fs fs r8 | r16 fs fs fs  r4 | 
    f16 f f r  r f f f | r4  r16 f f f | r8. f16  f f r8 | r16 f f f  r4 | 
    e16 e e r  r e e e | r4  r16 e e e | r8. e16  e e r8 | r16 e e e  r4 | 
    ef16 ef ef r  r ef ef ef | r4  r16 ef ef ef | r8. ef16  ef ef r8 | r16 ef ef ef  r4 | 

    <>^"start 1st X"
    d16 d d r  r d d d | r8 d16 d  d [ r8 d16 ] | d d r8  d16 d d r | \introLick
    r8. d16  d d r8 | r16 d d d  r4 | d16 [ r8 d16 ~ ] 4 | \introLick

}
basslineForFlats = \relative c' { 
    s2*3 | \introLick

    <>^"start 2nd X"
    g16 g g r  r g g g | r4  r16 g g g | r8. g16  g g r8 | r16 g g g  r4 | 
    gf16 gf gf r  r gf gf gf | r4  r16 gf gf gf | r8. gf16  gf gf r8 | r16 gf gf gf  r4 | 
    f16 f f r  r f f f | r4  r16 f f f | r8. f16  f f r8 | r16 f f f  r4 | 
    e16 e e r  r e e e | r4  r16 e e e | r8. e16  e e r8 | r16 e e e  r4 | 
    ef16 ef ef r  r ef ef ef | r4  r16 ef ef ef | r8. ef16  ef ef r8 | r16 ef ef ef  r4 | 

    <>^"start 1st X"
    d16 d d r  r d d d | r8 d16 d  d [ r8 d16 ] | d d r8  d16 d d r | \introLick
    r8. d16  d d r8 | r16 d d d  r4 | d16 [ r8 d16 ~ ] 4 | \introLick
}

\book {
  \bookOutputSuffix "for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Lead Sheet"
        instrumentName = \poet
    }
    \score {
        \transpose c c <<
            \new StaffGroup <<
                \new Staff = "lead" \with {
                    % \consists Merge_rests_engraver
                } \transpose c c {
                    \include "ly/ily/staff-properties.ily"
                    \autoPageBreaksOff
                    <<
                        \structure
                        \rehearsalMarkTweaksForC
                        \melody
                    >>
                }

                \new ChordNames { 
                    \include "ly/ily/chord-names-properties.ily"
                    \chordsForm
                }

                \new Staff = "bass" \with {
                    % \consists Merge_rests_engraver
                } \transpose c c {
                    \include "ly/ily/staff-properties.ily"
                    \autoPageBreaksOff
                    \clef bass
                    <<
                        \structure
                        \rehearsalMarkTweaksForC
                        \bassline
                    >>
                }
            >>
        >>
        \layout {
            indent = 4\cm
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
    }
    \score {
        \transpose bf, c <<
            \new StaffGroup <<
                \new Staff = "lead" \with {
                    % \consists Merge_rests_engraver
                } \transpose c c {
                    \include "ly/ily/staff-properties.ily"
                    \autoPageBreaksOff
                    <<
                        \structure
                        \rehearsalMarkTweaksForC
                        \melodyForFlats
                    >>
                }

                \new ChordNames { 
                    \include "ly/ily/chord-names-properties.ily"
                    \chordsFormForFlats
                }

                \new Staff = "bass" \with {
                    % \consists Merge_rests_engraver
                } \transpose c c {
                    \include "ly/ily/staff-properties.ily"
                    \autoPageBreaksOff
                    <<
                        \structure
                        \rehearsalMarkTweaksForC
                        \transpose c, c \basslineForFlats
                    >>
                }
            >>
        >>
        \layout {
            indent = 4\cm
        }
    }
}

