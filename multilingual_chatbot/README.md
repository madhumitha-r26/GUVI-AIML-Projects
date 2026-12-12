# Multilingual Customer Support Chatbot


The **Multilingual Customer Support Chatbot** is a web-based application developed using Python, Flask, and Hugging Face Transformers. It helps users communicate with a customer support chatbot in multiple Indian languages.

The application uses the **Facebook NLLB-200 Distilled 600M** translation model to translate user messages into English, generate rule-based customer support responses, and translate the responses back into the user's selected language.

This project aims to make customer support more accessible by reducing language barriers.

## Features

- Supports 12 languages.
- Uses Hugging Face NLLB-200 for machine translation.
- Automatically translates user messages into English.
- Generates responses using predefined rules and keywords.
- Translates chatbot responses into the selected language.
- Provides customer support information about products, pricing, and contact details.
- Uses GPU when available and CPU otherwise.
- Flask-based backend for handling chat requests.

## Supported Languages

The chatbot supports the following languages:

1. English
2. Tamil
3. Hindi
4. Telugu
5. Malayalam
6. Kannada
7. Bengali
8. Marathi
9. Gujarati
10. Punjabi
11. Odia
12. Assamese

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Backend programming |
| Flask | Web application framework |
| Hugging Face Transformers | Machine translation |
| Facebook NLLB-200 | Multilingual translation model |
| PyTorch | Deep learning model execution |
| HTML | Web page structure |
| CSS | Web page styling |
| JavaScript | Frontend chat functionality |

## Project Structure

```text
multilingual_chatbot/
│
├── app.py
├── requirements.txt
├── README.md
│
├── templates/
│   └── index.html
│
└── static/
    ├── style.css
    └── script.js
```

**Note:** The first execution downloads the NLLB-200 model from Hugging Face. An internet connection is required for the initial download. The model files are cached for subsequent runs.

##  How the Chatbot Works?

The chatbot follows these steps:

1. The user selects a preferred language.
2. The user enters a message in the selected language.
3. Flask receives the message through the `/chat` endpoint.
4. NLLB-200 translates the message into English.
5. The rule-based chatbot identifies keywords and selects a suitable response.
6. NLLB-200 translates the response into the user's selected language.
7. Flask sends the translated response to the frontend.
8. The chatbot displays the response in the chat window.

## Translation Model

This project uses:

**Model:** `facebook/nllb-200-distilled-600M`

NLLB stands for **No Language Left Behind**. It is a multilingual machine translation model developed by Meta AI.

The model supports translation across many languages and is used in this project to translate messages between English and supported Indian languages.

Hugging Face model page:

https://huggingface.co/facebook/nllb-200-distilled-600M

## Customer Support Responses

The chatbot currently provides predefined responses for the following categories:

| Category | Example Response |
|---|---|
| Greeting | Hello! How can I help you today? |
| Product | Our product comes with a 30-day warranty. |
| Pricing | Our pricing starts at $9.99 per month. |
| Contact | Contact support@example.com or call 1-800-123-4567. |
| Default | I'm not sure about that. Could you please rephrase your question? |

## Flask API Endpoint

### POST `/chat`

This endpoint receives the user's message and selected language.

**Request JSON:**

```json
{
    "message": "வணக்கம்",
    "language": "Tamil"
}
```

**Response JSON:**

```json
{
    "response": "வணக்கம்! இன்று நான் உங்களுக்கு எப்படி உதவ முடியும்?"
}
```

The response language depends on the language selected by the user.

## Limitations

- Responses are generated using predefined keyword-based rules.
- The chatbot does not use a generative AI conversational model.
- Translation quality may vary depending on the language.
- Model loading and translation can require significant memory and processing time.
- An internet connection is needed to download the model initially.
- The current response rules cover only a limited number of customer support topics.

## Future Enhancements

- Add more customer support topics and response categories.
- Improve keyword recognition for regional languages.
- Add voice input and output functionality.
- Improve chatbot response accuracy.
- Add conversation context and more advanced support features.
- Enhance the user interface and mobile responsiveness.


## License and Model Usage

The NLLB-200 model has its own license and usage conditions. Review the model's license and usage restrictions before deploying this project commercially.

Model information:

https://huggingface.co/facebook/nllb-200-distilled-600M

## Screenshot:

***Tamil Language Conversation:***

![alt text](screenshot/image.png)