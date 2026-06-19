import 'package:flutter/material.dart';
import '../models/models.dart';

/// All learning modules with rich, human-written content.
/// Each module contains structured lessons covering AI/ML topics
/// from beginner to advanced level.
final List<LearningModule> allModules = [
  _moduleAIFundamentals,
  _modulePythonForAI,
  _moduleDataPreprocessing,
  _moduleMachineLearning,
  _moduleDeepLearning,
  _moduleNLP,
  _moduleComputerVision,
  _moduleAIEthics,
];

// ─────────────────────────────────────────────
// MODULE 1: AI Fundamentals
// ─────────────────────────────────────────────
final _moduleAIFundamentals = LearningModule(
  id: 'mod_ai_fundamentals',
  title: 'AI Fundamentals',
  description: 'Understand what AI really is, how it evolved, and where it\'s headed.',
  icon: Icons.psychology_outlined,
  colorIndex: 0,
  category: 'Fundamentals',
  difficulty: 'Beginner',
  lessons: [
    Lesson(
      id: 'les_what_is_ai',
      moduleId: 'mod_ai_fundamentals',
      title: 'What is Artificial Intelligence?',
      subtitle: 'Beyond the buzzwords — what AI actually means',
      estimatedMinutes: 12,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Defining Intelligence in Machines',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Artificial Intelligence is the field of computer science focused on building systems that can perform tasks which typically require human intelligence. But here\'s the thing most tutorials get wrong — AI isn\'t magic, and it isn\'t sentient. It\'s applied mathematics and clever engineering.\n\nAt its core, AI is about pattern recognition. When you train an AI model, you\'re teaching a mathematical function to find patterns in data and make predictions based on those patterns. That\'s it. Everything else — the impressive chatbots, the self-driving cars, the image generators — is built on this foundation.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'The Three Types of AI',
        ),
        const ContentSection(
          type: 'text',
          content:
              'AI researchers generally think about three categories of artificial intelligence, though only one exists today:',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'Narrow AI (ANI) — This is what we have today. Systems designed for specific tasks: translating languages, recognizing faces, playing chess. Your phone\'s voice assistant is narrow AI. It\'s incredibly good at what it does, but ask it to cook dinner and it\'s useless.',
            'General AI (AGI) — A hypothetical system with human-level reasoning across all domains. It would learn, adapt, and transfer knowledge like a person. We\'re not close to this, despite what headlines suggest.',
            'Super AI (ASI) — Beyond human intelligence in every measurable way. This is science fiction territory and the subject of many philosophical debates.',
          ],
        ),
        const ContentSection(
          type: 'tip',
          title: 'Real-world perspective',
          content:
              'Every AI product you use today — ChatGPT, Google Translate, Tesla Autopilot — is Narrow AI. They excel at one thing but can\'t generalize. When a chatbot writes poetry, it\'s not "understanding" language; it\'s predicting the next most likely word.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Why AI Matters Now',
        ),
        const ContentSection(
          type: 'text',
          content:
              'AI concepts have existed since the 1950s, so why the explosion now? Three things converged:\n\n1. Data — The internet generates roughly 2.5 quintillion bytes of data every day. AI needs data the way cars need fuel.\n\n2. Compute Power — Modern GPUs can perform trillions of calculations per second. Training a model that would have taken years in 2000 now takes hours.\n\n3. Algorithms — Researchers discovered better training methods. Techniques like dropout, batch normalization, and attention mechanisms made deep learning practical.',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Before diving into code, spend time understanding the problem you\'re solving. The most successful AI practitioners aren\'t the ones who know the fanciest algorithms — they\'re the ones who understand their domain deeply enough to ask the right questions.',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Don\'t confuse automation with intelligence. A rule-based spam filter isn\'t AI — it\'s a set of if-else conditions. True AI learns from data rather than following hardcoded rules.',
        ),
      ],
    ),
    Lesson(
      id: 'les_ml_types',
      moduleId: 'mod_ai_fundamentals',
      title: 'Types of Machine Learning',
      subtitle: 'Supervised, unsupervised, and reinforcement learning explained',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Three Ways Machines Learn',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Machine Learning is the subset of AI where systems learn from data rather than being explicitly programmed. Think of it this way: traditional programming takes rules and data as input and produces answers. ML flips this — it takes data and answers as input, and produces rules.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Supervised Learning',
        ),
        const ContentSection(
          type: 'text',
          content:
              'This is the most common type. You give the model labeled examples — inputs paired with correct outputs — and it learns the mapping between them.\n\nImagine teaching a child to identify animals. You show them photos and say "this is a cat" and "this is a dog." After enough examples, they can identify new cats and dogs they\'ve never seen. That\'s supervised learning.\n\nReal-world uses include email spam detection, medical diagnosis, price prediction, and language translation.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Simple supervised learning: predicting house prices\nfrom sklearn.linear_model import LinearRegression\nimport numpy as np\n\n# Training data: [size_sqft, bedrooms]\nX_train = np.array([[1400, 3], [1600, 3], [1700, 2], [1875, 3], [1100, 2]])\ny_train = np.array([245000, 312000, 279000, 308000, 199000])\n\n# Train the model\nmodel = LinearRegression()\nmodel.fit(X_train, y_train)\n\n# Predict price for a new house\nnew_house = np.array([[1500, 3]])\npredicted_price = model.predict(new_house)\nprint(f"Predicted price: \${predicted_price[0]:,.0f}")',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Unsupervised Learning',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Here, the model gets data without labels and finds hidden structure on its own. It\'s like giving someone a box of mixed coins from different countries and asking them to sort them — they\'ll naturally group by size, color, and markings without being told what each coin is.\n\nUnsupervised learning shines at customer segmentation, anomaly detection, data compression, and recommendation systems.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Reinforcement Learning',
        ),
        const ContentSection(
          type: 'text',
          content:
              'This is learning through trial and error. An agent takes actions in an environment and receives rewards or penalties. Over time, it learns strategies that maximize long-term reward.\n\nThis is how DeepMind\'s AlphaGo learned to beat world champions at Go, and how robots learn to walk. The agent doesn\'t need labeled examples — it discovers winning strategies through experience.',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Choosing the Right Approach',
          content:
              'Start with supervised learning if you have labeled data. Use unsupervised learning to explore and understand your data before building prediction models. Consider reinforcement learning only for sequential decision-making problems with clear reward signals.',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Jumping straight to deep learning when a simple linear regression would do the job. Start simple. If a basic model gets 90% accuracy and a neural network gets 91%, the simpler model is almost always the better choice — it\'s faster, easier to debug, and easier to explain.',
        ),
      ],
    ),
    Lesson(
      id: 'les_ai_history',
      moduleId: 'mod_ai_fundamentals',
      title: 'A Brief History of AI',
      subtitle: 'From Turing to Transformers — the milestones that matter',
      estimatedMinutes: 10,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The Timeline That Shaped Modern AI',
        ),
        const ContentSection(
          type: 'text',
          content:
              'AI didn\'t appear overnight. It went through booms and busts — periods of wild optimism followed by "AI winters" where funding dried up and researchers moved on. Understanding this history helps you see why certain approaches won and others were abandoned.',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            '1950 — Alan Turing publishes "Computing Machinery and Intelligence" and proposes the Turing Test. The question: "Can machines think?"',
            '1956 — The Dartmouth Conference coins the term "Artificial Intelligence." Researchers predicted human-level AI within a generation. They were wildly optimistic.',
            '1957-1969 — The Perceptron, an early neural network, generates excitement. But Minsky and Papert prove its limitations, triggering the first AI winter.',
            '1980s — Expert systems boom. Companies build rule-based AI for specific tasks. But they\'re brittle and expensive to maintain. Second AI winter follows.',
            '1997 — IBM\'s Deep Blue defeats world chess champion Garry Kasparov. A landmark moment, but it\'s brute-force search, not learning.',
            '2012 — AlexNet demolishes the competition in ImageNet. Deep learning is back, and this time it\'s here to stay. GPU computing makes training practical.',
            '2017 — Google publishes "Attention Is All You Need" — the Transformer architecture. This single paper enables GPT, BERT, and the entire modern AI wave.',
            '2022-present — Large Language Models (ChatGPT, Claude, Gemini) reach mainstream adoption. AI becomes a tool millions of people use daily.',
          ],
        ),
        const ContentSection(
          type: 'tip',
          title: 'Key Insight',
          content:
              'The most important lesson from AI history: breakthroughs happen when compute, data, and algorithms align. The ideas behind neural networks existed for decades — they just needed faster hardware and bigger datasets to become practical.',
        ),
      ],
    ),
    Lesson(
      id: 'les_ai_landscape',
      moduleId: 'mod_ai_fundamentals',
      title: 'The Modern AI Landscape',
      subtitle: 'Tools, frameworks, and ecosystems you should know',
      estimatedMinutes: 10,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Navigating the AI Ecosystem',
        ),
        const ContentSection(
          type: 'text',
          content:
              'The AI ecosystem can feel overwhelming. New tools appear weekly, and everyone claims theirs is the best. Here\'s a practical overview of what actually matters and what you\'ll use in practice.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Programming Languages',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Python dominates AI and ML. It\'s not the fastest language, but its ecosystem is unmatched. Nearly every AI library, framework, and tutorial uses Python. Learning Python is non-negotiable if you\'re serious about AI.\n\nR is popular in academic statistics but less common in industry. Julia is gaining traction for high-performance computing. But Python is where you should start and likely where you\'ll stay.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Core Libraries',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'NumPy — Foundation for numerical computing. Think of it as supercharged arrays with mathematical operations.',
            'Pandas — Data manipulation and analysis. If you\'re working with tables of data (CSV files, databases), Pandas is essential.',
            'Matplotlib & Seaborn — Data visualization. You\'ll use these constantly to understand your data and present results.',
            'Scikit-learn — Classical ML algorithms in a clean, consistent API. Start here for your first models.',
            'TensorFlow & PyTorch — Deep learning frameworks. PyTorch is more popular in research; TensorFlow is common in production.',
            'Hugging Face Transformers — Pre-trained models for NLP, vision, and more. The fastest way to use state-of-the-art AI.',
          ],
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Don\'t try to learn everything at once. Start with Python → NumPy → Pandas → Scikit-learn. Only move to deep learning frameworks when you understand the fundamentals. Too many beginners jump to TensorFlow on day one and burn out.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 2: Python for AI
// ─────────────────────────────────────────────
final _modulePythonForAI = LearningModule(
  id: 'mod_python_ai',
  title: 'Python for AI',
  description: 'Master the Python skills every AI practitioner needs.',
  icon: Icons.code_rounded,
  colorIndex: 1,
  category: 'Programming',
  difficulty: 'Beginner',
  lessons: [
    Lesson(
      id: 'les_python_basics',
      moduleId: 'mod_python_ai',
      title: 'Python Essentials for AI',
      subtitle: 'Variables, data types, and control flow — the AI-relevant parts',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Why Python for AI?',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Python isn\'t the fastest language, but that doesn\'t matter. AI libraries like NumPy and TensorFlow do the heavy computation in optimized C/C++ under the hood. Python is just the friendly interface you use to direct that power.\n\nWhat makes Python ideal:\n• Clean, readable syntax that prioritizes clarity\n• Massive ecosystem of scientific libraries\n• Interactive development with Jupyter notebooks\n• Strong community and abundant resources',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Data Types That Matter in AI',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Numbers — you\'ll work with these constantly\nlearning_rate = 0.001        # float: model hyperparameter\nepochs = 100                 # int: training iterations\naccuracy = 0.9543            # float: model performance\n\n# Strings — for text processing and NLP\nsentence = "Machine learning is pattern recognition"\ntokens = sentence.lower().split()  # [\'machine\', \'learning\', ...]\n\n# Lists — flexible ordered collections\nscores = [0.85, 0.91, 0.88, 0.93, 0.90]\navg_score = sum(scores) / len(scores)  # 0.894\n\n# Dictionaries — key-value pairs, used everywhere\nmodel_config = {\n    "layers": [128, 64, 32],\n    "activation": "relu",\n    "dropout": 0.3,\n    "optimizer": "adam"\n}',
        ),
        const ContentSection(
          type: 'heading',
          content: 'List Comprehensions — Your Best Friend',
        ),
        const ContentSection(
          type: 'text',
          content:
              'List comprehensions are a Python feature you\'ll use constantly in data work. They let you transform data in a single line.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Traditional loop\nsquared = []\nfor x in range(10):\n    squared.append(x ** 2)\n\n# List comprehension — same result, cleaner\nsquared = [x ** 2 for x in range(10)]\n\n# Filter + transform in one shot\ndata = [1, -2, 3, -4, 5, -6]\npositive_doubled = [x * 2 for x in data if x > 0]  # [2, 6, 10]\n\n# Normalize a list of values to 0-1 range\nvalues = [10, 20, 30, 40, 50]\nmin_v, max_v = min(values), max(values)\nnormalized = [(v - min_v) / (max_v - min_v) for v in values]\n# [0.0, 0.25, 0.5, 0.75, 1.0]',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Use list comprehensions for simple transformations. If the logic gets complex (nested conditions, multiple operations), switch to a regular loop. Readability always trumps cleverness.',
        ),
      ],
    ),
    Lesson(
      id: 'les_numpy',
      moduleId: 'mod_python_ai',
      title: 'NumPy: The Foundation',
      subtitle: 'Arrays, vectorization, and why loops are slow',
      estimatedMinutes: 18,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Why NumPy Changes Everything',
        ),
        const ContentSection(
          type: 'text',
          content:
              'NumPy is the reason Python works for AI. Regular Python lists are slow because each element is a full Python object with overhead. NumPy arrays store raw numbers in contiguous memory, enabling operations that run 50-100x faster.\n\nEvery AI framework — TensorFlow, PyTorch, scikit-learn — is built on NumPy arrays. Understanding NumPy is non-negotiable.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import numpy as np\n\n# Creating arrays\ndata = np.array([1, 2, 3, 4, 5])\nmatrix = np.array([[1, 2, 3], [4, 5, 6], [7, 8, 9]])\nzeros = np.zeros((3, 4))        # 3x4 matrix of zeros\nrandom = np.random.randn(5, 3)  # 5x3 random normal values\n\n# Vectorized operations — no loops needed\ntemps_f = np.array([32, 68, 95, 212])\ntemps_c = (temps_f - 32) * 5/9   # Converts ALL at once\n# [0, 20, 35, 100]\n\n# This is 100x faster than:\n# temps_c = []\n# for t in temps_f:\n#     temps_c.append((t - 32) * 5/9)',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Reshaping and Indexing',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Reshaping — critical for feeding data into models\nflat = np.arange(12)            # [0, 1, 2, ..., 11]\nmatrix = flat.reshape(3, 4)     # 3 rows, 4 columns\nimage = flat.reshape(2, 2, 3)   # 2x2 image, 3 color channels\n\n# Slicing — grab subsets of your data\ndata = np.array([10, 20, 30, 40, 50])\nfirst_three = data[:3]          # [10, 20, 30]\nlast_two = data[-2:]            # [40, 50]\n\n# Boolean indexing — filter by condition\nscores = np.array([55, 72, 89, 91, 43, 78])\npassing = scores[scores >= 70]   # [72, 89, 91, 78]',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Writing Python loops to process arrays element by element. If you find yourself writing "for i in range(len(array))", stop and think about the vectorized NumPy operation instead. This is the single biggest performance mistake in AI code.',
        ),
      ],
    ),
    Lesson(
      id: 'les_pandas',
      moduleId: 'mod_python_ai',
      title: 'Pandas: Data Wrangling',
      subtitle: 'Loading, cleaning, and transforming real-world data',
      estimatedMinutes: 16,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Working with Tabular Data',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Pandas is the tool you reach for when working with structured data — CSV files, database exports, spreadsheets. It provides DataFrame, a table-like structure that makes data manipulation intuitive.\n\nIn real AI projects, you\'ll spend 60-80% of your time on data preparation. Pandas is how you do it.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import pandas as pd\n\n# Loading data\ndf = pd.read_csv("sales_data.csv")\n\n# Quick overview\nprint(df.shape)        # (1000, 8) — 1000 rows, 8 columns\nprint(df.head())       # First 5 rows\nprint(df.describe())   # Statistical summary\nprint(df.info())       # Data types and missing values\n\n# Selecting columns\nrevenue = df["revenue"]\nsubset = df[["product", "revenue", "quantity"]]\n\n# Filtering rows\nhigh_value = df[df["revenue"] > 1000]\nelectronics = df[df["category"] == "Electronics"]\n\n# Combining filters\nbig_electronics = df[\n    (df["category"] == "Electronics") & \n    (df["revenue"] > 1000)\n]',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Handling Missing Data',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Real-world data is messy. Sensors fail, users skip form fields, records get corrupted. How you handle missing values can make or break your model.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Check for missing values\nprint(df.isnull().sum())  # Count missing per column\n\n# Strategy 1: Drop rows with missing values\ndf_clean = df.dropna()\n\n# Strategy 2: Fill with a sensible default\ndf["age"].fillna(df["age"].median(), inplace=True)\n\n# Strategy 3: Forward-fill time series\ndf["temperature"].fillna(method="ffill", inplace=True)\n\n# Strategy 4: Flag missing values as a feature\ndf["age_missing"] = df["age"].isnull().astype(int)',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Never silently drop missing data without understanding why it\'s missing. Data missing at random is different from data missing because of a systematic issue. For example, if high-income respondents skip the income field, dropping those rows would bias your model.',
        ),
      ],
    ),
    Lesson(
      id: 'les_python_functions',
      moduleId: 'mod_python_ai',
      title: 'Functions and Classes for ML',
      subtitle: 'Writing reusable, testable AI code',
      estimatedMinutes: 14,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Beyond Jupyter Notebooks',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Quick experiments happen in notebooks, but production AI code uses proper functions and classes. This isn\'t about being pedantic — well-structured code is easier to debug, test, and iterate on.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'def preprocess_features(df, numeric_cols, categorical_cols):\n    """Clean and transform features for model training.\n    \n    Args:\n        df: Raw DataFrame\n        numeric_cols: Columns to scale\n        categorical_cols: Columns to one-hot encode\n    \n    Returns:\n        Processed DataFrame ready for model input\n    """\n    result = df.copy()\n    \n    # Scale numeric features to 0-1 range\n    for col in numeric_cols:\n        min_val = result[col].min()\n        max_val = result[col].max()\n        result[col] = (result[col] - min_val) / (max_val - min_val)\n    \n    # One-hot encode categorical features\n    result = pd.get_dummies(result, columns=categorical_cols)\n    \n    return result',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'class ModelPipeline:\n    """A complete ML pipeline: preprocess, train, evaluate."""\n    \n    def __init__(self, model, scaler=None):\n        self.model = model\n        self.scaler = scaler\n        self.is_trained = False\n    \n    def train(self, X, y):\n        if self.scaler:\n            X = self.scaler.fit_transform(X)\n        self.model.fit(X, y)\n        self.is_trained = True\n    \n    def predict(self, X):\n        if not self.is_trained:\n            raise ValueError("Model hasn\'t been trained yet")\n        if self.scaler:\n            X = self.scaler.transform(X)\n        return self.model.predict(X)\n    \n    def evaluate(self, X, y):\n        predictions = self.predict(X)\n        accuracy = (predictions == y).mean()\n        return {"accuracy": accuracy}',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Fitting the scaler on the entire dataset (including test data). This causes data leakage — your model has "seen" information about the test set through the scaling parameters. Always fit the scaler on training data only, then use transform() on test data.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 3: Data & Preprocessing
// ─────────────────────────────────────────────
final _moduleDataPreprocessing = LearningModule(
  id: 'mod_data_preprocessing',
  title: 'Data & Preprocessing',
  description: 'Clean, transform, and prepare data for training models.',
  icon: Icons.storage_rounded,
  colorIndex: 2,
  category: 'Data',
  difficulty: 'Beginner',
  lessons: [
    Lesson(
      id: 'les_data_types',
      moduleId: 'mod_data_preprocessing',
      title: 'Understanding Your Data',
      subtitle: 'Structured vs unstructured, features, and labels',
      estimatedMinutes: 12,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Data is the Fuel of AI',
        ),
        const ContentSection(
          type: 'text',
          content:
              'The quality of your AI model is directly proportional to the quality of your data. No algorithm, no matter how sophisticated, can overcome garbage data. This lesson covers how to understand, evaluate, and prepare the data that feeds your models.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Structured vs Unstructured Data',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Structured data fits neatly into rows and columns — think spreadsheets, databases, and CSV files. Each row is a sample, each column is a feature. This is the bread and butter of classical machine learning.\n\nUnstructured data is everything else: images, text, audio, video. Deep learning was the breakthrough that made working with unstructured data practical. A single image might be 224×224×3 = 150,528 raw numbers representing pixel values.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Features and Labels',
        ),
        const ContentSection(
          type: 'text',
          content:
              'In supervised learning, your data has two parts:\n\n• Features (X) — The input variables your model uses to make predictions. For house price prediction, features might include square footage, number of bedrooms, and location.\n\n• Labels (y) — The output variable you\'re trying to predict. In our example, the label is the sale price.\n\nChoosing the right features is often more important than choosing the right algorithm.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Features vs Labels in practice\nimport pandas as pd\n\ndf = pd.read_csv("houses.csv")\n\n# Features: everything the model uses to predict\nfeatures = ["sqft", "bedrooms", "bathrooms", "age", "garage"]\nX = df[features]\n\n# Label: what we\'re trying to predict\ny = df["price"]\n\nprint(f"Features shape: {X.shape}")  # (500, 5)\nprint(f"Labels shape: {y.shape}")    # (500,)',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Always explore your data before modeling. Use df.describe(), histograms, and scatter plots. Understanding distributions, outliers, and correlations will save you hours of debugging later.',
        ),
      ],
    ),
    Lesson(
      id: 'les_feature_engineering',
      moduleId: 'mod_data_preprocessing',
      title: 'Feature Engineering',
      subtitle: 'Creating meaningful inputs from raw data',
      estimatedMinutes: 16,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The Art of Feature Engineering',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Feature engineering is the process of creating new input variables from your existing data that better represent the underlying problem. It\'s often called "the secret sauce" of practical machine learning because it can dramatically improve model performance without changing the algorithm.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Raw data: timestamps and transaction amounts\ndf["hour"] = df["timestamp"].dt.hour\ndf["day_of_week"] = df["timestamp"].dt.dayofweek\ndf["is_weekend"] = df["day_of_week"].isin([5, 6]).astype(int)\ndf["month"] = df["timestamp"].dt.month\n\n# Create interaction features\ndf["price_per_sqft"] = df["price"] / df["sqft"]\ndf["room_ratio"] = df["bedrooms"] / df["total_rooms"]\n\n# Binning continuous variables\ndf["age_group"] = pd.cut(\n    df["age"], \n    bins=[0, 25, 35, 50, 65, 100],\n    labels=["young", "early_career", "mid_career", "senior", "retired"]\n)',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Encoding Categorical Variables',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# One-Hot Encoding — for categories without natural order\ndf_encoded = pd.get_dummies(df, columns=["color", "city"])\n# "color" column becomes: color_red, color_blue, color_green\n\n# Label Encoding — for ordinal categories\nsize_map = {"small": 0, "medium": 1, "large": 2, "xlarge": 3}\ndf["size_encoded"] = df["size"].map(size_map)\n\n# Target Encoding — average target value per category\ncity_means = df.groupby("city")["price"].mean()\ndf["city_encoded"] = df["city"].map(city_means)',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Using one-hot encoding for high-cardinality features (like zip codes with 40,000+ unique values). This creates an unwieldy matrix. Use target encoding or embedding layers for high-cardinality categorical features.',
        ),
      ],
    ),
    Lesson(
      id: 'les_train_test_split',
      moduleId: 'mod_data_preprocessing',
      title: 'Train-Test Split & Validation',
      subtitle: 'How to honestly evaluate your model',
      estimatedMinutes: 13,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Why You Need Separate Data',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Here\'s a fundamental truth in ML: a model that memorizes training data is useless. What matters is how it performs on data it has never seen. That\'s why we split our data into training and test sets.\n\nThink of it like studying for an exam. The training set is your study material. The test set is the actual exam. Evaluating on training data is like grading yourself on questions you already know the answers to.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.model_selection import train_test_split\n\n# Standard 80/20 split\nX_train, X_test, y_train, y_test = train_test_split(\n    X, y, test_size=0.2, random_state=42\n)\n\n# Three-way split: train/validation/test\nX_temp, X_test, y_temp, y_test = train_test_split(\n    X, y, test_size=0.15, random_state=42\n)\nX_train, X_val, y_train, y_val = train_test_split(\n    X_temp, y_temp, test_size=0.18, random_state=42\n)\n# Result: ~70% train, ~15% validation, ~15% test',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Cross-Validation',
        ),
        const ContentSection(
          type: 'text',
          content:
              'A single train-test split can be misleading — you might get lucky (or unlucky) with how the data is divided. K-fold cross-validation solves this by training and evaluating K times, each time using a different fold as the test set.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.model_selection import cross_val_score\n\n# 5-fold cross-validation\nscores = cross_val_score(model, X, y, cv=5, scoring="accuracy")\nprint(f"Accuracy: {scores.mean():.3f} ± {scores.std():.3f}")\n# Example output: Accuracy: 0.892 ± 0.015',
        ),
        const ContentSection(
          type: 'warning',
          title: 'Data Leakage Warning',
          content:
              'Never let information from your test set influence your training process. Common leaks: scaling on the full dataset before splitting, using future data to predict the past in time series, or including the target variable (or a proxy of it) as a feature.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 4: Machine Learning Foundations
// ─────────────────────────────────────────────
final _moduleMachineLearning = LearningModule(
  id: 'mod_machine_learning',
  title: 'Machine Learning',
  description: 'Core algorithms, model evaluation, and practical workflows.',
  icon: Icons.auto_graph_rounded,
  colorIndex: 3,
  category: 'Machine Learning',
  difficulty: 'Intermediate',
  lessons: [
    Lesson(
      id: 'les_linear_regression',
      moduleId: 'mod_machine_learning',
      title: 'Linear Regression',
      subtitle: 'The simplest model — and still one of the most useful',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Drawing a Line Through Data',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Linear regression finds the straight line (or plane, in higher dimensions) that best fits your data. It\'s the simplest ML algorithm, but don\'t underestimate it. In many real-world scenarios, linear regression is all you need, and it has the advantage of being completely interpretable.\n\nThe model: y = w₁x₁ + w₂x₂ + ... + wₙxₙ + b\n\nThe goal: find weights (w) and bias (b) that minimize the difference between predicted and actual values.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.linear_model import LinearRegression\nfrom sklearn.metrics import mean_squared_error, r2_score\nimport numpy as np\n\n# Train\nmodel = LinearRegression()\nmodel.fit(X_train, y_train)\n\n# Predict\npredictions = model.predict(X_test)\n\n# Evaluate\nmse = mean_squared_error(y_test, predictions)\nr2 = r2_score(y_test, predictions)\nprint(f"MSE: {mse:.2f}")\nprint(f"R² Score: {r2:.3f}")  # 1.0 = perfect, 0 = baseline\n\n# Interpret the model\nfor feature, weight in zip(feature_names, model.coef_):\n    print(f"  {feature}: {weight:.4f}")\nprint(f"  Intercept: {model.intercept_:.4f}")',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'When to Use Linear Regression',
          content:
              'Start with linear regression as your baseline for any regression problem. If it performs well enough, stop there. A model you can explain to stakeholders in 30 seconds is worth more than a complex model that gains 2% accuracy but is a black box.',
        ),
      ],
    ),
    Lesson(
      id: 'les_classification',
      moduleId: 'mod_machine_learning',
      title: 'Classification Algorithms',
      subtitle: 'Logistic regression, decision trees, and random forests',
      estimatedMinutes: 18,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Predicting Categories',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Classification is about predicting which category something belongs to. Will this email be spam or not? Will this patient develop diabetes? Will this customer churn?\n\nUnlike regression (which predicts a number), classification outputs a class label.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Logistic Regression',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Despite its name, logistic regression is a classification algorithm. It works like linear regression but squashes the output through a sigmoid function to produce a probability between 0 and 1.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.linear_model import LogisticRegression\nfrom sklearn.metrics import accuracy_score, classification_report\n\nmodel = LogisticRegression(max_iter=1000)\nmodel.fit(X_train, y_train)\n\npredictions = model.predict(X_test)\nprobabilities = model.predict_proba(X_test)  # Confidence scores\n\nprint(f"Accuracy: {accuracy_score(y_test, predictions):.3f}")\nprint(classification_report(y_test, predictions))',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Decision Trees & Random Forests',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Decision trees split data into branches based on feature values, creating a flowchart-like structure. They\'re intuitive but prone to overfitting.\n\nRandom forests fix this by training many trees on random subsets of data and features, then averaging their predictions. It\'s one of the most reliable algorithms in practice.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.ensemble import RandomForestClassifier\n\n# Random Forest — reliable out of the box\nrf_model = RandomForestClassifier(\n    n_estimators=100,      # Number of trees\n    max_depth=10,          # Prevent overfitting\n    min_samples_leaf=5,    # Minimum samples per leaf\n    random_state=42\n)\nrf_model.fit(X_train, y_train)\n\n# Feature importance — understand what drives predictions\nimportances = rf_model.feature_importances_\nfor name, imp in sorted(zip(feature_names, importances), \n                         key=lambda x: -x[1]):\n    print(f"  {name}: {imp:.4f}")',
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Using accuracy as the only metric for imbalanced datasets. If 95% of emails are not spam, a model that always predicts "not spam" gets 95% accuracy but catches zero spam. Use precision, recall, and F1-score for imbalanced problems.',
        ),
      ],
    ),
    Lesson(
      id: 'les_model_evaluation',
      moduleId: 'mod_machine_learning',
      title: 'Model Evaluation',
      subtitle: 'Metrics, overfitting, and knowing when your model is good enough',
      estimatedMinutes: 14,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Measuring What Matters',
        ),
        const ContentSection(
          type: 'text',
          content:
              'A model is only as good as its evaluation. Choosing the wrong metric can lead you to optimize for the wrong thing entirely.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Regression Metrics',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'MSE (Mean Squared Error) — Penalizes large errors heavily. Good when big mistakes are costly.',
            'MAE (Mean Absolute Error) — Treats all errors equally. More robust to outliers.',
            'R² Score — How much variance your model explains. 1.0 is perfect, 0 is baseline (predicting the mean).',
            'RMSE (Root MSE) — Same units as the target variable. Easier to interpret.',
          ],
        ),
        const ContentSection(
          type: 'heading',
          content: 'Classification Metrics',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'Accuracy — Correct predictions / total predictions. Misleading for imbalanced data.',
            'Precision — Of all positive predictions, how many were actually positive? Use when false positives are costly.',
            'Recall — Of all actual positives, how many did we catch? Use when false negatives are costly (medical diagnosis).',
            'F1 Score — Harmonic mean of precision and recall. Good balanced metric.',
            'AUC-ROC — Area under the ROC curve. Measures discrimination ability across all thresholds.',
          ],
        ),
        const ContentSection(
          type: 'heading',
          content: 'Overfitting vs Underfitting',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Overfitting: Your model memorizes the training data, including noise. It performs great on training data but poorly on new data. Signs: high training accuracy, low test accuracy.\n\nUnderfitting: Your model is too simple to capture the patterns. It performs poorly on both training and test data. Signs: low accuracy everywhere.\n\nThe sweet spot: a model complex enough to learn the real patterns but simple enough to generalize.',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Always compare your model against a simple baseline. For regression, the baseline is predicting the mean. For classification, it\'s predicting the most common class. If your model doesn\'t significantly beat the baseline, something is wrong.',
        ),
      ],
    ),
    Lesson(
      id: 'les_hyperparameter_tuning',
      moduleId: 'mod_machine_learning',
      title: 'Hyperparameter Tuning',
      subtitle: 'Finding the best settings for your model',
      estimatedMinutes: 12,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Knobs and Dials',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Hyperparameters are the settings you configure before training. Learning rate, number of trees, regularization strength — these aren\'t learned from data; you set them manually (or search for good values automatically).\n\nThe right hyperparameters can be the difference between a mediocre model and a great one.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'from sklearn.model_selection import GridSearchCV\n\n# Define the search space\nparam_grid = {\n    "n_estimators": [50, 100, 200],\n    "max_depth": [5, 10, 20, None],\n    "min_samples_leaf": [1, 2, 5],\n}\n\n# Search for the best combination\nsearch = GridSearchCV(\n    RandomForestClassifier(random_state=42),\n    param_grid,\n    cv=5,\n    scoring="f1",\n    n_jobs=-1  # Use all CPU cores\n)\nsearch.fit(X_train, y_train)\n\nprint(f"Best params: {search.best_params_}")\nprint(f"Best F1: {search.best_score_:.3f}")',
        ),
        const ContentSection(
          type: 'tip',
          title: 'Practical Tip',
          content:
              'Start with a coarse grid search to find the right neighborhood, then use a finer grid around the best values. This is faster and often more effective than searching a huge grid from the start.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 5: Deep Learning
// ─────────────────────────────────────────────
final _moduleDeepLearning = LearningModule(
  id: 'mod_deep_learning',
  title: 'Deep Learning',
  description: 'Neural networks, architectures, and training strategies.',
  icon: Icons.hub_outlined,
  colorIndex: 4,
  category: 'Deep Learning',
  difficulty: 'Intermediate',
  lessons: [
    Lesson(
      id: 'les_neural_networks',
      moduleId: 'mod_deep_learning',
      title: 'Neural Networks from Scratch',
      subtitle: 'What neurons, layers, and activations actually do',
      estimatedMinutes: 18,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The Building Blocks',
        ),
        const ContentSection(
          type: 'text',
          content:
              'A neural network is a stack of simple mathematical operations. Each "neuron" takes inputs, multiplies them by weights, adds a bias, and passes the result through an activation function. Stack enough of these together and you get something that can learn incredibly complex patterns.\n\nHere\'s what each piece does:\n• Weights — Determine how much each input matters\n• Bias — Shifts the decision boundary\n• Activation function — Introduces non-linearity (without it, stacking layers is pointless)',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import numpy as np\n\ndef sigmoid(x):\n    return 1 / (1 + np.exp(-x))\n\ndef relu(x):\n    return np.maximum(0, x)\n\n# A single neuron\ndef neuron(inputs, weights, bias):\n    z = np.dot(inputs, weights) + bias\n    return relu(z)\n\n# A simple 2-layer network\ndef forward_pass(X, W1, b1, W2, b2):\n    # Hidden layer\n    hidden = relu(X @ W1 + b1)\n    # Output layer\n    output = sigmoid(hidden @ W2 + b2)\n    return output',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Building with PyTorch',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import torch\nimport torch.nn as nn\n\nclass SimpleNet(nn.Module):\n    def __init__(self, input_size, hidden_size, output_size):\n        super().__init__()\n        self.layers = nn.Sequential(\n            nn.Linear(input_size, hidden_size),\n            nn.ReLU(),\n            nn.Dropout(0.3),          # Prevent overfitting\n            nn.Linear(hidden_size, hidden_size // 2),\n            nn.ReLU(),\n            nn.Dropout(0.2),\n            nn.Linear(hidden_size // 2, output_size),\n            nn.Sigmoid()\n        )\n    \n    def forward(self, x):\n        return self.layers(x)\n\n# Create and inspect the model\nmodel = SimpleNet(input_size=10, hidden_size=64, output_size=1)\nprint(model)  # Shows architecture',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Start with a small network and increase complexity only if performance is insufficient. A network with 2-3 hidden layers solves most tabular data problems. Deep networks (10+ layers) are for images, text, and audio — not spreadsheet data.',
        ),
      ],
    ),
    Lesson(
      id: 'les_training_loop',
      moduleId: 'mod_deep_learning',
      title: 'Training Neural Networks',
      subtitle: 'Loss functions, optimizers, and the training loop',
      estimatedMinutes: 16,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The Training Process',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Training a neural network is an iterative process:\n\n1. Forward pass — Feed data through the network and get predictions\n2. Compute loss — Measure how wrong the predictions are\n3. Backward pass — Calculate how each weight contributed to the error\n4. Update weights — Nudge weights in the direction that reduces error\n5. Repeat\n\nThis process is called gradient descent, and it\'s the engine that powers all of deep learning.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import torch.optim as optim\n\n# Setup\nmodel = SimpleNet(10, 64, 1)\ncriterion = nn.BCELoss()              # Binary cross-entropy\noptimizer = optim.Adam(model.parameters(), lr=0.001)\n\n# Training loop\nfor epoch in range(100):\n    model.train()\n    optimizer.zero_grad()               # Reset gradients\n    \n    outputs = model(X_train_tensor)      # Forward pass\n    loss = criterion(outputs, y_train_tensor)  # Compute loss\n    loss.backward()                      # Backward pass\n    optimizer.step()                     # Update weights\n    \n    if epoch % 10 == 0:\n        model.eval()\n        with torch.no_grad():\n            val_out = model(X_val_tensor)\n            val_loss = criterion(val_out, y_val_tensor)\n        print(f"Epoch {epoch}: Train Loss={loss:.4f}, Val Loss={val_loss:.4f}")',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Choosing the Right Optimizer',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'SGD — Simple and effective, but slow. Good for convex problems.',
            'Adam — Adaptive learning rates per parameter. Best default choice for most problems.',
            'AdamW — Adam with proper weight decay. Preferred for Transformer training.',
            'Learning Rate Schedulers — Reduce learning rate over time for fine-grained convergence.',
          ],
        ),
        const ContentSection(
          type: 'commonMistake',
          title: 'Common Mistake',
          content:
              'Setting the learning rate too high causes the model to oscillate and never converge. Setting it too low means painfully slow training. Start with 0.001 for Adam — it works surprisingly often.',
        ),
      ],
    ),
    Lesson(
      id: 'les_cnns',
      moduleId: 'mod_deep_learning',
      title: 'Convolutional Neural Networks',
      subtitle: 'How machines learn to see',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'From Pixels to Predictions',
        ),
        const ContentSection(
          type: 'text',
          content:
              'CNNs are the architecture that made computer vision practical. Instead of treating an image as a flat list of pixels, CNNs use small filters (kernels) that slide across the image, detecting features like edges, textures, and shapes.\n\nEarly layers detect simple patterns (edges, gradients). Middle layers combine those into shapes (corners, curves). Deep layers recognize complex objects (faces, cars, animals). This hierarchy of features is what makes CNNs so powerful.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'class ImageClassifier(nn.Module):\n    def __init__(self, num_classes=10):\n        super().__init__()\n        self.features = nn.Sequential(\n            # Block 1: detect edges and textures\n            nn.Conv2d(3, 32, kernel_size=3, padding=1),\n            nn.BatchNorm2d(32),\n            nn.ReLU(),\n            nn.MaxPool2d(2),  # Halve spatial dimensions\n            \n            # Block 2: detect shapes and patterns\n            nn.Conv2d(32, 64, kernel_size=3, padding=1),\n            nn.BatchNorm2d(64),\n            nn.ReLU(),\n            nn.MaxPool2d(2),\n            \n            # Block 3: detect complex features\n            nn.Conv2d(64, 128, kernel_size=3, padding=1),\n            nn.BatchNorm2d(128),\n            nn.ReLU(),\n            nn.AdaptiveAvgPool2d(1),  # Global average pooling\n        )\n        self.classifier = nn.Sequential(\n            nn.Flatten(),\n            nn.Dropout(0.5),\n            nn.Linear(128, num_classes)\n        )\n    \n    def forward(self, x):\n        x = self.features(x)\n        x = self.classifier(x)\n        return x',
        ),
        const ContentSection(
          type: 'tip',
          title: 'Practical Tip',
          content:
              'Don\'t train CNNs from scratch unless you have millions of images. Use transfer learning — take a model pre-trained on ImageNet and fine-tune it on your data. This works with as few as 100 images per class.',
        ),
      ],
    ),
    Lesson(
      id: 'les_transformers',
      moduleId: 'mod_deep_learning',
      title: 'Transformers & Attention',
      subtitle: 'The architecture behind GPT, BERT, and modern AI',
      estimatedMinutes: 18,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Attention Is All You Need',
        ),
        const ContentSection(
          type: 'text',
          content:
              'The Transformer architecture, introduced in 2017, is arguably the most important deep learning innovation of the decade. It powers GPT, BERT, Google Translate, DALL-E, and virtually every state-of-the-art AI system.\n\nThe key idea: self-attention. Instead of processing data sequentially (like RNNs), Transformers look at all parts of the input simultaneously and learn which parts are relevant to each other.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'How Self-Attention Works',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Consider the sentence: "The cat sat on the mat because it was tired."\n\nWhat does "it" refer to? The cat, the mat, or the sitting? Humans resolve this instantly. Self-attention lets the model do the same by computing a relevance score between every pair of words.\n\nFor each word, the model creates three vectors:\n• Query (Q) — "What am I looking for?"\n• Key (K) — "What do I contain?"\n• Value (V) — "What information do I carry?"\n\nAttention scores = softmax(Q × K^T / √d) × V',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import torch\nimport torch.nn as nn\nimport math\n\nclass SelfAttention(nn.Module):\n    def __init__(self, embed_dim, num_heads):\n        super().__init__()\n        self.attention = nn.MultiheadAttention(\n            embed_dim=embed_dim,\n            num_heads=num_heads,\n            batch_first=True\n        )\n        self.norm = nn.LayerNorm(embed_dim)\n    \n    def forward(self, x):\n        attended, weights = self.attention(x, x, x)\n        return self.norm(x + attended)  # Residual connection\n\n# Using pre-trained Transformers (the practical approach)\nfrom transformers import pipeline\n\nclassifier = pipeline("sentiment-analysis")\nresult = classifier("This movie was absolutely fantastic!")\n# [{\'label\': \'POSITIVE\', \'score\': 0.9998}]',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'For most practical applications, don\'t build Transformers from scratch. Use pre-trained models from Hugging Face and fine-tune them on your specific task. Training a Transformer from scratch requires millions of dollars in compute.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 6: NLP
// ─────────────────────────────────────────────
final _moduleNLP = LearningModule(
  id: 'mod_nlp',
  title: 'Natural Language Processing',
  description: 'Teach machines to understand and generate human language.',
  icon: Icons.translate_rounded,
  colorIndex: 5,
  category: 'NLP',
  difficulty: 'Advanced',
  lessons: [
    Lesson(
      id: 'les_text_processing',
      moduleId: 'mod_nlp',
      title: 'Text Processing Fundamentals',
      subtitle: 'Tokenization, cleaning, and preparing text for models',
      estimatedMinutes: 14,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'From Human Language to Numbers',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Computers work with numbers, not words. The first step in any NLP pipeline is converting text into numerical representations the model can process. This seemingly simple step has profound effects on model performance.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import re\n\ndef clean_text(text):\n    """Practical text cleaning pipeline."""\n    text = text.lower()\n    text = re.sub(r\'http\\S+\', \'\', text)         # Remove URLs\n    text = re.sub(r\'[^a-zA-Z\\s]\', \'\', text)     # Keep letters only\n    text = re.sub(r\'\\s+\', \' \', text).strip()    # Normalize whitespace\n    return text\n\n# Tokenization approaches\nsentence = "Machine learning isn\'t just statistics"\n\n# Word tokenization\nword_tokens = sentence.split()  # Simple but flawed\n# [\'Machine\', \'learning\', "isn\'t", \'just\', \'statistics\']\n\n# Subword tokenization (what modern models use)\nfrom transformers import AutoTokenizer\ntokenizer = AutoTokenizer.from_pretrained("bert-base-uncased")\ntokens = tokenizer.tokenize(sentence)\n# [\'machine\', \'learning\', \'isn\', "\'", \'t\', \'just\', \'statistics\']',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Don\'t over-clean your text. Removing stop words was essential for old-school NLP, but modern Transformer models actually benefit from seeing the full sentence structure. When using BERT or GPT, minimal cleaning (lowercasing, removing URLs) is usually enough.',
        ),
      ],
    ),
    Lesson(
      id: 'les_embeddings',
      moduleId: 'mod_nlp',
      title: 'Word Embeddings',
      subtitle: 'How words become vectors with meaning',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Words as Vectors',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Word embeddings are dense vector representations of words where similar words are close together in vector space. The breakthrough insight: you can learn these representations by having a model predict surrounding words.\n\nThe famous example: king - man + woman ≈ queen. Embeddings capture semantic relationships as geometric directions in high-dimensional space.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Using pre-trained embeddings\nfrom sentence_transformers import SentenceTransformer\nimport numpy as np\n\nmodel = SentenceTransformer("all-MiniLM-L6-v2")\n\nsentences = [\n    "The weather is beautiful today",\n    "It\'s a gorgeous day outside",\n    "I need to buy groceries",\n]\n\nembeddings = model.encode(sentences)\n\n# Compute similarity\nfrom sklearn.metrics.pairwise import cosine_similarity\nsimilarities = cosine_similarity(embeddings)\n# sentences[0] and [1] will have high similarity (~0.85)\n# sentences[0] and [2] will have low similarity (~0.15)',
        ),
        const ContentSection(
          type: 'tip',
          title: 'Practical Application',
          content:
              'Embeddings power semantic search, recommendation systems, duplicate detection, and clustering. If two pieces of text have similar embeddings, they\'re about the same topic — even if they use completely different words.',
        ),
      ],
    ),
    Lesson(
      id: 'les_llms',
      moduleId: 'mod_nlp',
      title: 'Large Language Models',
      subtitle: 'How GPT, Claude, and Gemini actually work',
      estimatedMinutes: 16,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The LLM Revolution',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Large Language Models are Transformers trained on massive text datasets to predict the next word. That\'s the core mechanism — predict what comes next, over and over, billions of times. From this simple objective, emergent capabilities arise: reasoning, translation, code generation, and creative writing.\n\nKey concepts:\n• Pre-training — Learn general language understanding from trillions of words\n• Fine-tuning — Adapt the model for specific tasks with smaller datasets\n• Instruction tuning — Train the model to follow instructions\n• RLHF — Use human feedback to align the model with human preferences',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Using LLMs via API (the practical approach)\nimport openai\n\nclient = openai.OpenAI(api_key="your-key")\n\nresponse = client.chat.completions.create(\n    model="gpt-4",\n    messages=[\n        {"role": "system", "content": "You are a helpful AI assistant."},\n        {"role": "user", "content": "Explain gradient descent in 3 sentences."}\n    ],\n    temperature=0.7,   # Creativity vs consistency\n    max_tokens=200     # Limit response length\n)\n\nprint(response.choices[0].message.content)\n\n# Fine-tuning a smaller model locally\nfrom transformers import AutoModelForCausalLM, Trainer\n\nmodel = AutoModelForCausalLM.from_pretrained("gpt2")\n# Fine-tune on your domain-specific data\n# trainer = Trainer(model=model, ...)',
        ),
        const ContentSection(
          type: 'warning',
          title: 'Important Limitation',
          content:
              'LLMs don\'t "understand" in the human sense. They predict statistically likely text. They can confidently generate wrong answers (hallucination), struggle with math, and don\'t have real-time knowledge. Always verify LLM outputs for critical applications.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 7: Computer Vision
// ─────────────────────────────────────────────
final _moduleComputerVision = LearningModule(
  id: 'mod_computer_vision',
  title: 'Computer Vision',
  description: 'Image classification, object detection, and visual understanding.',
  icon: Icons.visibility_rounded,
  colorIndex: 6,
  category: 'Computer Vision',
  difficulty: 'Advanced',
  lessons: [
    Lesson(
      id: 'les_image_classification',
      moduleId: 'mod_computer_vision',
      title: 'Image Classification',
      subtitle: 'Teaching machines to categorize images',
      estimatedMinutes: 15,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'From Pixels to Labels',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Image classification is the task of assigning a label to an entire image. Is this a photo of a cat or a dog? Is this X-ray showing pneumonia? Is this product defective?\n\nA digital image is just a grid of numbers. A 224×224 RGB image is a 3D array of shape (224, 224, 3) — about 150,000 numbers. The challenge is learning which patterns in those numbers correspond to which labels.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              'import torchvision.models as models\nimport torchvision.transforms as transforms\nfrom PIL import Image\n\n# Transfer learning: use a pre-trained model\nmodel = models.resnet50(weights=models.ResNet50_Weights.IMAGENET1K_V2)\n\n# Freeze all layers except the last one\nfor param in model.parameters():\n    param.requires_grad = False\n\n# Replace final layer for your task\nmodel.fc = nn.Sequential(\n    nn.Dropout(0.3),\n    nn.Linear(2048, 256),\n    nn.ReLU(),\n    nn.Linear(256, num_classes)  # Your number of classes\n)\n\n# Image preprocessing pipeline\ntransform = transforms.Compose([\n    transforms.Resize(256),\n    transforms.CenterCrop(224),\n    transforms.ToTensor(),\n    transforms.Normalize(\n        mean=[0.485, 0.456, 0.406],\n        std=[0.229, 0.224, 0.225]\n    )\n])',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Always use data augmentation — random flips, rotations, color jitter, and crops. This artificially expands your dataset and makes the model more robust. With augmentation, you can train effective classifiers with just a few hundred images per class.',
        ),
      ],
    ),
    Lesson(
      id: 'les_object_detection',
      moduleId: 'mod_computer_vision',
      title: 'Object Detection',
      subtitle: 'Finding and locating objects within images',
      estimatedMinutes: 14,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Beyond Classification',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Object detection goes further than classification — it not only identifies what objects are in an image but also where they are. The output is a set of bounding boxes, each with a class label and confidence score.\n\nThis powers autonomous driving (detecting pedestrians, cars, signs), retail analytics (counting products on shelves), medical imaging (localizing tumors), and security systems.',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Using YOLO — fast, accurate, and production-ready\nfrom ultralytics import YOLO\n\n# Load pre-trained model\nmodel = YOLO("yolov8n.pt")  # Nano model, fast\n\n# Detect objects in an image\nresults = model("street_photo.jpg")\n\n# Process results\nfor result in results:\n    for box in result.boxes:\n        class_name = result.names[int(box.cls)]\n        confidence = float(box.conf)\n        x1, y1, x2, y2 = box.xyxy[0].tolist()\n        print(f"{class_name}: {confidence:.2f} at ({x1:.0f},{y1:.0f})-({x2:.0f},{y2:.0f})")\n\n# Fine-tune on custom data\nmodel.train(data="custom_dataset.yaml", epochs=50)',
        ),
        const ContentSection(
          type: 'tip',
          title: 'Choosing a Model',
          content:
              'YOLO (You Only Look Once) is the go-to for real-time detection. For higher accuracy at slower speed, use Faster R-CNN or DETR. For edge devices (phones, embedded), use YOLO-Nano or MobileNet-based detectors.',
        ),
      ],
    ),
  ],
);

