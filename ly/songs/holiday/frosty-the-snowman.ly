\version "2.24.0"

titleLeft = "Frosty The "
titleRight = "Snowman"
titleFull = "Frosty The Snowman"
composerName = "W. 'J'. Rollins & S. Nelson"
arranger = "arr. Elaine Paul"
copyright = ""

%{

killPreview ; rm frosty-the-snowman*pdf ;  lilypond ly/songs/holiday/frosty-the-snowman.ly  ; for file in frosty-the-snowman*.pdf ; do op $file ; done  

killPreview
rm frosty-the-snowman*pdf
lilypond ly/songs/holiday/frosty-the-snowman.ly
mv frosty-the-snowman*.pdf pdf/songs/holiday
for file in pdf/songs/holiday/frosty-the-snowman*.pdf ; do op $file ; done  

git add . ; git commit -m"holiday" ; git push 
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
  top-system-spacing.minimum-distance = #16

  % Spacing in between systems
  system-system-spacing.padding = #4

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

\layout { 
    \context {
        \Staff
            printPartCombineTexts = ##f
    }
}

structure = \relative c' { 
 
    \key c \major
    \tempo 4=168
    \time 4/4

    s1*6
    
    \startSection "A"
    \repeat volta 2 { 
    \bar "SS[|:"
        s1*5
    }
    \alternative { 
        { s1*3 \endRepeat }
        { s1 }
    }
    s1*2

    \startSection "B"
    s1*8

    \startSection "A"
    s1*8

    \startSection "Interlude"
    \bar "S-double"
    s1*6 s2... \atCoda s16 
    s1


    \startSection "Solos w/ BG"
    \startRepeat
    s1*8

    \startSection "A"
    s1*8

    \startSection "B"
    s1*8

    \startSection "A"
    s1*7 s2 <>_"D.S. for new soloist" s2 


    \startSection "Soli"
    \endRepeat
    s1*8

    \startSection "A"
    s1*8

    \startSection "B"
    s1*8

    \startSection "A"
    s1*7 s2_"D.S.S. al Coda w/ repeats" s2 
    \bar "||"
}

structureLead = \relative c' { 
 
    \key c \major
    \tempo 4=168
    \time 4/4
    
    \startSection "A"
    \repeat volta 2 { 
    \startRepeat
        s1*5
    }
    \alternative { 
        { s1*3 \endRepeat }
        { s1 }
    }
    s1*2

    \startSection "B"
    s1*8

    \startSection "A"
    s1*8

    \startSection "Interlude"
    s1*8
    \bar "||"
}


structureCoda = \relative c' { 
    \noPageBreak
    \time 4/4
    \override Score.RehearsalMark.self-alignment-X = #LEFT 
    \key c \major 
    \once \override Score.RehearsalMark.extra-offset = #'( -12 . -2 ) 
    \once \override Score.RehearsalMark.font-size = #8 
    \mark \markup { \musicglyph #"scripts.coda" }
    s1
    \bar "|."
}

