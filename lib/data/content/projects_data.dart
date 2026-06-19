import '../models/models.dart';

final List<Project> allProjects = [
  // ── Beginner Projects ──
  Project(
    id: 'proj_sentiment',
    title: 'Sentiment Analyzer',
    description:
        'Build a text sentiment classifier that determines whether movie reviews are positive or negative. Covers the full ML pipeline from data loading to evaluation.',
    difficulty: 'Beginner',
    concepts: ['Text preprocessing', 'TF-IDF', 'Logistic Regression', 'Model evaluation'],
    architecture:
        'Data Pipeline → Text Preprocessing → Feature Extraction (TF-IDF) → Classification Model → Evaluation\n\nThe pipeline reads raw reviews, cleans the text, converts it to numerical features using TF-IDF, trains a logistic regression classifier, and evaluates performance with precision/recall metrics.',
    steps: [
      const ProjectStep(
        title: '1. Load and Explore the Data',
        description:
            'Start with the IMDB reviews dataset. Understand the data distribution, check for class balance, and read a few examples to understand what "positive" and "negative" look like.',
        code:
            'import pandas as pd\nfrom sklearn.model_selection import train_test_split\n\n# Load IMDB dataset (50,000 reviews)\ndf = pd.read_csv("imdb_reviews.csv")\nprint(f"Total reviews: {len(df)}")\nprint(f"Class distribution:\\n{df[\'sentiment\'].value_counts()}")\nprint(f"\\nSample positive review:\\n{df[df[\'sentiment\']==\'positive\'][\'review\'].iloc[0][:200]}")\n\n# Split data\nX_train, X_test, y_train, y_test = train_test_split(\n    df[\'review\'], df[\'sentiment\'], test_size=0.2, random_state=42\n)',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Preprocess the Text',
        description:
            'Clean the reviews: lowercase, remove HTML tags, strip special characters. Keep it simple — over-processing can hurt more than help with modern models.',
        code:
            'import re\n\ndef clean_review(text):\n    text = re.sub(r\'<[^>]+>\', \'\', text)      # Remove HTML\n    text = text.lower()\n    text = re.sub(r\'[^a-zA-Z\\s]\', \'\', text)  # Letters only\n    text = re.sub(r\'\\s+\', \' \', text).strip()\n    return text\n\nX_train_clean = X_train.apply(clean_review)\nX_test_clean = X_test.apply(clean_review)',
        language: 'python',
      ),
      const ProjectStep(
        title: '3. Extract Features with TF-IDF',
        description:
            'Convert text to numerical vectors using Term Frequency-Inverse Document Frequency. This captures which words are important in each review relative to the entire corpus.',
        code:
            'from sklearn.feature_extraction.text import TfidfVectorizer\n\ntfidf = TfidfVectorizer(max_features=10000, ngram_range=(1, 2))\nX_train_tfidf = tfidf.fit_transform(X_train_clean)\nX_test_tfidf = tfidf.transform(X_test_clean)\n\nprint(f"Vocabulary size: {len(tfidf.vocabulary_)}")\nprint(f"Feature matrix shape: {X_train_tfidf.shape}")',
        language: 'python',
      ),
      const ProjectStep(
        title: '4. Train and Evaluate',
        description:
            'Train a logistic regression classifier and evaluate with appropriate metrics. For binary classification, look at precision, recall, and F1 alongside accuracy.',
        code:
            'from sklearn.linear_model import LogisticRegression\nfrom sklearn.metrics import classification_report, accuracy_score\n\nmodel = LogisticRegression(max_iter=1000)\nmodel.fit(X_train_tfidf, y_train)\n\npredictions = model.predict(X_test_tfidf)\nprint(f"Accuracy: {accuracy_score(y_test, predictions):.3f}")\nprint(classification_report(y_test, predictions))\n\n# Test on new text\ndef predict_sentiment(text):\n    cleaned = clean_review(text)\n    features = tfidf.transform([cleaned])\n    return model.predict(features)[0]\n\nprint(predict_sentiment("This movie was absolutely fantastic!"))\n# Output: positive',
        language: 'python',
      ),
    ],
  ),
  Project(
    id: 'proj_house_prices',
    title: 'House Price Predictor',
    description:
        'Predict house prices using multiple features. Learn the complete regression workflow: EDA, feature engineering, model selection, and evaluation.',
    difficulty: 'Beginner',
    concepts: ['Exploratory Data Analysis', 'Feature engineering', 'Linear Regression', 'Random Forest', 'Model comparison'],
    architecture:
        'EDA → Feature Engineering → Model Training (Linear Reg + Random Forest) → Model Comparison → Best Model Selection\n\nThis project follows the standard ML workflow. Start by understanding the data, engineer meaningful features, train multiple models, and pick the best one based on validation metrics.',
    steps: [
      const ProjectStep(
        title: '1. Explore the Data',
        description: 'Understand distributions, correlations, and data quality before touching any model.',
        code:
            'import pandas as pd\nimport matplotlib.pyplot as plt\n\ndf = pd.read_csv("houses.csv")\nprint(df.describe())\nprint(f"\\nMissing values:\\n{df.isnull().sum()}")\n\n# Correlation with target\ncorr = df.corr()["price"].sort_values(ascending=False)\nprint(f"\\nTop correlations with price:\\n{corr.head(10)}")',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Engineer Features',
        description: 'Create new features that capture meaningful information the raw data doesn\'t express directly.',
        code:
            '# Create meaningful features\ndf["price_per_sqft"] = df["price"] / df["sqft_living"]\ndf["total_rooms"] = df["bedrooms"] + df["bathrooms"]\ndf["house_age"] = 2024 - df["yr_built"]\ndf["was_renovated"] = (df["yr_renovated"] > 0).astype(int)\n\n# Handle missing values\ndf["sqft_basement"].fillna(0, inplace=True)',
        language: 'python',
      ),
      const ProjectStep(
        title: '3. Train and Compare Models',
        description: 'Train multiple models and compare their performance. Always start simple and add complexity only if needed.',
        code:
            'from sklearn.linear_model import LinearRegression\nfrom sklearn.ensemble import RandomForestRegressor\nfrom sklearn.metrics import mean_absolute_error, r2_score\n\nmodels = {\n    "Linear Regression": LinearRegression(),\n    "Random Forest": RandomForestRegressor(n_estimators=100, random_state=42)\n}\n\nfor name, model in models.items():\n    model.fit(X_train, y_train)\n    preds = model.predict(X_test)\n    mae = mean_absolute_error(y_test, preds)\n    r2 = r2_score(y_test, preds)\n    print(f"{name}: MAE=\${mae:,.0f}, R²={r2:.3f}")',
        language: 'python',
      ),
    ],
  ),

  // ── Intermediate Projects ──
  Project(
    id: 'proj_image_classifier',
    title: 'Image Classifier with Transfer Learning',
    description:
        'Build a custom image classifier using a pre-trained ResNet model. Fine-tune it on your own dataset with as few as 200 images.',
    difficulty: 'Intermediate',
    concepts: ['Transfer Learning', 'CNNs', 'Data Augmentation', 'Fine-tuning', 'PyTorch'],
    architecture:
        'Pre-trained ResNet50 → Freeze Backbone → Replace Classifier Head → Data Augmentation Pipeline → Fine-tune → Evaluate\n\nLeverage ImageNet pre-training to build accurate classifiers with limited data. The key insight: lower layers learn universal visual features, so we only need to train the task-specific top layers.',
    steps: [
      const ProjectStep(
        title: '1. Set Up Data Pipeline',
        description: 'Create a data loading pipeline with augmentation. Augmentation is crucial when you have limited data — it artificially expands your training set.',
        code:
            'import torchvision.transforms as transforms\nfrom torchvision.datasets import ImageFolder\nfrom torch.utils.data import DataLoader\n\ntrain_transform = transforms.Compose([\n    transforms.RandomResizedCrop(224),\n    transforms.RandomHorizontalFlip(),\n    transforms.RandomRotation(15),\n    transforms.ColorJitter(brightness=0.2, contrast=0.2),\n    transforms.ToTensor(),\n    transforms.Normalize([0.485, 0.456, 0.406], [0.229, 0.224, 0.225])\n])\n\ntrain_dataset = ImageFolder("data/train", transform=train_transform)\ntrain_loader = DataLoader(train_dataset, batch_size=32, shuffle=True)',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Build the Model',
        description: 'Load a pre-trained ResNet50, freeze its layers, and replace the classification head for your specific task.',
        code:
            'import torchvision.models as models\nimport torch.nn as nn\n\nmodel = models.resnet50(weights=models.ResNet50_Weights.IMAGENET1K_V2)\n\n# Freeze all pre-trained layers\nfor param in model.parameters():\n    param.requires_grad = False\n\n# Replace classifier for our task\nnum_classes = len(train_dataset.classes)\nmodel.fc = nn.Sequential(\n    nn.Dropout(0.4),\n    nn.Linear(2048, 512),\n    nn.ReLU(),\n    nn.Dropout(0.2),\n    nn.Linear(512, num_classes)\n)\n\nprint(f"Classes: {train_dataset.classes}")\nprint(f"Model ready for {num_classes}-class classification")',
        language: 'python',
      ),
      const ProjectStep(
        title: '3. Train and Evaluate',
        description: 'Train only the new classification head. Monitor validation loss to prevent overfitting.',
        code:
            'import torch\nimport torch.optim as optim\n\ncriterion = nn.CrossEntropyLoss()\noptimizer = optim.Adam(model.fc.parameters(), lr=0.001)\n\nfor epoch in range(20):\n    model.train()\n    running_loss = 0.0\n    correct = 0\n    total = 0\n    \n    for images, labels in train_loader:\n        optimizer.zero_grad()\n        outputs = model(images)\n        loss = criterion(outputs, labels)\n        loss.backward()\n        optimizer.step()\n        \n        running_loss += loss.item()\n        _, predicted = outputs.max(1)\n        total += labels.size(0)\n        correct += predicted.eq(labels).sum().item()\n    \n    acc = 100. * correct / total\n    print(f"Epoch {epoch+1}: Loss={running_loss/len(train_loader):.4f}, Acc={acc:.1f}%")',
        language: 'python',
      ),
    ],
  ),
  Project(
    id: 'proj_chatbot',
    title: 'AI Chatbot with LLM API',
    description:
        'Build a context-aware chatbot using OpenAI\'s API. Includes conversation memory, system prompts, and streaming responses.',
    difficulty: 'Intermediate',
    concepts: ['LLM APIs', 'Prompt Engineering', 'Conversation History', 'Streaming', 'Python'],
    architecture:
        'User Input → Conversation Manager → System Prompt + History → LLM API Call → Streaming Response → UI\n\nThe chatbot maintains conversation context through a message history list. Each user message and assistant response is appended, giving the model context for follow-up questions.',
    steps: [
      const ProjectStep(
        title: '1. Set Up the Conversation Manager',
        description: 'Create a class that manages conversation history and interacts with the LLM API.',
        code:
            'import openai\n\nclass Chatbot:\n    def __init__(self, system_prompt, model="gpt-4"):\n        self.client = openai.OpenAI()\n        self.model = model\n        self.messages = [\n            {"role": "system", "content": system_prompt}\n        ]\n    \n    def chat(self, user_message):\n        self.messages.append({"role": "user", "content": user_message})\n        \n        response = self.client.chat.completions.create(\n            model=self.model,\n            messages=self.messages,\n            temperature=0.7,\n            max_tokens=500\n        )\n        \n        assistant_message = response.choices[0].message.content\n        self.messages.append({"role": "assistant", "content": assistant_message})\n        return assistant_message\n    \n    def reset(self):\n        self.messages = [self.messages[0]]  # Keep system prompt',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Add Streaming Support',
        description: 'Stream responses token-by-token for a more responsive user experience.',
        code:
            'def chat_stream(self, user_message):\n    self.messages.append({"role": "user", "content": user_message})\n    \n    stream = self.client.chat.completions.create(\n        model=self.model,\n        messages=self.messages,\n        temperature=0.7,\n        stream=True\n    )\n    \n    full_response = ""\n    for chunk in stream:\n        if chunk.choices[0].delta.content:\n            token = chunk.choices[0].delta.content\n            full_response += token\n            print(token, end="", flush=True)\n    \n    self.messages.append({"role": "assistant", "content": full_response})\n    print()  # New line after streaming\n    return full_response',
        language: 'python',
      ),
    ],
  ),

  // ── Advanced Projects ──
  Project(
    id: 'proj_rag',
    title: 'RAG System (Retrieval-Augmented Generation)',
    description:
        'Build a system that answers questions about your documents. Combines vector search with LLM generation for accurate, grounded responses.',
    difficulty: 'Advanced',
    concepts: ['Embeddings', 'Vector Databases', 'Semantic Search', 'LLM APIs', 'Chunking strategies'],
    architecture:
        'Documents → Chunking → Embedding → Vector Store → Query Embedding → Similarity Search → Context + Question → LLM → Answer\n\nRAG solves hallucination by grounding LLM responses in actual documents. Instead of relying on the model\'s training data, you retrieve relevant passages and include them as context.',
    steps: [
      const ProjectStep(
        title: '1. Document Processing Pipeline',
        description: 'Split documents into chunks and create embeddings. Chunk size affects retrieval quality — too small and you lose context, too large and you dilute relevance.',
        code:
            'from sentence_transformers import SentenceTransformer\nimport numpy as np\n\ndef chunk_text(text, chunk_size=500, overlap=50):\n    """Split text into overlapping chunks."""\n    words = text.split()\n    chunks = []\n    for i in range(0, len(words), chunk_size - overlap):\n        chunk = " ".join(words[i:i + chunk_size])\n        chunks.append(chunk)\n    return chunks\n\n# Create embeddings\nembedder = SentenceTransformer("all-MiniLM-L6-v2")\n\ndocuments = load_your_documents()  # Your PDF/text files\nall_chunks = []\nall_embeddings = []\n\nfor doc in documents:\n    chunks = chunk_text(doc.text)\n    embeddings = embedder.encode(chunks)\n    all_chunks.extend(chunks)\n    all_embeddings.extend(embeddings)\n\nembedding_matrix = np.array(all_embeddings)',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Semantic Search',
        description: 'Find the most relevant chunks for a user\'s question using cosine similarity between embeddings.',
        code:
            'from sklearn.metrics.pairwise import cosine_similarity\n\ndef search(query, top_k=3):\n    """Find most relevant document chunks."""\n    query_embedding = embedder.encode([query])\n    similarities = cosine_similarity(query_embedding, embedding_matrix)[0]\n    top_indices = similarities.argsort()[-top_k:][::-1]\n    \n    results = []\n    for idx in top_indices:\n        results.append({\n            "text": all_chunks[idx],\n            "score": similarities[idx]\n        })\n    return results',
        language: 'python',
      ),
      const ProjectStep(
        title: '3. Generate Grounded Answers',
        description: 'Combine retrieved context with the user\'s question and send to the LLM. The system prompt instructs the model to answer only based on the provided context.',
        code:
            'def answer_question(question):\n    # Retrieve relevant context\n    context_chunks = search(question, top_k=3)\n    context = "\\n\\n".join([c["text"] for c in context_chunks])\n    \n    response = client.chat.completions.create(\n        model="gpt-4",\n        messages=[\n            {"role": "system", "content": \n             "Answer based ONLY on the provided context. "\n             "If the answer isn\'t in the context, say so."},\n            {"role": "user", "content": \n             f"Context:\\n{context}\\n\\nQuestion: {question}"}\n        ]\n    )\n    return response.choices[0].message.content\n\n# Usage\nanswer = answer_question("What is our refund policy?")\nprint(answer)',
        language: 'python',
      ),
    ],
  ),
  Project(
    id: 'proj_mlops',
    title: 'End-to-End MLOps Pipeline',
    description:
        'Build a production ML system with automated training, evaluation, deployment, and monitoring. The full lifecycle.',
    difficulty: 'Advanced',
    concepts: ['MLOps', 'Docker', 'FastAPI', 'Model Registry', 'Monitoring', 'CI/CD'],
    architecture:
        'Data Ingestion → Feature Store → Training Pipeline → Model Registry → A/B Testing → API Serving → Monitoring Dashboard\n\nThis project teaches the real-world skills that separate ML researchers from ML engineers. It\'s not about building the fanciest model — it\'s about building a reliable system.',
    steps: [
      const ProjectStep(
        title: '1. Create a Model Serving API',
        description: 'Wrap your trained model in a FastAPI application. This is the standard way to serve ML models in production.',
        code:
            'from fastapi import FastAPI\nfrom pydantic import BaseModel\nimport joblib\nimport numpy as np\n\napp = FastAPI(title="ML Model API")\nmodel = joblib.load("model.pkl")\nscaler = joblib.load("scaler.pkl")\n\nclass PredictionRequest(BaseModel):\n    features: list[float]\n\nclass PredictionResponse(BaseModel):\n    prediction: float\n    confidence: float\n\n@app.post("/predict", response_model=PredictionResponse)\nasync def predict(request: PredictionRequest):\n    X = np.array(request.features).reshape(1, -1)\n    X_scaled = scaler.transform(X)\n    prediction = model.predict(X_scaled)[0]\n    confidence = model.predict_proba(X_scaled).max()\n    return PredictionResponse(\n        prediction=float(prediction),\n        confidence=float(confidence)\n    )',
        language: 'python',
      ),
      const ProjectStep(
        title: '2. Containerize with Docker',
        description: 'Package the API and model in a Docker container for reproducible deployment.',
        code:
            'FROM python:3.11-slim\n\nWORKDIR /app\nCOPY requirements.txt .\nRUN pip install --no-cache-dir -r requirements.txt\n\nCOPY model.pkl scaler.pkl ./\nCOPY app.py .\n\nEXPOSE 8000\nCMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]',
        language: 'dockerfile',
      ),
      const ProjectStep(
        title: '3. Add Monitoring',
        description: 'Track model performance and detect drift in production. This is where most ML projects fail — they deploy and forget.',
        code:
            'import logging\nfrom datetime import datetime\n\nclass ModelMonitor:\n    def __init__(self):\n        self.predictions = []\n        self.logger = logging.getLogger("model_monitor")\n    \n    def log_prediction(self, features, prediction, latency_ms):\n        record = {\n            "timestamp": datetime.utcnow().isoformat(),\n            "features": features,\n            "prediction": prediction,\n            "latency_ms": latency_ms\n        }\n        self.predictions.append(record)\n        \n        # Alert on anomalies\n        if latency_ms > 500:\n            self.logger.warning(f"High latency: {latency_ms}ms")\n    \n    def check_drift(self, window=1000):\n        recent = self.predictions[-window:]\n        preds = [r["prediction"] for r in recent]\n        mean_pred = sum(preds) / len(preds)\n        # Compare against training distribution\n        if abs(mean_pred - self.training_mean) > 2 * self.training_std:\n            self.logger.error("ALERT: Model drift detected!")',
        language: 'python',
      ),
    ],
  ),
];

/// Get projects by difficulty
List<Project> getProjectsByDifficulty(String difficulty) {
  return allProjects.where((p) => p.difficulty == difficulty).toList();
}
