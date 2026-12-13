## Experiment 5: Sentiment Analysis using a Dictionary-Based Approach

### Theory

**Sentiment analysis** (opinion mining) finds the emotional tone of a text – positive, negative or neutral. It is used for product reviews, social media monitoring, customer feedback and brand reputation.

In the **dictionary-based (lexicon-based) approach**, no training data is needed. We use a **sentiment lexicon** – a dictionary of words with polarity scores (e.g. *excellent = +3, terrible = -3*).

Steps:

1. Preprocess the text (lowercase, remove punctuation, tokenize).
2. Look up each word in the lexicon.
3. Add up the scores.
4. Decide: score > 0 → Positive, score < 0 → Negative, score = 0 → Neutral.

**Negation handling:** words like *not, never* flip the polarity of the next sentiment word (*not happy* → negative). In Marathi, negation (*नाही*) comes after the word, so it flips the previous word.

**VADER** (Valence Aware Dictionary and sEntiment Reasoner) is a ready-made lexicon in NLTK with ~7,500 words, designed for social media text. Apart from word lookup, it uses rules for capital letters, exclamation marks, degree words (*very, slightly*), negation and *but*. It gives `neg`, `neu`, `pos` and a `compound` score from -1 to +1:
compound ≥ 0.05 → Positive, ≤ -0.05 → Negative, otherwise Neutral.

Other lexicons: SentiWordNet, AFINN, Opinion Lexicon.

**Limitations:** cannot understand sarcasm, context or domain-specific words, and misses words not in the lexicon. For languages like Marathi, the lexicon has to be built manually.

### Conclusion

Sentiment analysis was performed using a custom lexicon and the VADER lexicon. The custom scorer correctly classified clear sentences but gave *Neutral* for mixed sentences where scores cancelled out. VADER agreed with it on 5 of 8 sentences and handled emphasis (*VERY GOOD!!!*) and contrast (*but*) better because of its bigger lexicon and rules. The same method worked for Marathi with a hand-built lexicon. Dictionary-based methods are simple and easy to interpret, but weak with sarcasm and context.
