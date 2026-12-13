## Experiment 7: Transformer-based BERT Model for Text Classification

### Theory

**Transformers** (Vaswani et al., 2017, *"Attention Is All You Need"*) are neural networks that use the **self-attention** mechanism instead of recurrence. Unlike RNNs/LSTMs, which read one word at a time, Transformers process all words in parallel and can capture long-range relationships between words. Since there is no recurrence, **positional encoding** is added to give word order.

**Self-attention** lets each word look at every other word in the sentence and decide how much attention to pay to it. **Multi-head attention** does this several times in parallel.

**BERT (Bidirectional Encoder Representations from Transformers)** was introduced by Google in 2018. It uses only the **encoder** part of the Transformer and reads text in both directions at once, so a word's meaning depends on both its left and right context. It is pre-trained on huge text using:

- **Masked Language Modelling (MLM):** randomly hide words and predict them.
- **Next Sentence Prediction (NSP):** predict whether sentence B follows sentence A.

**Tokenization:** BERT uses **WordPiece** tokenization – rare words are split into sub-words marked with `##` (e.g. *tokenization → token, ##ization*). Every input starts with **[CLS]** (used for classification) and ends with **[SEP]**.

**Fine-tuning:** a pre-trained BERT is trained a little more on a small task-specific dataset by adding a classification layer on top. This is **transfer learning** – it gives high accuracy with little data and training time.

**DistilBERT** is a smaller version of BERT made using knowledge distillation – about 40% smaller and 60% faster while keeping ~97% of BERT's performance. The **Hugging Face Transformers** library gives easy access to these pre-trained models.

The model outputs **logits**, which are converted to probabilities using **softmax**.

### Conclusion

A Transformer-based DistilBERT model was implemented for sentiment classification using Hugging Face Transformers. The model already fine-tuned on SST-2 classified 39 of 40 unseen review sentences correctly (97.5% accuracy) without any extra training; the one mistake was a sarcastic sentence. WordPiece tokenization showed how BERT splits unknown words into sub-words. The base DistilBERT started near random-guess accuracy and improved to about 83–86% after fine-tuning on only 2,000 sentences for 2 epochs, which shows the power of transfer learning.