rehearsalMarkTweaksForLead = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( -4 . -1 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \override Score.RehearsalMark.extra-offset = #'( 1 . -2 )
    % "A"
    s1*4 \break 
    s1*4 \break 
    s1*3 \break 


    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -2 )
    % "B"
    s1*4 \break 
    s1*4 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -1 )
    % "A"
    s1*4 \break 
    s1*4 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -5 . 1 )
    % "Interlude"
    s1*4 

}
rehearsalMarkTweaksForC = \relative c' { 
    \once \override Score.MetronomeMark.extra-offset = #'( 0 . 2 )
    \override Score.RehearsalMark.self-alignment-X = #LEFT

    \once \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "Intro"
    s1*6 \break
    
    \override Score.RehearsalMark.extra-offset = #'( 0 . 0 )
    % "A"
    s1*5 \break 
    s1*3
    s1*2 \break 
    s1

    \once \override Score.RehearsalMark.extra-offset = #'( -3 . -3 )
    % "B"
    s1*4 \break 
    s1*4 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -4 . -1 )
    % "A"
    s1*4 \break 
    s1*4 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -7 . 0 )
    % "Interlude"
    s1*4 

    \pageBreak 
    
    s1*4 \break 

    \once \override Score.RehearsalMark.extra-offset = #'( -5 . 1 )
    % "Solos w/ BG"
    s1*4 \break 
    s1*4 \break 

    \override Score.RehearsalMark.extra-offset = #'( -4 . -1 )
    % "A"
    s1*4 \break 
    s1*4 \break 

    % "B"
    s1*4 \break 
    s1*4 \break 

    % "A"
    s1*4 \break 
    s1*4 \break 

    \pageBreak 

    \once \override Score.RehearsalMark.extra-offset = #'( -6 . -2 )
    % "Soli"
    s1*4 \break 
    s1*4 \break 

    % "A"
    s1*4 \break 
    s1*4 \break 

    % "B"
    s1*4 \break 
    s1*4 \break 

    % "A"
}

rehearsalMarkTweaksForHorns = \relative c' { 
    \rehearsalMarkTweaksForC
}

rehearsalMarkTweaksForEb = \relative c' { 
    \rehearsalMarkTweaksForC
}

chordsIntro = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t
    s1*5 g1:aug7
}

chordsHead = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    c1:maj7 | g2:m7 c:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c:maj7 g:aug7 ||
        e:m7 a:7 | a:m7 d:7 | g:m7 c:aug7 ||
        
    f2:6 f:m7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 ||

    c1:maj7 | g2:m7 c:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 ||
}

chordsInterlude = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    c1:maj7 | a:7 | d:m7 | g:7 | 
    c1:maj7 | a:7 | g:7 | c:maj7 ||
}

chordsForm = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    %\set noChordSymbol = ##t

    c1:maj7 | g2:m7 c:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c:maj7 g:aug7 ||
        
    c1:maj7 | g2:m7 c:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | a:m7 d:7 | g:m7 c:aug7 ||
        
    f2:6 f:m7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 ||

    c1:maj7 | g2:m7 c:7 | d:m7 g:7 | c1:maj7 | 
    fs2:m7.5- b:7 | e:m7 a:7 | d:m7 g:7 | c1:maj7 ||
}

chordsCoda = \chordmode { 
    \set chordChanges = ##f 
    \set chordNameExceptions = #flamingChordExceptions
    % \set noChordSymbol = ##t
    c1 
}

guitarIntro = \relative c'' { 
    g8 a b cs ds f g a | b a g f ds cs b a | 
    g8 a b cs ds f g a | b a g f ds cs b a | 
    g8 a b cs ds f g a | \override NoteHead.style = #'slash b,4 r8 b ~ 2 \revert NoteHead.style 
}

bassIntro = \relative c { 
    R1*2 | bf4. c8 bf4 g ~ | 2 bf4. c8 | bf4 g2. | g4 r8 g ~ 2 ||
}

rhythmHead = \relative c'' { 
    \override NoteHead.style = #'slash 
    \comp #11 r8 b \laissezVibrer | \comp #4 | 
    \comp #7 r8 b \laissezVibrer | \comp #4 | \comp #1 r8 b \laissezVibrer \comp #2 || 
        \comp #3 r8 b \laissezVibrer | \comp #3 r8 b \laissezVibrer | \comp #1 r8 b \laissezVibrer \comp #2  
     
    \comp #5 r8 b \laissezVibrer \comp #2 | \comp #3 r8 b \laissezVibrer | \comp #4 | 
    \comp #1 r8 b \laissezVibrer \comp #5 r8 b \laissezVibrer | \comp #3 r8 b \laissezVibrer | \comp #4 || 

    \comp #11 r8 b \laissezVibrer | \comp #4 | 
    \comp #1 r8 b \laissezVibrer \comp #5 r8 b \laissezVibrer | \comp #3 r8 b \laissezVibrer | \comp #4 || 
}
rhythmInterlude = \relative c'' { 
    \override NoteHead.style = #'slash 
    <>\xp \comp #16
    \comp #12 | b4 r r2 ||
}

