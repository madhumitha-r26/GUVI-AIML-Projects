# Medical QA Chatbot (RAG Pipeline) using BioMistral & LangChain

This project implements an offline, local Retrieval-Augmented Generation (RAG) pipeline designed for medical Question Answering. It utilizes clinical guidelines and documents (such as `healthyheart.pdf`) to retrieve precise answers without leaking private queries to external cloud APIs.

## Project Architecture
1. **Document Ingestion**: Loads documents using `PyPDFLoader`.
2. **Text Chunking**: Splits large documents into smaller, coherent chunks using the `RecursiveCharacterTextSplitter` with chunk overlap to preserve contextual boundaries.
3. **Vector Embeddings**: Converts medical text chunks into dense vectors using the pre-trained `NeuML/pubmedbert-base-embeddings` model (ideal for medical terminology).
4. **Vector Store**: Houses embeddings in a local `Chroma` database for low-latency similarity searches.
5. **Local LLM**: Generates final medical assistant replies using `BioMistral-7B` quantized to 4-bit (`GGUF` format) running locally with `LlamaCpp`.
6. **RAG Orchestration**: Built using LangChain Expression Language (LCEL).

## Requirements & Installation
To install the necessary packages for this pipeline, execute:
```bash
pip install --upgrade langchain langchain-classic langchain-community llama-cpp-python sentence-transformers chromadb pypdf
```

## How to Run the Project
1. **Prepare Data**: Place your target medical PDF (e.g., `healthyheart.pdf`) in the project directory.
2. **Initialize Embeddings & Store**: Load, chunk, embed, and store the document in the Chroma vector database.
3. **Download Model**: The script automatically downloads the `BioMistral-7B.Q4_K_M.gguf` file from Hugging Face.
4. **Query & Chat**: Execute the interactive interface loop cell at the bottom of the notebook. Type your question or type `'exit'` to quit.