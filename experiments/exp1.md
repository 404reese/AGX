## Experiment 1: Text Preprocessing – Tokenization, Stopword Removal, Stemming & Lemmatization

### Theory

Text preprocessing is the first and one of the most important steps in any NLP pipeline. Raw text from social media, news, emails or websites has punctuation, special characters, numbers, mixed upper/lower case and many common words that add little meaning. If we feed this noisy text directly to a model, the vocabulary becomes large and the results get worse. Preprocessing converts raw text into a clean and structured form.

The main steps are:

- **Tokenization:** splitting text into smaller units called tokens. *Sentence tokenization* splits a paragraph into sentences; *word tokenization* splits a sentence into words.
- **Stopword removal:** removing very frequent words like *is, the, and, of* which carry little meaning on their own.
- **Stemming:** cutting off prefixes/suffixes using fixed rules to get a root form. It is fast but the result may not be a real word (e.g. *studies → studi*, *running → run*). Porter Stemmer is the most common one.
- **Lemmatization:** converting a word to its proper dictionary (base) form using vocabulary and grammar (e.g. *studies → study*, *better → good*). WordNet Lemmatizer is used in NLTK. It is slower than stemming but always gives a valid word.

| Stemming | Lemmatization |
|---|---|
| Rule-based suffix stripping | Dictionary + grammar based |
| Output may not be a valid word | Output is always a valid word |
| Faster | Slower |
| studies → studi | studies → study |

**Regional language (Marathi):** NLTK has no stopword list, stemmer or lemmatizer for Marathi. So we build them manually – a regex tokenizer for Devanagari script, a custom stopword list, a rule-based suffix-stripping stemmer and a small lemma lookup dictionary.

Preprocessing reduces vocabulary size, improves speed and increases the accuracy of later tasks like classification, sentiment analysis, translation and information retrieval.

### Conclusion

Text preprocessing was successfully performed on English and Marathi text using tokenization, stopword removal, stemming and lemmatization. Stemming produced root forms that were sometimes not real words (*natur, studi*), while lemmatization gave meaningful base words (*study, generate*). For Marathi, all steps had to be built manually because of limited library support, which shows that regional languages need extra custom handling.