melodyForm = \transpose c bf, \relative c'' { 
    a2 fs4. g8 | a4 d2 \tuplet 3/2 { cs8 d ds } | e4 d cs b8 a ~ | 2 r8 cs r d |
    e4 d8 cs ~ 4 b8 8 | a d r fs, ~ 8 a b a ~ | 4 g fs8 e r a ~ | 1 ||
       a8 d r fs, ~ 8 a b a ~ | 4 g fs8 e r d ~ | 2  r4 d4 || 

    b' b d d | cs8 b r a ~ 4 \turn fs | g b a g8 fs ~ | 2 r8 fs4. | 
    e4 fs a b | cs8 8 r cs  r e r cs | e4. d8 cs4 b8 a ~ | 2 r ||
    
    a2 fs4. g8 | a4 d2 \tuplet 3/2 { cs8 d ds } | e4 d cs b8 a ~ | 2 r8 cs r d |
    e4 d8 cs ~ 4 b8 8 | a d r fs, ~ 8 a b a ~ | 4 g fs8 e r d | R1 ||     
}

trumpetIntroForBb = \relative c' {
    R1*2 | r2 r4 r8 fs | fs cs' cs b  a gs fs e | 
    fs8 gs a b cs2 | cs4 r8 cs ~ 2 || 
}

trumpetHeadFirstAForBb = \relative c'' { 
    cs1 | c | b4 r e cs8 d ~ | 4 cs d8 fs4. | 
    fs4 b,8 f' ~ 4 cs | e8 fs4. ds4 a8 d ~ | 4 e cs8 a r fs | r4 d'8 cs ~ 2 ||
        e8 fs?4. ds4 a8 d ~ | 4 fs e8 gs r a | r2 r4 
}
trumpetHeadBForBb = \relative c' { 
    d4 | b' b d d | cs8 b r a ~ 4 \turn fs | g b a g8 fs ~ | 2 r8 fs4. | 
    e4 fs a b | cs8 8 r cs  r e r cs | e4. d8 cs4 b8 a ~ | 4
}
trumpetHeadLastAForBb = \relative c'' { 
    d8 cs ~ 2 ||
    cs1 | c | b4 r e cs8 d ~ | 4 cs d8 fs4. | 
    fs4 b,8 f' ~ 4 cs | e8 fs4. ds4 a8 d ~ | 4 e cs8 a r fs | R1 ||
}
trumpetInterludeForBb = \relative c'' { 
    a8 8 4 4 4 | b8 a8 4 4 4 | b4 a fs a | e1 | 
    a8 8 4 4 4 | b8 a8 4 4 4 | a8 8 g4 fs e | d \comp #3 || 
}
trumpetCodaForBb = \relative c' { 
    d4 \grace { gs8 ( } a8 ) d, r2 ||
}

trumpetBackgroundsForBb = \relative c'' { 
    R1*3 | r8 a r a ~ 4 \glissando e8 fs ~ | 
    fs4. es8 ~ 4. e8 \glissando \grace { \hideNotes g,8 \unHideNotes } | R1 | R1 | d''8 8 8 8 cs8 8 8 8-> ||

    R1 | r2 r8 c r4 | r8 d r cs r2 | r2 r8 cs r4 | 
    r8 d r b ~ 4 cs | R1 | r2 r4 b | c2 2 ||

    d4 \glissando \grace { \hideNotes e,8 \unHideNotes } r4 r2 | r4 r8 ds' \glissando \grace { \hideNotes e,8 \unHideNotes } r2 | R1*2 | 
    r2 b' | b cs | d4 \glissando \grace { \hideNotes e,8 \unHideNotes } r4 r2 | R1 ||

    r2 r4 r8 b' ~ | 4. c8 ~ 4. b8 ~ | 4 r r2 | R1 |
    r2 r4 r8 cs ~ | 4. ds8 ~ 4. d8 ~ | 4 r r2 | R1 ||
}

