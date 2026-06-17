const express = require('express');
const cors = require('cors');
const admin = require('firebase-admin');

const app = express();
app.use(cors());
app.use(express.json());

const serviceAccount = require("./serviceAccountKey.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const db = admin.firestore();
const WORDS_COLLECTION = 'words';

app.get('/words', async (req, res) => {
  try {
    const snapshot = await db.collection(WORDS_COLLECTION).orderBy('createdAt', 'desc').get();
    const words = [];
    
    snapshot.forEach(doc => {
      const data = doc.data();
      words.push({
        id: doc.id,
        word: data.word,
        meaning: data.meaning,
        translation: data.translation
      });
    });

    return res.status(200).json(words);
  } catch (error) {
    console.error("Error fetching words:", error);
    return res.status(500).json({ error: "Failed to retrieve words" });
  }
});
app.post('/words', async (req, res) => {
  try {
    const { word, meaning, translation } = req.body;

    if (!word || !meaning || !translation) {
      return res.status(400).json({ error: "Word, meaning, and translation are required fields." });
    }

    const newWord = {
      word: word.trim(),
      meaning: meaning.trim(),
      translation: translation.trim(),
      createdAt: admin.firestore.FieldValue.serverTimestamp()
    };

    const docRef = await db.collection(WORDS_COLLECTION).add(newWord);
    
    return res.status(201).json({
      id: docRef.id,
      ...newWord
    });
  } catch (error) {
    console.error("Error saving word:", error);
    return res.status(500).json({ error: "Failed to save word" });
  }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});