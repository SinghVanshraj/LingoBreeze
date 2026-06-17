# LingoBreeze – Save a New Word

[cite_start]A polished single-feature implementation for the LingoBreeze language-learning application[cite: 1, 3]. [cite_start]This project provides a clean workflow for users to save custom vocabulary words they want to learn later and view their saved words dynamically[cite: 4].

---

## 📁 Repository Structure

[cite_start]As required by the assignment guidelines, the workspace is cleanly split into frontend, backend, and documentation modules[cite: 82, 83]:

```text
LingoBreeze/
├── flutter-app/     # The Flutter client-side mobile application module [cite: 83, 84]
├── backend/         # The Node.js Express & Firebase Admin SDK server [cite: 83, 85]
└── README.md        # Project setup and documentation (this file) [cite: 83, 86]
```
✨ Features Implemented

   - My Vocabulary Screen: A unified UI layout built with Flutter that handles the complete application lifecycle.  

        Empty State: Cleanly prompts users with "You haven't saved any words yet" alongside an interactive entry hook.  

        Loading State: Smooth visual indicators during network fetches.  

        Error State: Informs the user safely if the network or database fails to respond.  

        Filled State: Renders cards clearly showing the Word, Meaning, and Translation.  

   - Create Word Flow: Built utilizing a Modal Bottom Sheet mechanism that collects user data inputs seamlessly.  

   - Input Validation: Requires all fields (Word, Meaning, and Translation) to be filled before executing remote writes.

🛠️ Architecture & Tech Stack

   - Frontend: Flutter utilizing a modular Clean Architecture layer split.  

   - Backend: Node.js + Express web server running custom REST APIs.  

        GET /words — Retrieves sorted vocabulary entries.  

        POST /words — Validates and commits records to Cloud Firestore.  

   - Database: Google Cloud Firestore via Firebase Admin SDK for persistent, secure cloud data storage


  🚀 Getting Started
1. Backend Server Setup

  1.  Open a terminal and navigate to the backend directory:
      ```
      cd backend
      ```

  3.  Install the required Node packages:
      ```
      npm install
      ```

  5.  Generate and download a private account key from your Firebase Project Settings > Service accounts dashboard.
      Place that downloaded file inside the backend/ folder and name it exactly:
      ```
      serviceAccountKey.json
      ```
  7.  Fire up your Node server:
      ```
      npm start
      ```
  The console should output: Server is running on port 3000.

2. Flutter Mobile Setup

    1. Ensure your backend server is actively running in its own terminal window.

    2. Open a separate terminal window and verify your repository base network pointer addresses are configured to route through the Android Emulator alias (http://10.0.2.2:3000).

    3. Run the application onto your emulator or testing hardware device:
       ```
       flutter run
       ```
