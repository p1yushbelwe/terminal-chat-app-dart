# Terminal Chat App (Dart)

A lightweight chat application written entirely in Dart. This project connects multiple terminal clients to a local, embedded server using socket connections. To make the experience feel native and familiar, it features a custom terminal UI complete with color encoding.

## 📋 Prerequisites

Before you begin, you will need to have the [Dart SDK](https://dart.dev/get-dart/archive) installed on your machine. Once installed, be sure to add the Dart SDK to your system's PATH. You will also need a code editor, such as [Visual Studio Code](https://code.visualstudio.com/download).

## 🚀 Installation & Setup

Follow these steps to get the chat server and clients running on your local machine.

**1. Clone the repository**
```bash
git clone https://github.com/p1yushbelwe/terminal-chat-app-dart
```

**2. Navigate to the project directory**
```bash
cd terminal-chat-app-dart
```

**3. Start the server**
```bash
dart run
```

## 💻 Usage

Once you run the start command, the server will compile and initialize. You should see an output similar to this in your terminal:

```text
Building package executable... (1.5s)
Built dart_terminal_chat_app:dart_terminal_chat_app.
Press Enter to spawn clients...
Server running on port 3000
```

From here, simply **press the Enter key** in your terminal to spawn a new local client instance. 

> **Note:** The application currently supports spawning up to 4 concurrent clients.

