## Experiment 6: Generating Distributed Word Representations using Word2Vec

### Theory

Computers need words as numbers. In **one-hot encoding**, each word is a very long vector (size = vocabulary) with a single 1, so it is sparse and shows no relation between words (*car* and *truck* are as different as *car* and *music*).

A **distributed representation (word embedding)** represents each word as a short, dense vector of real numbers (e.g. 100 dimensions). The meaning is spread across all dimensions, and words with similar meaning get similar vectors.

This is based on the **distributional hypothesis**: *words that appear in similar contexts have similar meanings.*

**Word2Vec** (Mikolov et al., Google, 2013) is a shallow neural network that learns these embeddings from a large corpus. It has two architectures:

- **CBOW (Continuous Bag of Words):** predicts the target word from its surrounding context words. Faster, works well for frequent words. (`sg = 0`)
- **Skip-Gram:** predicts the surrounding context words from the target word. Slower, but better for rare words. (`sg = 1`)

Important parameters: `vector_size` (embedding size), `window` (context words on each side), `min_count` (ignore rare words), `epochs`.

**Cosine similarity** measures how similar two word vectors are:
cos(A, B) = (A · B) / (|A| × |B|), value between -1 and 1. Closer to 1 means more similar.

Embeddings also support **analogies** using vector arithmetic: *king − man + woman ≈ queen*, and **odd-one-out** detection. **PCA** or **t-SNE** is used to reduce the vectors to 2D to visualise them.

### Conclusion

Word embeddings were generated on the Brown corpus using Word2Vec with both CBOW and Skip-Gram. Related words got high cosine similarity (*school–college ≈ 0.81*, *car–truck ≈ 0.86*) while unrelated words were close to 0 (*school–car ≈ 0.15*). The model correctly found odd words out and similar words, and the PCA plot showed related words clustering together. CBOW gave more general neighbours, Skip-Gram gave more specific ones. A larger corpus would be needed for complex semantic analogies.
