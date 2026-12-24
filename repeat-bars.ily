% repeat-bars.ily: whether an explicit \bar may replace an end-repeat sign
%
%   \include "repeat-bars.ily"
%
% In stock LilyPond a \bar "||" or \bar "|." on the moment a volta repeat ends
% replaces its end-repeat sign: the ":|." is gone.  With this file included
% (barsClobberRepeats = ##f, the default) such a bar is merged with the repeat:
%   "||" or "|." + end repeat               -> endRepeatBarType (":|.")
%   "||" or "|." + end and start repeat     -> doubleRepeatBarType (":..:")
%   any other bar type there                -> the repeat sign, and a warning
% barsClobberRepeats = ##t gives LilyPond's own behaviour back: set it at top
% level for the whole file, or per score with
%   \layout { \context { \Score barsClobberRepeats = ##t } }
% Under \unfoldRepeats there are no repeats, so nothing changes.

#(set-object-property! 'barsClobberRepeats 'translation-type? boolean?)
#(set-object-property! 'barsClobberRepeats 'translation-doc
  "May an explicit @code{\\bar} replace an end-repeat bar line?")

barsClobberRepeats = ##f

% \bar sets Timing.whichBar as soon as Timing_translator hears it, and each
% staff's Bar_engraver reads whichBar before any Score-level engraver runs, so
% the merge happens in the listeners: whichever of the bar and the repeat is
% heard last sets whichBar (and the bar event, for a Timing_translator that
% hears it after us)
#(define (repeat-bars-engraver context)
   (let ((bar #f) (type #f) (end? #f) (start? #f) (merged #f))
     (define (clobber?)
       (let ((own (ly:context-property context 'barsClobberRepeats '())))
         (if (boolean? own)
             own
             (eq? #t (ly:parser-lookup 'barsClobberRepeats)))))
     (define (merge!)
       (if (and bar end? (not (string-index type #\:)) (not (clobber?)))
           (begin
             (set! merged (ly:context-property
                           context
                           (if start? 'doubleRepeatBarType 'endRepeatBarType)))
             (ly:event-set-property! bar 'bar-type merged)
             (ly:context-set-property! context 'whichBar merged))))
     (make-engraver
      ((start-translation-timestep engraver)
       (set! bar #f) (set! end? #f) (set! start? #f) (set! merged #f))
      (listeners
       ((bar-event engraver event)
        (set! bar event) (set! type (ly:event-property event 'bar-type)) (merge!))
       ((volta-repeat-end-event engraver event)
        (if (> (ly:event-property event 'return-count 0) 0)
            (begin (set! end? #t) (merge!))))
       ((volta-repeat-start-event engraver event)
        (if (> (ly:event-property event 'repeat-count 0) 1)
            (begin (set! start? #t) (merge!)))))
      ((process-music engraver)
       (if (and merged (not (member type '("||" "|."))))
           (ly:warning "repeat-bars.ily: \\bar \"~a\" at ~a ends a repeat; printing \"~a\""
                       type (ly:context-current-moment context) merged))))))

\layout { \context { \Score \consists #repeat-bars-engraver } }
