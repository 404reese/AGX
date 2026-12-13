## Experiment 2: Implementation of N-Gram Language Model

### Theory

A **Language Model (LM)** is a probabilistic model that gives the probability of a sequence of words and predicts the most likely next word. It is used in speech recognition, machine translation, predictive typing, spelling correction and chatbots.

For a sentence W = w1 w2 … wn, the chain rule gives:

P(W) = P(w1) · P(w2 | w1) · P(w3 | w1 w2) · … · P(wn | w1 … wn-1)

This is impossible to calculate directly because long histories are almost always unique.

An **N-gram** is a sequence of N consecutive words.

- **Unigram (N = 1):** each word is independent – P(w)
- **Bigram (N = 2):** depends on the previous one word – P(wi | wi-1)
- **Trigram (N = 3):** depends on the previous two words – P(wi | wi-2, wi-1)

**Markov assumption:** a word depends only on the previous N-1 words, not the whole sentence. This makes the model practical.

**Maximum Likelihood Estimation (counting):**

- P(w) = C(w) / total words
- P(w2 | w1) = C(w1, w2) / C(w1)
- P(w3 | w1, w2) = C(w1, w2, w3) / C(w1, w2)

**Smoothing:** unseen n-grams get probability 0. Laplace (add-one) smoothing fixes this:
P(wi | wi-1) = (C(wi-1, wi) + 1) / (C(wi-1) + V), where V = vocabulary size.

**Perplexity** is used to evaluate a language model. Lower perplexity means a better model.

**Limitations:** data sparsity (most possible n-grams never appear in the corpus) and a fixed, short context window, so long-range meaning is lost. This led to neural models like Word2Vec, RNN, LSTM and Transformers.

### Conclusion

Unigram, bigram and trigram models were implemented by counting n-grams from a small corpus and computing conditional probabilities. The unigram model ignores context and always predicts the most frequent word, while bigram and trigram models predicted the next word correctly using context (e.g. *natural → language → processing*). Higher N gives more fluent text but increases data sparsity – only 57 of 85,184 possible trigrams appeared in our corpus. N-gram models are simple but form the base for understanding modern language models.
