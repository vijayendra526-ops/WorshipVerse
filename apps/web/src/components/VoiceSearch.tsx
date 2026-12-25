
'use client';

import { useEffect, useRef, useState } from 'react';

type RecognitionAlternative = {
  transcript: string;
};

type RecognitionResult = ArrayLike<RecognitionAlternative> & {
  isFinal: boolean;
};

type RecognitionEvent = {
  resultIndex: number;
  results: ArrayLike<RecognitionResult>;
};

type RecognitionErrorEvent = {
  error: string;
};

type RecognitionInstance = {
  lang: string;
  interimResults: boolean;
  continuous: boolean;
  onstart: (() => void) | null;
  onresult: ((event: RecognitionEvent) => void) | null;
  onerror: ((event: RecognitionErrorEvent) => void) | null;
  onend: (() => void) | null;
  start: () => void;
  stop: () => void;
};

type SpeechWindow = Window & {
  SpeechRecognition?: new () => RecognitionInstance;
  webkitSpeechRecognition?: new () => RecognitionInstance;
};

type Props = {
  language: 'en' | 'te';
  onTranscript: (transcript: string, isFinal: boolean) => void;
};

export default function VoiceSearch({
  language,
  onTranscript,
}: Props) {
  const [listening, setListening] = useState(false);
  const [message, setMessage] = useState('');

  const recognitionRef = useRef<RecognitionInstance | null>(null);
  const transcriptRef = useRef('');
  const submittedRef = useRef(false);
  const errorRef = useRef('');

  useEffect(() => {
    return () => {
      recognitionRef.current?.stop();
      recognitionRef.current = null;
    };
  }, []);

  function startVoiceSearch() {
    if (listening) return;

    if (!window.isSecureContext) {
      setMessage('Voice search requires HTTPS or localhost.');
      return;
    }

    const speechWindow = window as SpeechWindow;

    const SpeechRecognition =
      speechWindow.SpeechRecognition ||
      speechWindow.webkitSpeechRecognition;

    if (!SpeechRecognition) {
      setMessage(
        'Voice search is not supported in this browser. Please try Google Chrome.'
      );
      return;
    }

    try {
      const recognition = new SpeechRecognition();

      transcriptRef.current = '';
      submittedRef.current = false;
      errorRef.current = '';

      recognition.lang = language === 'te' ? 'te-IN' : 'en-IN';
      recognition.interimResults = true;
      recognition.continuous = false;

      recognition.onstart = () => {
        setListening(true);
        setMessage(
          language === 'te'
            ? 'వింటున్నాను... ఇప్పుడు మాట్లాడండి.'
            : 'Listening... Speak now.'
        );
      };

      recognition.onresult = (event) => {
        const finalParts: string[] = [];
        const interimParts: string[] = [];

        for (let i = 0; i < event.results.length; i++) {
          const result = event.results[i];
          const text = result[0]?.transcript?.trim();

          if (!text) continue;

          if (result.isFinal) {
            finalParts.push(text);
          } else {
            interimParts.push(text);
          }
        }

        const finalTranscript = finalParts.join(' ').trim();
        const interimTranscript = interimParts.join(' ').trim();

        const displayTranscript = [
          finalTranscript,
          interimTranscript,
        ]
          .filter(Boolean)
          .join(' ')
          .trim();

        if (!displayTranscript) return;

        transcriptRef.current = displayTranscript;

        const isFinal =
          finalParts.length > 0 && interimParts.length === 0;

        onTranscript(displayTranscript, isFinal);

        setMessage(
          isFinal
            ? language === 'te'
              ? 'పాట కోసం వెతుకుతున్నాను...'
              : 'Searching for songs...'
            : language === 'te'
              ? 'మీ మాటలను గుర్తిస్తున్నాను...'
              : 'Recognizing your words...'
        );

        if (isFinal) {
          submittedRef.current = true;
        }
      };

      recognition.onerror = (event) => {
        errorRef.current = event.error;

        const messages: Record<string, string> = {
          'not-allowed':
            'Microphone access is blocked. Allow microphone permission in your browser.',
          'service-not-allowed':
            'Speech recognition is blocked by your browser or device.',
          'no-speech':
            'No speech detected. Please try speaking again.',
          network:
            'Speech recognition network error. Check your internet connection.',
          'audio-capture':
            'No microphone detected. Check your microphone settings.',
          'language-not-supported':
            'Telugu or English recognition is not supported by this device.',
          aborted: 'Voice search was stopped.',
        };

        setMessage(
          messages[event.error] ||
            `Voice search failed (${event.error}). Please try again.`
        );
      };

      recognition.onend = () => {
        setListening(false);
        recognitionRef.current = null;

        const finalTranscript = transcriptRef.current.trim();

        // Submit the last recognized words if the browser ended
        // recognition before sending a final result event.
        if (finalTranscript && !submittedRef.current) {
          submittedRef.current = true;
          onTranscript(finalTranscript, true);

          setMessage(
            language === 'te'
              ? 'పాట కోసం వెతుకుతున్నాను...'
              : 'Searching for songs...'
          );
          return;
        }

        if (!finalTranscript && !errorRef.current) {
          setMessage(
            language === 'te'
              ? 'మాటలు గుర్తించబడలేదు. మళ్లీ ప్రయత్నించండి.'
              : 'No speech detected. Please try again.'
          );
        }
      };

      recognitionRef.current = recognition;
      recognition.start();
    } catch {
      setListening(false);
      recognitionRef.current = null;
      setMessage('Unable to start voice search. Please try again.');
    }
  }

  function stopVoiceSearch() {
    if (!recognitionRef.current) return;

    setMessage(
      language === 'te'
        ? 'విన్న మాటలను పూర్తి చేస్తున్నాను...'
        : 'Finishing your voice search...'
    );

    recognitionRef.current.stop();
  }

  return (
    <div className="flex shrink-0 flex-col items-center gap-2">
      <button
        type="button"
        onClick={listening ? stopVoiceSearch : startVoiceSearch}
        aria-label={listening ? 'Stop voice search' : 'Start voice search'}
        aria-pressed={listening}
        className={`flex min-h-[40px] items-center justify-center gap-2 border px-3.5 py-2 text-sm font-semibold focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
          listening
            ? 'border-[#9B2C2C] bg-[#9B2C2C] text-[#FAF6EE] hover:bg-[#7E2323]'
            : 'border-[#C9B995] bg-[#FAF6EE] text-[#2E1537] hover:bg-[#F3ECDD]'
        }`}
      >
        {listening ? (
          <span aria-hidden="true" className="h-2.5 w-2.5 shrink-0 bg-[#FAF6EE]" />
        ) : (
          <svg
            aria-hidden="true"
            viewBox="0 0 24 24"
            className="h-[18px] w-[18px] shrink-0"
            fill="none"
            stroke="currentColor"
            strokeWidth="1.8"
            strokeLinecap="square"
            strokeLinejoin="miter"
          >
            <path d="M12 2a3 3 0 0 0-3 3v6a3 3 0 0 0 6 0V5a3 3 0 0 0-3-3Z" />
            <path d="M19 10v1a7 7 0 0 1-14 0v-1" />
            <path d="M12 18v4" />
          </svg>
        )}

        <span>{listening ? 'Stop' : 'Voice'}</span>
      </button>

      {listening && (
        <div className="flex items-center gap-1" aria-hidden="true">
          {[1, 2, 3, 4, 5].map((bar) => (
            <span
              key={bar}
              className="w-1 animate-pulse bg-[#6B2D4F]"
              style={{
                animationDelay: `${bar * 100}ms`,
                height: `${10 + (bar % 3) * 5}px`,
              }}
            />
          ))}
        </div>
      )}

      {message && (
        <p
          className="max-w-xs text-center text-xs leading-5 text-[#5C4A63]"
          aria-live="polite"
        >
          {message}
        </p>
      )}
    </div>
  );
}
