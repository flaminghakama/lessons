\version "2.24.3"

%{

The normal way to add chord symbols is to use ChordNames.

Rather than thinking of it as attaching chords to notes, 
think of it as defining chords in parallel with the notes.

The chord aligns with the note if they occur at the same time.

So separate your content into melody and chords like this:

%}

myMelody = \relative {
    a'2 r2 | e2
}

myChords = \chordmode { 
	a1:m | e2:1.2.5
}

%{

The chord notation does take a minute to digest.

It's got the root followed by duration then colon, then the chord type.
Standard chord types have shorthand syntax like minor is "m"

For non-standard chords you can specify the degrees separated by periods.
So, sus 2 is specified as  1.2.5


Then combine the two in parallel:

%}

<< 
    \new ChordNames \myChords 
    \new Staff \myMelody
>> 



