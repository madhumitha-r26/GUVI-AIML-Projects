# Airbnb Review Summarization

This notebook demonstrates a complete Natural Language Processing (NLP) pipeline designed to preprocess, analyze, and visualize London Airbnb review data. It extracts valuable insights from user comments using statistical and Deep Learning approaches.


## Overview
Understanding user sentiment, identifying core discussion topics, and generating concise summaries from thousands of reviews can help property owners improve guest experiences. This pipeline handles the process from raw text preprocessing to deep-learning-based feature and sentiment analysis.

## Pipeline Steps

1. **Data Loading & Slicing**  
   Loads `reviews.csv` into a pandas DataFrame and downsamples it (e.g., using the first 100 rows) for faster model inference.
   
2. **Data & Text Preprocessing**  
   * Cleans HTML markup using `BeautifulSoup`.
   * Lowercases the text and tokenizes it using NLTK's `word_tokenize`.
   * Filters out stopwords and non-alphabetic characters to produce a clean corpus.

3. **Feature Extraction (BERT Embeddings)**  
   Extracts deep contextual representations for each review by passing tokenized sequences through a pre-trained `bert-base-uncased` model and taking the mean of the last hidden states.

4. **Sentiment Analysis**  
   Utilizes a pre-trained Transformer pipeline (`distilbert-base-uncased-finetuned-sst-2-english`) to classify the emotional polarity of each review into `POSITIVE` or `NEGATIVE` along with confidence scores.

5. **Text Summarization**  
   Leverages a sequence-to-sequence model (`t5-small`) to generate 25-to-50 word summaries of long reviews (longer than 50 words) to highlight the main points.

6. **Keyword Extraction (TF-IDF)**  
   Applies `TfidfVectorizer` to calculate term frequencies and select the top 10 highest-scoring keywords for every review as the main topics.

7. **Visualization**  
   * **Sentiment Distribution**: A bar chart mapping positive vs. negative reviews.
   * **Word Cloud**: A visual layout showing the most frequent words in the cleaned corpus.

## Models & Libraries Used
* **NLTK & BeautifulSoup4**: Text cleaning, tokenization, and stopword filtering.
* **Transformers (Hugging Face)**: BERT (Embeddings), DistilBERT (Sentiment Analysis), and T5 (Summarization).
* **Scikit-Learn**: Vectorization using TF-IDF.
* **Seaborn & Matplotlib**: Dataset analysis and plotting.
* **WordCloud**: Core term visualization.