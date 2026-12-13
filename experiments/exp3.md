## Experiment 3: POS Tagging and Named Entity Recognition (English + Marathi)

### Theory

**Part-of-Speech (POS) tagging** assigns a grammatical category to every word in a sentence based on its context – noun, verb, adjective, adverb, pronoun, conjunction, determiner, preposition, etc. The same word can be a different part of speech in different sentences (*book* a ticket vs. read a *book*), so taggers use statistical/ML models. POS tagging is used in parsing, machine translation, information retrieval and question answering.

**Named Entity Recognition (NER)** is an information extraction task that finds and classifies real-world names in text into categories such as PERSON, ORG (organisation), GPE (country/city/state), DATE, TIME, MONEY, QUANTITY and EVENT. It is used in search engines, chatbots, resume parsing, healthcare and legal document analysis.

| POS Tagging | NER |
|---|---|
| Gives grammatical class of each word | Finds real-world entities |
| Every token gets a tag | Only some spans are labelled |
| Works on single tokens | Works on one or more tokens (span) |
| NOUN, VERB, ADJ… | PERSON, ORG, GPE, DATE… |
| "Mumbai" → PROPN | "University of Mumbai" → ORG |

**spaCy** provides pre-trained pipelines (e.g. `en_core_web_sm`) that contain a tagger, parser, lemmatizer and NER. `token.pos_` gives the universal POS tag and `token.tag_` gives the detailed Penn Treebank tag.

**Marathi:** spaCy has no pre-trained model for Marathi. `spacy.blank("mr")` only gives a tokenizer. So:

- POS tagging is done with a **custom dictionary** (word → tag) using a simplified BIS tagset (NN, NNP, PRP, VM, VAUX, JJ, RB, PSP, CC, QC…). Marathi uses *postpositions (PSP)* instead of prepositions.
- Unknown words are tagged using **suffix rules** (e.g. words ending in *-ला/-ले* → verb, *-चा/-ची/-चे* → noun), and finally a default tag NN.
- NER is done with a **gazetteer** (list of known names) loaded into spaCy's **EntityRuler**, plus token patterns for dates and money.

### Conclusion

POS tagging and NER were implemented using spaCy for English and a custom dictionary-based approach for Marathi. The pre-trained English model correctly tagged all words and found entities like *Bhimrao Ambedkar (PERSON)*, *14 April 1891 (DATE)* and *New York (GPE)*. For Marathi, the dictionary + suffix rules and gazetteer correctly identified the POS tags and entities in the given text, but words missing from the dictionary fall back to NN. This shows that rule-based systems work for low-resource languages, but their accuracy depends on the size of the dictionary.
