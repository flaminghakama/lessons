\version "2.24.3"
\include "english.ly"

titleLeft = "Rhythmic Exercises"
titleRight = "for Saxophone"
titleFull = "Rhythmic Exercises for Saxophone"
composerName = "Elaine Alt"
arranger = ""
copyright = \markup \center-column { " "  \tiny "copyright © 2019-2026 Elaine Paul" } 

\include "../../../../engraving/flaming-libs/flaming-standard.ily"
\include "../../../../engraving/flaming-libs/flaming-chords.ily"
\include "../../../../engraving/flaming-libs/flaming-fonts.ily"

%{
killPreview ; rm rhythmic-exercises-for-saxophone*.pdf ; lilypond ly/exercises/saxophone/rhythmic-exercises-for-saxophone.ly ; op rhythmic-exercises-for-saxophone.pdf 

rm rhythmic-exercises-for-saxophone*.pdf
lilypond ly/exercises/saxophone/rhythmic-exercises-for-saxophone.ly
mv rhythmic-exercises-for-saxophone.pdf pdf/exercises/saxophone
op pdf/exercises/saxophone/rhythmic-exercises-for-saxophone.pdf

./bin/createIndexes.sh
git add . ; git commit -m"refactoring" ; git push 
lynx http://altjazz.org/cgi-bin/pullLessons.pl

%}


\header {
    source = ""
    style = ""
    lastupdated = ""
    title = \markup { \italic \fontsize #4 \bold { \titleFull }  }
    poet = ""
    composer = \markup \italic \composerName
    tagline = ""
    instrumentName = ""
}

\paper {

    top-margin = #4
    right-margin = #14

    % First page spacing after header
    markup-system-spacing.padding = #2

    % Subsequent page spacing after header
    top-system-spacing.minimum-distance = #14

    % Spacing in between systems
    %system-system-spacing.basic-distance = #18
    %system-system-spacing.minimum-distance = #15

    score-system-spacing.basic-distance = #20    

    page-breaking = #ly:minimal-breaking

    #(define fonts
        (make-pango-font-tree 
            "Hardwood" 
            "Highlander ITC TT" 
            "Papyrus"
            (/ myStaffSize 20)
        )
    )
}

%BodoniClassicChancery" 
\include "ly/ily/layout.ily"


\layout { 
    \context {
        \Score {
            \override StaffGrouper.staff-staff-spacing =
                #'((minimum-distance . 10))
        }
    }
}

\include "ly/notes/rhythms/rhythms-eighths.ily"
\include "ly/notes/rhythms/rhythms-syncopated-straight.ily"
\include "ly/notes/rhythms/rhythms-careless-whisper.ily"
\include "ly/notes/rhythms/rhythms-syncopation.ily"
\include "ly/notes/rhythms/rhythms-sixteenths.ily"


% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


\book { 
    \paper {
        print-all-headers = ##t
    }
    \header {
        title = \title
    }

    % \bookpart { 
    %     \include "../scores/flaming-libs/flaming-title-page.ily"
    %     \markup \title-page-markup "Saxophone" \composerName \title
    % }

   \include "ly/bookparts/rhythm/saxophone/rhythms-eighths-introduction.ily"
   \include "ly/bookparts/rhythm/saxophone/rhythms-eighths.ily"
   \include "ly/bookparts/rhythm/saxophone/rhythms-syncopated-straight.ily"
   \include "ly/bookparts/rhythm/saxophone/rhythms-careless-whisper.ily"
   \include "ly/bookparts/rhythm/saxophone/rhythms-syncopation.ily"
   \include "ly/bookparts/rhythm/saxophone/rhythms-sixteenths.ily"
}