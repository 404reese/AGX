## Experiment 8: LSTM for Sequence Modeling and Next-Word Prediction

### Theory

**Sequence modelling** deals with data where order matters, like text, where each word depends on the words before it. **Next-word prediction** (used in phone keyboards and search suggestions) is a typical sequence task.

A **Recurrent Neural Network (RNN)** processes a sequence one word at a time and keeps a **hidden state** that carries information from previous words. But plain RNNs suffer from the **vanishing gradient problem** – during training the gradients become very small over long sequences, so they forget information from far back.

**LSTM (Long Short-Term Memory)**, proposed by Hochreiter & Schmidhuber (1997), solves this using a **memory cell** and three **gates**:

- **Forget gate:** decides what old information to remove from the cell.
- **Input gate:** decides what new information to store in the cell.
- **Output gate:** decides what information to pass on as the hidden state.

The gates use the sigmoid function (values 0 to 1) to control information flow, so the LSTM can remember useful information over long sequences.

**Steps for next-word prediction:**

1. Clean the text and build a vocabulary (word → integer id).
2. Create n-gram sequences from each sentence: for each prefix, the last word is the label and the previous words are the input.
3. Pad the sequences to the same length (pre-padding with zeros).
4. Model: **Embedding layer** (id → dense vector) → **LSTM layer** (learns context) → **Dense layer with softmax** (probability of every word in the vocabulary being next).
5. Train with **sparse categorical cross-entropy** loss and the **Adam** optimizer.
6. To predict, convert the seed text to ids, pad it, and pick the word with the highest probability. Repeating this generates text.

For **Hindi**, cleaning must keep Devanagari characters and remove the danda (।); the same model works since the LSTM only sees integer ids.

### Conclusion

An LSTM network was implemented for next-word prediction on small English and Hindi corpora. Both models reached high training accuracy (about 95% for English and 98% for Hindi) and predicted the next word correctly with high confidence (e.g. *"Natural language" → processing*, *"प्राकृतिक भाषा" → प्रसंस्करण*). The same architecture worked for both languages; only the vocabulary changed. Since the corpora are very small, the models mostly memorise the sentences, so a larger dataset and a validation set would be needed to test real generalisation.
