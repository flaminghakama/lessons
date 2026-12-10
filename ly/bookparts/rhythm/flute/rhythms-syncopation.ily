\version "2.18.0"

    \bookpart {
        \header {
            title = ""
            subtitle = "Eighth Note Syncopations"
            composer = ""
        }
        \score {
            << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \aMinorRhythmsSyncopation
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "1. A Minor"  " " }
            }
        }
        \score {
            << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \fMajorRhythmsSyncopation
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "2. F Major"  " " }
            }
        }
        \score {
            \transpose c e << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \cMinorRhythmsSyncopation
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "3. E Minor"  " " }
            }
        }
        \score {
            \transpose d g << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \dMinorRhythmsSyncopation
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "4. G Minor"  " " }
            }
        }
        \score {
            \transpose b, d << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \bMinorRhythmsSyncopation
                    \pageBreak
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "5. D Minor"  " " }
            }
        }
        \score {
            << 
                \new Staff { 
                    \include "ly/ily/staff-properties.ily"
                    \dMajorRhythmsSyncopation
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "6. D Major"  " " }
            }
        }
        \score {
            << 
                \new Staff \transpose c g { 
                    \include "ly/ily/staff-properties.ily"
                    \rhythmsEighthsExerciseEightMajor 
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "7. Progressive Review"  " " }
            }
        }

        \score {
            << 
                \new Staff \transpose c cs { 
                    \include "ly/ily/staff-properties.ily"
                    \rhythmsEighthsExerciseNineMajor 
                }
            >>
            \header {
                title = ""
                subtitle = ""
                composer = ""
                piece = \markup \center-column { "8. Progressive Look Ahead to Sixteenths"  " " }
            }
        }
    }
