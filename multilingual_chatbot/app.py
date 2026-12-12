
from flask import Flask, render_template, request, jsonify
from transformers import AutoModelForSeq2SeqLM, AutoTokenizer
import torch

app = Flask(__name__)


class MultilingualChatbot:

    def __init__(self):

        model_name = "facebook/nllb-200-distilled-600M"

        print("Loading Hugging Face translation model...")

        self.tokenizer = AutoTokenizer.from_pretrained(model_name)

        self.model = AutoModelForSeq2SeqLM.from_pretrained(
            model_name
        )

        self.device = "cuda" if torch.cuda.is_available() else "cpu"
        self.model.to(self.device)

        # NLLB language codes
        self.language_codes = {
            "English": "eng_Latn",
            "Tamil": "tam_Taml",
            "Hindi": "hin_Deva",
            "Telugu": "tel_Telu",
            "Malayalam": "mal_Mlym",
            "Kannada": "kan_Knda",
            "Bengali": "ben_Beng",
            "Marathi": "mar_Deva",
            "Gujarati": "guj_Gujr",
            "Punjabi": "pan_Guru",
            "Odia": "ory_Orya",
            "Assamese": "asm_Beng"
        }

        print("Translation model loaded successfully!")

    def translate(self, text, source_language, target_language):

        if not text or source_language == target_language:
            return text

        src_code = self.language_codes[source_language]
        target_code = self.language_codes[target_language]

        self.tokenizer.src_lang = src_code

        inputs = self.tokenizer(
            text,
            return_tensors="pt",
            padding=True,
            truncation=True
        ).to(self.device)

        forced_bos_token_id = self.tokenizer.convert_tokens_to_ids(
            target_code
        )

        with torch.no_grad():

            translated_tokens = self.model.generate(
                **inputs,
                forced_bos_token_id=forced_bos_token_id,
                max_length=256,
                num_beams=4
            )

        translated_text = self.tokenizer.batch_decode(
            translated_tokens,
            skip_special_tokens=True
        )[0]

        return translated_text

    def get_response(self, message):

        message = message.lower()

        if any(word in message for word in [
            "hello", "hi", "hey", "வணக்கம்", "नमस्ते"
        ]):
            return (
                "Hello! How can I help you today?"
            )

        elif any(word in message for word in [
            "product", "products", "விளைபொருள்"
        ]):
            return (
                "Our product comes with a 30-day warranty. "
                "What specific information do you need?"
            )

        elif any(word in message for word in [
            "price", "pricing", "cost"
        ]):
            return (
                "Our pricing starts at $9.99 per month. "
                "Would you like to know about our different plans?"
            )

        elif any(word in message for word in [
            "contact", "support", "email", "phone"
        ]):
            return (
                "You can reach our support team at "
                "support@example.com or call us at 1-800-123-4567."
            )

        else:
            return (
                "I'm not sure about that. "
                "Could you please rephrase your question?"
            )


# Initialize chatbot once
translation_bot = MultilingualChatbot()


@app.route("/")
def index():

    return render_template(
        "index.html",
        languages=list(translation_bot.language_codes.keys())
    )


@app.route("/chat", methods=["POST"])
def chat():

    try:

        data = request.get_json()

        user_message = data.get("message", "").strip()
        user_language = data.get("language", "English")

        if not user_message:
            return jsonify({"response": "Please enter a message."})

        if user_language not in translation_bot.language_codes:
            return jsonify({"response": "Invalid language selected."}), 400

        # Translate user message into English
        if user_language != "English":

            english_message = translation_bot.translate(
                user_message,
                user_language,
                "English"
            )

        else:
            english_message = user_message

        # Generate rule-based response
        response = translation_bot.get_response(english_message)

        # Translate response into selected language
        if user_language != "English":

            response = translation_bot.translate(
                response,
                "English",
                user_language
            )

        return jsonify({"response": response})

    except Exception as e:

        print("Chatbot error:", str(e))

        return jsonify({
            "response": "Sorry, something went wrong. Please try again."
        }), 500


if __name__ == "__main__":
    app.run(debug=True)