trumpetSoliForBb = \relative c' { 
    r2 r8 f \tuplet 3/2 { fs8 a cs } | d8 ds e c b a gs a | 
    g8 b, e fs g b a b | a d cs d r2 | 
    
    fs4-- gs-. as8 fs d b | a fs gs a b c ds fs ~ | 
    fs4 e r2 | e8 cs d f ~ 4. cs8 ||


    d8-- 8 r a' ~ 4. d,8 | c8 8 8 fs ~ 4. f8 | 
    e8 d cs b bf gs a e' | \tuplet 3/2 4 { fs8 gs e fs d e cs d b cs a b } |

    gs2 r8 es g [ b ] | cs gs' e fs ~ 2 | 
    r2 r8 d cs [ b ] | a g e g fs' d c bf ||

    
    a2 2 | 8 b cs fs, ~ 2 | 
    r4 b8 g a b c cs | d e16 fs b8 a fs e d cs |

    b2 2 | ds8 cs b as ~ 2 | 
    r4 fs8 b ~ 8 gs d'4-. | 8-- b r f' ~ 8 cs g'4-. ||


    a4 4 ~ 4. g8 ~ | 4 e8 fs ~ 2 | 
    g4 4 ~ 4. fs8 ~ | 4 d8 e ~ 2 |

    fs8 b, d f ~ 4 d | cs8 gs a ds r fs r4 | 
    r8 b r d, e fs g gs ~ | 1 ||
}


tenorIntroForBb = \relative c' {
    R1*2 | R1 | r2 bf8 a16 bf g8 bf | 
    a16 bf g8 bf a16 bf g8 bf a16 bf g8 | g4 r8 g ~ 2 || 
}

tenorHeadFirstAForBb = \relative c' { 
    a2 fs4. g8 | a4 d2 \tuplet 3/2 { cs8 d ds } | e4 d cs b8 a ~ | 2 r8 cs r d |
    e4 d8 cs ~ 4 b8 8 | a d r fs, ~ 8 a b a ~ | 4 g fs8 e r a ~ | 1 ||
        a8 d r fs, ~ 8 a b a ~ | 4 g fs8 e r d ~ | 4 r8 fs' ~ 2 ||     
}
tenorHeadBForBb = \relative c'' { 
    g4 4 f4 4 | e8 cs r ds ~ 4 \turn b | d g e cs8 a ~ | 2 r8 a4. | 
    gs4 a cs cs | b8 e8 r e  r cs r e | fs4. g8 e4 gs8 g ~ | 4 r r2 ||
}
tenorHeadLastAForBb = \relative c' { 
    a2 fs4. g8 | a4 d2 \tuplet 3/2 { cs8 d ds } | e4 d cs b8 a ~ | 2 r8 cs r d |
    e4 d8 cs ~ 4 b8 8 | a d r fs, ~ 8 a b a ~ | 4 g fs8 e r d | R1 ||     
}
tenorInterludeForBb = \relative c' { 
    d8 8 4 4 4 | ds8 8 4 4 4 | d4 fs d b | cs1 | 
    d8 8 4 4 4 | ds8 8 4 4 4 | g,8 8 a4 b cs | cs \comp #3 || 
}
tenorCodaForBb = \relative c' { 
    d4 \grace { gs8 ( } a8 d, r2 ||
}

tenorBackgroundsForBb = \relative c' { 
    R1*3 | r8 e r cs ~ 4 \glissando e8 b ~ | 
    b4. 8 ~ 4. a8 \glissando \grace { \hideNotes e8 \unHideNotes } | R1*2 | fs'8 8 8 8 es8 8 8 fs8-> ||

    R1 | r2 r8 fs r4 | r8 g r e r2 | r2 r8 e r4 | 
    r8 fs r es ~ 4 gs | R1 | r2 r4 d | g2 fs ||

    fs4 \glissando \grace { \hideNotes a,8 \unHideNotes } r4 r2 | r4 r8 fs' \glissando \grace { \hideNotes a,8 \unHideNotes } r2 | R1*2 | 
    r2 fs' | gs as | fs4 \glissando \grace { \hideNotes a,8 \unHideNotes } r4 r2 | R1 ||

    r2 r4 r8 e' ~ | 4. fs8 ~ 4. e8 ~ | 4 r r2 | R1 |
    r2 r4 r8 e ~ | 4. fs8 ~ 4. g8 ~ | 4 r r2 | R1 ||
}

