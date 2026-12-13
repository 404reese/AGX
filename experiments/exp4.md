## Experiment 4: Text Classification using Naive Bayes

### Theory

**Text classification** automatically assigns a document to one of several predefined categories. Examples: spam detection, sentiment analysis, news categorisation, fake news detection and chatbot intent detection.

**Naive Bayes** is a supervised learning algorithm based on **Bayes' Theorem**:

P(c | d) = P(d | c) · P(c) / P(d)

P(d) is the same for all classes, so it is ignored. The "naive" assumption is that all words are independent of each other given the class, so:

predicted class = argmax over c of  P(c) × P(w1|c) × P(w2|c) × … × P(wn|c)

**Laplace smoothing** avoids zero probability for unseen words:
P(w | c) = (count(w, c) + α) / (total words in c + α|V|),  with α = 1

Text must first be converted into numbers:

- **Bag of Words:** counts how many times each word appears.
- **TF-IDF:** tf-idf(t, d) = tf(t, d) × log(N / df(t)). It gives high weight to words that are frequent in a document but rare in the whole corpus.

Types of Naive Bayes: Gaussian, Bernoulli and **Multinomial**. Multinomial NB is best for text because it models word frequencies.

**Evaluation metrics:**

- Accuracy = (TP + TN) / total
- Precision = TP / (TP + FP)
- Recall = TP / (TP + FN)
- F1-score = 2 × Precision × Recall / (Precision + Recall)
- Confusion matrix shows TP, TN, FP, FN.

### Conclusion

A spam classifier was built on the SMS Spam Collection dataset (5,169 messages) using TF-IDF features and Multinomial Naive Bayes. The model achieved about 97% accuracy with nearly perfect precision for spam, while recall was lower (~77%) because some spam messages were predicted as ham due to class imbalance. Words like *claim, prize, won, free* were the strongest spam indicators. Even with its independence assumption, Naive Bayes is a fast and strong baseline for text classification.
