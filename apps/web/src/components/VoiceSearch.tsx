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
  maxAlternatives: number;
  onstart: (() => void) | null;
  onresult: ((event: RecognitionEvent) => void) | null;
  onerror: ((event: RecognitionErrorEvent) => void) | null;
  onend: (() => void) | null;
  start: () => void;
  stop: () => void;
  abort: () => void;
};

type SpeechWindow = Window & {
  SpeechRecognition?: new () => RecognitionInstance;
  webkitSpeechRecognition?: new () => RecognitionInstance;
};

type Props = {
  language: 'en' | 'te';
  onTranscript: (transcript: string, isFinal: boolean) => void;
};

function isIOSDevice() {
  if (typeof navigator === 'undefined') return false;
  return (
    /iPad|iPhone|iPod/.test(navigator.userAgent) ||
    (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1)
  );
}

const IOS_BLOCKED_MESSAGE =
  'iPhone voice search blocked. Settings → General → Keyboard → Enable Dictation ON cheyyandi, mariyu microphone permission ivvandi. Leda search box tap chesi keyboard mic 🎤 tho matladandi — adi iPhone lo pani chestundi.';

const IOS_UNAVAILABLE_MESSAGE =
  'Ee iPhone browser lo voice search ledu. Search box tap chesi keyboard mic 🎤 tho matladandi — adi pani chestundi. (Tap the search box and use the keyboard microphone.)';

export default function VoiceSearch({ language, onTranscript }: Props) {
  const [listening, setListening] = useState(false);
  const [message, setMessage] = useState('');
  const [isIOS, setIsIOS] = useState(false);

  useEffect(() => {
    setIsIOS(isIOSDevice());
  }, []);

  const recognitionRef = useRef<RecognitionInstance | null>(null);
  const transcriptRef = useRef('');
  const submittedRef = useRef(false);
  const errorRef = useRef('');
  // Once mic permission is granted on iOS, later starts must stay
  // synchronous inside the tap gesture, so we only prime once.
  const micPrimedRef = useRef(false);
  const attemptsRef = useRef<string[]>([]);
  const retryingRef = useRef(false);

  useEffect(() => {
    return () => {
      recognitionRef.current?.abort();
      recognitionRef.current = null;
    };
  }, []);

  function errorMessage(error: string, ios: boolean): string {
    if (ios && (error === 'not-allowed' || error === 'service-not-allowed')) {
      return IOS_BLOCKED_MESSAGE;
    }
    const messages: Record<string, string> = {
      'not-allowed':
        'Microphone access is blocked. Allow microphone permission in your browser.',
      'service-not-allowed':
        'Speech recognition is blocked by your browser or device.',
      'no-speech':
        language === 'te'
          ? 'మాటలు వినబడలేదు. మళ్లీ ప్రయత్నించండి. (No speech heard, try again.)'
          : 'No speech detected. Please try speaking again.',
      network:
        'Speech recognition network error. Check your internet connection.',
      'audio-capture':
        'No microphone detected. Check your microphone settings.',
      'language-not-supported':
        'Telugu or English recognition is not supported by this device.',
      aborted: 'Voice search was stopped.',
    };
    return (
      messages[error] ||
      `Voice search failed (${error}). Please try again.`
    );
  }

  function startAttempt(
    SpeechRecognition: new () => RecognitionInstance,
    ios: boolean
  ) {
    const lang = attemptsRef.current.shift();
    if (!lang) return;

    try {
      const recognition = new SpeechRecognition();
      recognition.lang = lang;
      recognition.interimResults = true;
      recognition.continuous = false;
      recognition.maxAlternatives = 1;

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
          if (result.isFinal) finalParts.push(text);
          else interimParts.push(text);
        }

        const displayTranscript = [
          finalParts.join(' ').trim(),
          interimParts.join(' ').trim(),
        ]
          .filter(Boolean)
          .join(' ')
          .trim();

        if (!displayTranscript) return;

        transcriptRef.current = displayTranscript;
        const isFinal = finalParts.length > 0 && interimParts.length === 0;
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
        if (isFinal) submittedRef.current = true;
      };

      recognition.onerror = (event) => {
        // iOS Safari often rejects te-IN (language-not-supported /
        // service-not-allowed) even though en-IN works. Retry the next
        // language in the queue before showing any error.
        const retryable =
          ios &&
          (event.error === 'language-not-supported' ||
            event.error === 'service-not-allowed') &&
          attemptsRef.current.length > 0 &&
          !transcriptRef.current;

        if (retryable) {
          retryingRef.current = true;
          errorRef.current = '';
          return;
        }

        errorRef.current = event.error;
        setMessage(errorMessage(event.error, ios));
      };

      recognition.onend = () => {
        recognitionRef.current = null;

        if (retryingRef.current) {
          retryingRef.current = false;
          startAttempt(SpeechRecognition, ios);
          return;
        }

        setListening(false);
        const finalTranscript = transcriptRef.current.trim();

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
      recognitionRef.current = null;
      setListening(false);
      setMessage(ios ? IOS_BLOCKED_MESSAGE : 'Unable to start voice search. Please try again.');
    }
  }

  async function startVoiceSearch() {
    if (listening) return;

    if (!window.isSecureContext) {
      setMessage('Voice search requires HTTPS or localhost.');
      return;
    }

    const ios = isIOSDevice();
    const speechWindow = window as SpeechWindow;
    const SpeechRecognition =
      speechWindow.SpeechRecognition || speechWindow.webkitSpeechRecognition;

    if (!SpeechRecognition) {
      setMessage(
        ios
          ? IOS_UNAVAILABLE_MESSAGE
          : 'Voice search is not supported in this browser. Please try Google Chrome.'
      );
      return;
    }

    transcriptRef.current = '';
    submittedRef.current = false;
    errorRef.current = '';
    retryingRef.current = false;

    // Android/Chrome: single attempt, behaviour unchanged.
    // iOS: te-IN -> en-IN -> te fallback chain.
    attemptsRef.current = ios
      ? language === 'te'
        ? ['te-IN', 'en-IN', 'te']
        : ['en-IN', 'en-US']
      : [language === 'te' ? 'te-IN' : 'en-IN'];

    // iOS: prime microphone permission first (once). Tracks are stopped
    // immediately so the speech service can use the mic. After priming,
    // permission is granted and future starts stay synchronous in the
    // tap gesture, which iOS requires.
    if (ios && !micPrimedRef.current && navigator.mediaDevices?.getUserMedia) {
      try {
        const stream = await navigator.mediaDevices.getUserMedia({
          audio: true,
        });
        stream.getTracks().forEach((track) => track.stop());
        micPrimedRef.current = true;
      } catch {
        setMessage(IOS_BLOCKED_MESSAGE);
        return;
      }
    }

    startAttempt(SpeechRecognition, ios);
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

      {isIOS && !listening && (
        <p className="max-w-[180px] text-center text-[11px] leading-4 text-[#5C4A63] dark:text-[#C9B8D4]">
          {language === 'te'
            ? 'iPhone lo search box tap chesi keyboard mic tho cheppandi 🎤'
            : 'On iPhone, tap the search box and speak with the keyboard mic 🎤'}
        </p>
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