tenorSoliForBb = \relative c { 
    r2 r8 f \tuplet 3/2 { fs8 a cs } | d8 ds e c b a gs a | 
    g8 b, e fs g b a b | a d cs d r2 | 
    
    fs4-- gs-. as8 fs d b | a fs gs a b c ds gs ~ | 
    gs4 4 r2 | e8 cs d f ~ 4. cs8 ||


    d8-- 8 r cs' ~ 4. d,8 | c8 8 8 a' ~ 4. f8 | 
    e8 d cs b bf gs a e' | \tuplet 3/2 4 { fs8 gs e fs d e cs d b cs a b } |

    gs2 r8 es g [ b ] | cs gs' e fs ~ 2 | 
    r2 r8 d cs [ b ] | a g e g fs' d c bf ||

    
    d2 2 | r4 r8 a ~ 2 | 
    r4 b8 g a b c cs | d e16 fs b8 a fs e d cs |

    e2 fs | r4 r8 cs ~ 2 | 
    r4 fs,8 b ~ 8 gs d'4-. | 8-- b r g' ~ 8 cs, b'4-. ||


    b4 cs4 ~ 4. b8 ~ | 4 a8 8 ~ 2 | 
    b4 4 ~ 4. a8 ~ | 4 8 gs ~ 2 |

    fs8 b, d f ~ 4 d | cs8 gs a ds r a' r4 | 
    r8 d r d, e fs g cs ~ | 1 ||
}


altoIntroForEb = \relative c'' {
    R1*2 | R1*2 | c16 16 8 16 16 8 8 ef af,8. bf16 | c4 r8 c ~ 2 || 
}

altoHeadFirstAForEb = \relative c'' { 
    cs2 e | d cs | d4 r d e8 cs ~ | 4 e fs8 e4. | 
    a4 ds,8 fs ~ 4 c | gs'8 e4. fs4 as8 d, ~ | 4 fs e8 d r a' | r4 cs,8 c ~ 2 ||
        gs'8 e4. fs4 as8 fs ~ | 4 a b8 a r g | r4 r8 es ~ 2 ||
}
altoHeadBForEb = \relative c'' { 
    fs4 4 f4 4 | e8 ds r cs ~ 4 \turn as | b a gs e8 gs ~ | 2 r8 g4. | 
    gs4 4 cs b | b8 ds r es  r cs r es | e4. fs8 ds4 a8 b ~ | 4 cs8 bs ~ 2 ||
}
altoHeadLastAForEb = \relative c'' { 
    cs2 e | d cs | d4 r d e8 cs ~ | 4 e fs8 e4. | 
    a4 ds,8 fs ~ 4 c | gs'8 e4. fs4 as8 d, ~ | 4 fs e8 d r a' | R1 ||
}
altoInterludeForEb = \relative c'' { 
    cs8 8 4 4 4 | cs8 8 4 4 4 | d4 cs a cs | b1 | 
    cs8 8 4 4 4 | cs8 8 4 4 4 | b8 8 gs4 a b | a \comp #3 || 
}
altoCodaForEb = \transpose bf ef \relative c' { 
    d4 \grace { gs8 ( } a8 d, r2 ||
}

