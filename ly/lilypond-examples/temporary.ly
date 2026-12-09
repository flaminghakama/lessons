
I'm glad that this conversation has progressed a bit.

Here are some points to consider.


1) Focus on the most realistic use cases

The examples posted so far 
* clearly demonstrate how the feature works
* do NOT provide a compelling reason to use it

Because is just as easy and less confusing, if you are within one music expression, 
to simply re-specify the override you want to return to, than it is to use \revert.

Whereas, the compelling reasons to use \temporary are when for example writing a function
meant to wrap arbitrary music, and you do not want to pollute the caller's space.


Which means that, from the perspective of this use case:

editorial = #(define-music-function (music) (ly:music?)
  #{
    \temporary \override NoteHead.color = #grey
    \temporary \override NoteHead.font-size = #-2
    #music
    \revert NoteHead.font-size
    \revert NoteHead.color
  #})

Perhaps the better term would be \local ?

This nomenclature does not seem very natural in the other "use cases" 
where it is used within a single expression.

On the other hand, using \local might help nudge people to start writing more modularly


In any case, I have a better suggestion.


2) Is the exposed interface really a stack? 

Since the current exposed functions do not stricly implement LIFO, 
it is not really a pure stack interface to the user.

This is because under the hood, a standard \override performs a pop-then-push 
whereas \temporary \override performs a pure push

Another way the behavior differs from a stack is that an \override 
may or may not change the stack depth, 
depending on whether it is the first override or not.

It is only after using \temporary that the stack-like nature is exposed to the user.

From this perspective, I think it is best to avoid using the typical stack terms.

So, my best suggestion is to rename \temporary as \nested





Notes from AI   

One of my favorite things about AI is that 
I no longer need to complain about the usability of the LilyPond docs.

I've always been confident that the docs are accurate, and logically organized. 

But in practice I've rarely been able to actually learn what I need to learn from them, 
if what I want to learn goes beyond just looking up a term or refamiliarizing myself with 
something I used to recall. 

Whereas now I can just have a conversation with google search and it can 
synthesize the docs and provide explanations as well as examples and citations.



The conversation I had that led to my comments and suggestions above was very educational 
(there is so much more to this topic such as the scope of overrides in for example different stacks for Staff vs Voice!) 

It ended with this prompt:

"The real thing motivating this dialogue is that some lilypond developers are considering 
changing the names of the \temporary and \revert features to reflect more standard 
stack language like push and pop (plus perhaps adding a new function reset to remove all overrides), 
or others are suggestibng to add names to each stack position so they could be recalled specifically.

Which from a programming point of view both of these ideas do not immediately seem unreasonable.  

But from an actual use-case perspective, I don't seem the need.  
In all the exmaples, whomever uses \temporary is always going to revert when they are done 
so they cleans up after themselves."


And I thought that it's response, which is below, was pretty coherent.  

I don't suspect it's 3rd point about scoped blocks is necessarily worth exploring, 
since this discussion is mostly about renaming, not rewriting.

But in any case, here is the response:



Your intuition hits the nail on the head—both from a musical engraving perspective and from a programming language design perspective.
When you look at how LilyPond is actually used in the wild, nearly 100% of \temporary usage is strictly lexical/scoped (push at the start of a block or function, pop at the end). Because music engraving is almost always structured as nested spans—an editorial bracket inside a cue passage inside an ossia staff—a strict LIFO (last-in, first-out) stack already matches the domain naturally.
Here is why the two developer proposals run into friction with real-world musical use cases:


1. Why Named Stack Positions Rarely Make Sense in Music

Adding named slots (e.g., \override #'cue NoteHead.color = #blue and later recalling 'cue) solves a problem that almost never happens in sheet music: non-nested, overlapping toggles (turn on A, turn on B, turn off A while keeping B active, then turn off B).

• The problem with named slots: It breaks encapsulation. If a library function uses a slot named 'temp, and the user's code also uses 'temp, they collide. To avoid collisions, you'd need gensym-style unique identifiers, at which point you've just reinvented local variables or lexical scoping.

• In actual engraving: Musical states are hierarchical, not arbitrary overlapping bitmasks. If you enter a cue passage (small notes) and inside it have a harmonic (diamond notehead), the harmonic ends before the cue passage ends. Even if both were active, you wouldn't turn off the cue size mid-harmonic and leave the harmonic hanging out into normal music.


2. Why push/pop vs. \temporary/\revert is Mostly a Mental-Model Debate

The push for push/pop/reset comes from developers looking at the C++ implementation (which is a stack) and realizing that the current naming confuses users:

• The current trap: Users assume \override pushes onto a stack and \revert pops it. They don't realize \override actually overwrites (pop + push), so they get burned when \override A -> \override B -> \revert drops all the way back to the default instead of A.

• Why \temporary feels clunky: Having to write a two-word modifier (\temporary \override) just to get a normal stack push feels backwards to programmers, whereas \override (set/replace), \push (push onto stack), \pop (pop one), and \reset (clear stack to context default) makes the underlying data structure obvious.

• Where \reset actually has a real use case: Unlike named stack slots, a \reset (clear all overrides on a grob/property back to the context baseline) does have genuine utility in real scores—specifically at major structural boundaries (like a Da Capo, a new movement/section in the same context, or recovering from messy third-party macros) where you want a guaranteed clean slate without knowing how many pushes happened earlier.


3. What Actually Solves the Real-World Pain Point

If the goal is making LilyPond safer and cleaner for users, scoped blocks solve the problem far better than either push/pop or named stack positions.

As you noted, anyone using \temporary is going to \revert when they are done. Having to manually pair \temporary \override at the top with \revert at the bottom is error-prone (forgetting a \revert leaks state, and reordering overrides means reordering reverts). A scoped construct—like \withOverrides { ... } { music } or \scoped \override ... { music }—automatically pushes on entry and pops on exit, making stack leaks impossible and rendering push/pop plumbing invisible to the musician.






