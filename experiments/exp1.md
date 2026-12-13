## Experiment 1 — Text preprocessing in English and Marathi

### Theory

Text preprocessing prepares raw text for analysis. **Tokenization** splits a paragraph into sentences and words. **Stopword removal** filters out common words such as *the*, *is* and *आहे* when they add little information for the task.

**Stemming** removes word endings using rules, so the result may be an incomplete word. **Lemmatization** finds the dictionary form of a word. We used the Porter stemmer and WordNet for English. For Marathi, we used suffix rules and a dictionary of base forms.

### Conclusion

We cleaned and tokenized text in both languages. Stemming changed *studying* to *studi*, while lemmatization gave *study*. The Marathi dictionary similarly mapped शिकत to शिकणे.