altoBackgroundsForEb = \relative c'' { 
    R1*3 | r8 cs r cs ~ 4 \glissando b8 a ~ | 
    a4. 8 ~ 4. g8 \glissando \grace { \hideNotes a,8 \unHideNotes } | R1*2 | fs''8 f e ef d8 8 8 8-> ||

    R1 | r2 r8 e r4 | r8 fs r d r2 | r2 r8 e r4 | 
    r8 fs r ds ~ 4 b | R1 | r2 r4 ds | e2 es ||

    fs4 \glissando \grace { \hideNotes gs,8 \unHideNotes } r4 r2 | r4 r8 fs' \glissando \grace { \hideNotes gs,8 \unHideNotes } r2 | R1*2 | 
    r2 cs | ds es | fs4 \glissando \grace { \hideNotes gs,8 \unHideNotes } r4 r2 | R1 ||

    r2 r4 r8 d' ~ | 4. e8 ~ 4. d8 ~ | 4 r r2 | R1 |
    r2 r4 r8 e ~ | 4. fs8 ~ 4. 8 ~ | 4 r r2 | R1 ||
}

altoSoliForEb = \transpose ef bf \relative c' { 
    r2 r8 f \tuplet 3/2 { fs8 a cs } | d8 ds e c b a gs a | 
    g8 b, e fs g b a b | a d cs d r2 | 
    
    fs4-- gs-. as8 fs d b | a fs gs a b c ds d ~ | 
    d4 cs r2 | e8 cs d f ~ 4. cs8 ||


    d8-- 8 r fs ~ 4. d8 | c8 8 8 e ~ 4. f8 | 
    e8 d cs b bf gs a e' | \tuplet 3/2 4 { fs8 gs e fs d e cs d b cs a b } |

    gs2 r8 es g [ b ] | cs gs' e fs ~ 2 | 
    r2 r8 d cs [ b ] | a g e g fs' d c bf ||

    
    e,2 f | r4 r8 ds ~ 2 | 
    r4 b'8 g a b c cs | d e16 fs b8 a fs e d cs |

    as2 b | r4 r8 fs ~ 2 | 
    r4 fs8 b ~ 8 gs d'4-. | 8-- b r cs ~ 8 8 b4-. ||


    fs'4 4 ~ 4. e8 ~ | 4 c8 8 ~ 2 | 
    d4 4 ~ 4. e8 ~ | 4 d8 8 ~ 2 |

    fs8 b, d f ~ 4 d | cs8 gs a ds r ds r4 | 
    r8 fs r d e fs g e ~ | 1 ||
}

altoSoliBottomForEb = \transpose ef bf  \relative c' { 
    r2 r8 f \tuplet 3/2 { fs8 a cs } | d8 ds e c b a gs a | 
    g8 b, e fs g b a b | a d cs d r2 | 
    
    fs4-- gs-. as8 fs d b | a fs gs a b c ds b ~ | 
    b4 4 r2 | e8 cs d f ~ 4. cs8 ||


    d8-- 8 r e ~ 4. d8 | c8 8 8 8 ~ 4. f8 | 
    e8 d cs b bf gs a e' | \tuplet 3/2 4 { fs8 gs e fs d e cs d b cs a b } |

    gs2 r8 es g [ b ] | cs gs' e fs ~ 2 | 
    r2 r8 d cs [ b ] | a g e g fs' d c bf ||

    
    b,2 bf | r4 r8 cs ~ 2 | 
    r4 b'8 g a b c cs | d e16 fs b8 a fs e d cs |

    ds,2 2 | r4 r8 gs, ~ 2 | 
    r4 fs'8 b ~ 8 gs d'4-. | 8-- b r b ~ 8 cs b4-. ||


    d4 e4 ~ 4. c8 ~ | 4 g8 e8 ~ 2 | 
    gs4 a4 ~ 4. cs8 ~ | 4 gs8 8 ~ 2 |

    fs'8 b, d f ~ 4 d | cs8 gs a ds r cs r4 | 
    r8 a r d e fs g a, ~ | 1 ||
}

trumpet = \transpose c bf, {
    \trumpetIntroForBb
    \trumpetHeadFirstAForBb
    \trumpetHeadBForBb
    \trumpetHeadLastAForBb
    \trumpetInterludeForBb
    \trumpetBackgroundsForBb
    \trumpetSoliForBb
}

