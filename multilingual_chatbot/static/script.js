const chatForm = document.getElementById("chatForm");
const messageInput = document.getElementById("messageInput");
const chatWindow = document.getElementById("chatWindow");
const sendButton = document.getElementById("sendButton");
const languageSelect = document.getElementById("language");
const clearButton = document.getElementById("clearButton");
const welcomeMessage = document.getElementById("welcomeMessage");

let hasMessages = false;

// ----------------------------------
// CREATE CHAT MESSAGE
// ----------------------------------

function addMessage(text, sender) {
  const bubble = document.createElement("div");

  bubble.classList.add("bubble");

  bubble.classList.add(sender === "user" ? "user-message" : "bot-message");

  bubble.textContent = text;

  chatWindow.appendChild(bubble);

  chatWindow.scrollTop = chatWindow.scrollHeight;

  return bubble;
}

// ----------------------------------
// SEND MESSAGE
// ----------------------------------

chatForm.addEventListener("submit", async (event) => {
  event.preventDefault();

  const text = messageInput.value.trim();

  if (!text || sendButton.disabled) {
    return;
  }

  // Remove welcome message when chatting starts

  if (!hasMessages) {
    welcomeMessage.remove();

    hasMessages = true;
  }

  // Display user message

  addMessage(text, "user");

  messageInput.value = "";

  sendButton.disabled = true;

  const loadingMessage = addMessage("Typing...", "bot");

  try {
    const response = await fetch("/chat", {
      method: "POST",

      headers: {
        "Content-Type": "application/json",
      },

      body: JSON.stringify({
        message: text,

        language: languageSelect.value,
      }),
    });

    const data = await response.json();

    if (!response.ok) {
      throw new Error(
        data.error || data.response || "Unable to process message",
      );
    }

    // Display chatbot response

    loadingMessage.textContent = data.response;
  } catch (error) {
    console.error("Chat error:", error);

    loadingMessage.textContent =
      "Sorry! Something went wrong. Please try again.";
  } finally {
    sendButton.disabled = false;

    messageInput.focus();

    chatWindow.scrollTop = chatWindow.scrollHeight;
  }
});

// ----------------------------------
// CHANGE LANGUAGE
// ----------------------------------

languageSelect.addEventListener("change", () => {
  // Language changes apply to the next message.
  // Existing messages remain unchanged.

  console.log("Selected language:", languageSelect.value);
});

// ----------------------------------
// CLEAR CONVERSATION
// ----------------------------------

clearButton.addEventListener("click", () => {
  const confirmed = confirm(
    "Are you sure you want to clear this conversation?",
  );

  if (!confirmed) {
    return;
  }

  // Remove all chat messages

  chatWindow.innerHTML = "";

  // Reset chat state

  hasMessages = false;

  // Create welcome message again

  const welcome = document.createElement("div");

  welcome.id = "welcomeMessage";

  welcome.className = "bubble bot-message";

  welcome.textContent = "Welcome! How can I help you?";

  chatWindow.appendChild(welcome);

  // Update welcome message reference

  window.currentWelcome = welcome;

  messageInput.focus();
});