// ─────────────────────────────────────────────
// MODULE 8: AI Ethics
// ─────────────────────────────────────────────
final _moduleAIEthics = LearningModule(
  id: 'mod_ai_ethics',
  title: 'AI Ethics & Responsibility',
  description: 'Build AI that is fair, transparent, and trustworthy.',
  icon: Icons.balance_rounded,
  colorIndex: 7,
  category: 'Ethics',
  difficulty: 'Intermediate',
  lessons: [
    Lesson(
      id: 'les_bias',
      moduleId: 'mod_ai_ethics',
      title: 'Understanding AI Bias',
      subtitle: 'Where bias comes from and how to fight it',
      estimatedMinutes: 12,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'Bias is a Data Problem',
        ),
        const ContentSection(
          type: 'text',
          content:
              'AI models learn from data, and data reflects the world — including its inequalities and prejudices. A hiring model trained on historical data might learn to discriminate against women if the company historically hired mostly men. The model isn\'t "sexist" — it\'s optimizing for patterns in biased data.\n\nThis is why understanding bias is a technical skill, not just an ethical nice-to-have. Biased models make worse predictions for underrepresented groups, which means they\'re objectively less accurate.',
        ),
        const ContentSection(
          type: 'heading',
          content: 'Types of Bias',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'Selection bias — Training data doesn\'t represent the real-world population. A medical AI trained only on data from one hospital may fail at another.',
            'Measurement bias — Features are recorded differently for different groups. Credit scoring data might be less accurate for communities with limited banking history.',
            'Algorithmic bias — The model itself amplifies existing patterns. Recommendation algorithms can create filter bubbles.',
            'Confirmation bias — We interpret results in ways that confirm our assumptions, ignoring evidence of model failures.',
          ],
        ),
        const ContentSection(
          type: 'heading',
          content: 'Detecting and Mitigating Bias',
        ),
        const ContentSection(
          type: 'code',
          language: 'python',
          content:
              '# Check model performance across groups\ndef fairness_check(model, X_test, y_test, sensitive_attr):\n    """Compare model accuracy across demographic groups."""\n    groups = X_test[sensitive_attr].unique()\n    \n    for group in groups:\n        mask = X_test[sensitive_attr] == group\n        group_acc = accuracy_score(\n            y_test[mask], \n            model.predict(X_test[mask])\n        )\n        print(f"  {group}: {group_acc:.3f}")\n\n# If accuracy differs significantly between groups,\n# your model may be unfair.',
        ),
        const ContentSection(
          type: 'bestPractice',
          title: 'Best Practice',
          content:
              'Always evaluate your model across demographic groups, not just on aggregate metrics. A model with 95% overall accuracy might have 99% accuracy for one group and 80% for another — that\'s a fairness problem.',
        ),
      ],
    ),
    Lesson(
      id: 'les_responsible_ai',
      moduleId: 'mod_ai_ethics',
      title: 'Responsible AI Practices',
      subtitle: 'Building AI systems people can trust',
      estimatedMinutes: 12,
      sections: [
        const ContentSection(
          type: 'heading',
          content: 'The Pillars of Responsible AI',
        ),
        const ContentSection(
          type: 'text',
          content:
              'Responsible AI isn\'t about slowing down innovation — it\'s about building systems that work well for everyone and don\'t cause unintended harm. Companies that ignore responsible AI practices face regulatory risk, reputation damage, and models that fail in production.',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'Transparency — Users should know they\'re interacting with AI and understand how decisions are made. Black-box models are fine for Spotify recommendations, but not for criminal sentencing.',
            'Fairness — Equal performance and treatment across demographic groups. Test for disparate impact before deployment.',
            'Privacy — Minimize data collection. Use techniques like differential privacy and federated learning to protect user data.',
            'Accountability — Someone must be responsible for AI decisions. "The algorithm decided" is not acceptable for high-stakes applications.',
            'Safety — AI systems should fail gracefully. A self-driving car that encounters an unknown situation should stop safely, not guess.',
            'Sustainability — Training large models consumes massive energy. Consider the environmental cost of your AI choices.',
          ],
        ),
        const ContentSection(
          type: 'heading',
          content: 'Practical Steps You Can Take',
        ),
        const ContentSection(
          type: 'list',
          content: '',
          items: [
            'Document your model — Create model cards describing training data, limitations, and intended use.',
            'Test edge cases — Actively look for failure modes, especially for minority groups.',
            'Get diverse perspectives — Involve people from different backgrounds in data collection, model evaluation, and deployment decisions.',
            'Set up monitoring — Track model performance in production. Model drift is real and can introduce new biases over time.',
            'Build kill switches — Have clear procedures for stopping an AI system if it causes harm.',
          ],
        ),
        const ContentSection(
          type: 'tip',
          title: 'Key Insight',
          content:
              'The best time to address ethical concerns is at the design phase, not after deployment. Retrofitting fairness into a deployed system is orders of magnitude harder than building it in from the start.',
        ),
      ],
    ),
  ],
);

/// Helper: get a flat list of all lessons across modules
List<Lesson> getAllLessons() {
  return allModules.expand((m) => m.lessons).toList();
}

/// Helper: find a lesson by ID
Lesson? findLessonById(String lessonId) {
  for (final module in allModules) {
    for (final lesson in module.lessons) {
      if (lesson.id == lessonId) return lesson;
    }
  }
  return null;
}

/// Helper: find a module by ID
LearningModule? findModuleById(String moduleId) {
  return allModules.where((m) => m.id == moduleId).firstOrNull;
}

/// Helper: find the module that contains a lesson
LearningModule? findModuleForLesson(String lessonId) {
  for (final module in allModules) {
    if (module.lessons.any((l) => l.id == lessonId)) return module;
  }
  return null;
}