tenor = \transpose c bf, {
    \tenorIntroForBb
    \tenorHeadFirstAForBb
    \tenorHeadBForBb
    \tenorHeadLastAForBb
    \tenorInterludeForBb
    \tenorBackgroundsForBb
    \tenorSoliForBb
}

alto = \transpose c ef, {
    \altoIntroForEb
    \altoHeadFirstAForEb
    \altoHeadBForEb
    \altoHeadLastAForEb
    \altoInterludeForEb
    \altoBackgroundsForEb
    \partCombine \altoSoliForEb \altoSoliBottomForEb
}

\book {
  \bookOutputSuffix "lead-sheet-in-C-for-C"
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
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-C-for-Bb"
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
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-C-for-Eb"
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
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Bb-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Lead Sheet"
        instrumentName = \poet
        subtitle = "(Rhubarb key)"
    }
    \score {
        \transpose c bf, <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Bb-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Lead Sheet"
        instrumentName = \poet
        subtitle = "(Rhubarb key)"
    }
    \score {
        \transpose c bf, \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Bb-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Lead Sheet"
        instrumentName = \poet
        subtitle = "(Rhubarb key)"
    }
    \score {
        \transpose c bf, \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Ab-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Concert Lead Sheet"
        instrumentName = \poet
        subtitle = "(Jazz key)"
    }
    \score {
        \transpose c af, <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Ab-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Lead Sheet"
        instrumentName = \poet
        subtitle = "(Jazz key)"
    }
    \score {
        \transpose c af, \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "lead-sheet-in-Ab-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Lead Sheet"
        instrumentName = \poet
        subtitle = "(Jazz key)"
    }
    \score {
        \transpose c af, \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsHead
                \chordsInterlude
            }
            \new Staff = "lead" \with {
                \consists Merge_rests_engraver
            } \transpose c c {
                \include "ly/ily/staff-properties.ily"
                \autoPageBreaksOff
                \accidentalStyle modern-cautionary
                <<
                    \structureLead
                    \rehearsalMarkTweaksForLead
                    {
                        \melodyForm
                        \transpose c bf, \trumpetInterludeForBb
                    }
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
  \bookOutputSuffix "rhythm-for-C"
    \header {
        title = \title
        composer = \composerName
        poet = "Rhythm"
        instrumentName = \poet
        subtitle = "(arrangement)"
    }
    \score {
        \transpose c c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsIntro
                \chordsHead
                \chordsInterlude
                % \chordsForm
                % \chordsForm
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
                        \guitarIntro 
                        \rhythmHead
                        \rhythmInterlude
                    }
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
  \bookOutputSuffix "trumpet-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Trumpet"
        instrumentName = \poet
        subtitle = "(arrangement)"
    }
    \score {
        \transpose bf, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsIntro
                \chordsHead
                \chordsInterlude
                \chordsForm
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
                    \trumpet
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
                    \transpose c bf, \trumpetCodaForBb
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
  \bookOutputSuffix "tenor-for-Bb"
    \header {
        title = \title
        composer = \composerName
        poet = "Bb Tenor Sax"
        instrumentName = \poet
        subtitle = "(arrangement)"
    }
    \score {
        \transpose bf,, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsIntro
                \chordsHead
                \chordsInterlude
                \chordsForm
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
                    \tenor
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
                    \transpose c bf, \trumpetCodaForBb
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
  \bookOutputSuffix "alto-for-Eb"
    \header {
        title = \title
        composer = \composerName
        poet = "Eb Alto Sax"
        instrumentName = \poet
        subtitle = "(arrangement)"
    }
    \score {
        \transpose ef, c <<
            \new ChordNames { 
                \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 1.5
                \chordsIntro
                \chordsHead
                \chordsInterlude
                \chordsForm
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
                    \alto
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
                    \transpose c bf, \trumpetCodaForBb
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


