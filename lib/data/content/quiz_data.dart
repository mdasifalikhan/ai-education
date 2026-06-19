import '../models/models.dart';

final List<QuizQuestion> allQuizQuestions = [
  // ── AI Fundamentals ──
  const QuizQuestion(
    id: 'q1',
    question: 'Which type of AI exists today?',
    options: ['General AI (AGI)', 'Super AI (ASI)', 'Narrow AI (ANI)', 'Universal AI'],
    correctIndex: 2,
    explanation: 'All current AI systems are Narrow AI — designed for specific tasks. AGI and ASI remain theoretical.',
    difficulty: 'Beginner',
    category: 'AI Fundamentals',
  ),
  const QuizQuestion(
    id: 'q2',
    question: 'What are the three factors that caused the modern AI boom?',
    options: [
      'Data, Compute Power, Better Algorithms',
      'Internet, Social Media, Cloud Computing',
      'Faster CPUs, More RAM, Bigger Screens',
      'Open Source, Startups, Venture Capital',
    ],
    correctIndex: 0,
    explanation: 'The convergence of massive data, powerful GPUs, and improved algorithms (like deep learning) enabled modern AI breakthroughs.',
    difficulty: 'Beginner',
    category: 'AI Fundamentals',
  ),
  const QuizQuestion(
    id: 'q3',
    question: 'In supervised learning, what does the model receive during training?',
    options: [
      'Only input data without labels',
      'Labeled input-output pairs',
      'Reward signals for correct actions',
      'Random noise to learn from',
    ],
    correctIndex: 1,
    explanation: 'Supervised learning uses labeled data — inputs paired with their correct outputs — to learn the mapping between them.',
    difficulty: 'Beginner',
    category: 'AI Fundamentals',
  ),

  // ── Python & Data ──
  const QuizQuestion(
    id: 'q4',
    question: 'Why is NumPy faster than Python lists for numerical operations?',
    options: [
      'NumPy uses a different programming language entirely',
      'NumPy stores data in contiguous memory with optimized C operations',
      'NumPy skips error checking to save time',
      'Python lists have a built-in delay for safety',
    ],
    correctIndex: 1,
    explanation: 'NumPy arrays store raw numbers in contiguous memory blocks and use optimized C/Fortran routines, making operations 50-100x faster than Python loops.',
    difficulty: 'Beginner',
    category: 'Python for AI',
  ),
  const QuizQuestion(
    id: 'q5',
    question: 'What does the pandas df.describe() method return?',
    options: [
      'The first 5 rows of the DataFrame',
      'Column names and data types',
      'Statistical summary (count, mean, std, min, max, etc.)',
      'Memory usage of the DataFrame',
    ],
    correctIndex: 2,
    explanation: 'df.describe() returns count, mean, standard deviation, min, 25th/50th/75th percentiles, and max for each numeric column.',
    difficulty: 'Beginner',
    category: 'Python for AI',
  ),
  const QuizQuestion(
    id: 'q6',
    question: 'What is data leakage in machine learning?',
    options: [
      'When training data is accidentally deleted',
      'When test data information influences the training process',
      'When the model outputs raw training examples',
      'When data is transmitted over an insecure connection',
    ],
    correctIndex: 1,
    explanation: 'Data leakage occurs when information from the test set inadvertently influences training, leading to overly optimistic performance estimates that don\'t hold in production.',
    difficulty: 'Intermediate',
    category: 'Data & Preprocessing',
  ),

  // ── Machine Learning ──
  const QuizQuestion(
    id: 'q7',
    question: 'When should you use precision as your primary metric?',
    options: [
      'When false negatives are very costly',
      'When false positives are very costly',
      'When you have balanced classes',
      'When you need real-time predictions',
    ],
    correctIndex: 1,
    explanation: 'Precision measures what fraction of positive predictions were correct. Optimize for precision when false positives are costly — e.g., spam filter (marking real email as spam).',
    difficulty: 'Intermediate',
    category: 'Machine Learning',
  ),
  const QuizQuestion(
    id: 'q8',
    question: 'What does a high R² score indicate in linear regression?',
    options: [
      'The model has many features',
      'The model explains a large proportion of variance in the target',
      'The model is overfitting',
      'The residuals are normally distributed',
    ],
    correctIndex: 1,
    explanation: 'R² (coefficient of determination) measures how much of the target variable\'s variance is explained by the model. R² = 1.0 is perfect; R² = 0 means the model is no better than predicting the mean.',
    difficulty: 'Intermediate',
    category: 'Machine Learning',
  ),
  const QuizQuestion(
    id: 'q9',
    question: 'What is the main advantage of Random Forest over a single Decision Tree?',
    options: [
      'Random Forest is faster to train',
      'Random Forest uses less memory',
      'Random Forest reduces overfitting through ensemble averaging',
      'Random Forest doesn\'t need hyperparameter tuning',
    ],
    correctIndex: 2,
    explanation: 'Random Forest trains many trees on random subsets and averages their predictions. This reduces the variance (overfitting) that plagues individual decision trees.',
    difficulty: 'Intermediate',
    category: 'Machine Learning',
  ),
  const QuizQuestion(
    id: 'q10',
    question: 'What does k-fold cross-validation help prevent?',
    options: [
      'Data leakage',
      'Feature engineering mistakes',
      'Evaluation instability from a single random split',
      'Computational overhead',
    ],
    correctIndex: 2,
    explanation: 'K-fold cross-validation trains and evaluates the model K times with different splits, giving a more reliable performance estimate than a single train-test split.',
    difficulty: 'Intermediate',
    category: 'Machine Learning',
  ),

  // ── Deep Learning ──
  const QuizQuestion(
    id: 'q11',
    question: 'What is the purpose of an activation function in a neural network?',
    options: [
      'To speed up computation',
      'To introduce non-linearity so the network can learn complex patterns',
      'To normalize the output between 0 and 1',
      'To reduce the number of parameters',
    ],
    correctIndex: 1,
    explanation: 'Without activation functions, stacking linear layers just produces another linear transformation. Non-linear activations allow networks to learn complex, non-linear patterns.',
    difficulty: 'Intermediate',
    category: 'Deep Learning',
  ),
  const QuizQuestion(
    id: 'q12',
    question: 'What does the Dropout layer do during training?',
    options: [
      'Removes unnecessary input features',
      'Randomly sets a fraction of neurons to zero to prevent overfitting',
      'Reduces the learning rate over time',
      'Removes duplicate training examples',
    ],
    correctIndex: 1,
    explanation: 'Dropout randomly deactivates neurons during training, forcing the network to learn redundant representations. This prevents co-adaptation and reduces overfitting.',
    difficulty: 'Intermediate',
    category: 'Deep Learning',
  ),
  const QuizQuestion(
    id: 'q13',
    question: 'What is the key innovation of the Transformer architecture?',
    options: [
      'Convolutional layers for text processing',
      'Self-attention mechanism for parallel processing of sequences',
      'Recurrent connections for sequential data',
      'Generative adversarial training',
    ],
    correctIndex: 1,
    explanation: 'Transformers use self-attention to process all positions in a sequence simultaneously, enabling parallelism and capturing long-range dependencies better than RNNs.',
    difficulty: 'Advanced',
    category: 'Deep Learning',
  ),
  const QuizQuestion(
    id: 'q14',
    question: 'Why is transfer learning effective for image classification?',
    options: [
      'Pre-trained models already know every possible image',
      'Lower layers learn universal features (edges, textures) transferable to new tasks',
      'It eliminates the need for any training data',
      'It makes models smaller and faster',
    ],
    correctIndex: 1,
    explanation: 'CNNs pre-trained on ImageNet learn hierarchical features — edges, textures, shapes — that are useful for virtually any image task. Fine-tuning adapts only the task-specific layers.',
    difficulty: 'Advanced',
    category: 'Deep Learning',
  ),

  // ── NLP ──
  const QuizQuestion(
    id: 'q15',
    question: 'What do word embeddings capture?',
    options: [
      'The spelling of words',
      'The frequency of words in a document',
      'Semantic relationships between words as dense vectors',
      'The grammatical role of words',
    ],
    correctIndex: 2,
    explanation: 'Word embeddings map words to dense vector spaces where semantically similar words are geometrically close. This captures meaning, not just syntax.',
    difficulty: 'Intermediate',
    category: 'NLP',
  ),
  const QuizQuestion(
    id: 'q16',
    question: 'What is a major limitation of Large Language Models?',
    options: [
      'They can only process English text',
      'They can confidently generate incorrect information (hallucination)',
      'They require internet access to function',
      'They cannot process text longer than 100 words',
    ],
    correctIndex: 1,
    explanation: 'LLMs predict statistically likely text, which means they can generate plausible-sounding but factually wrong answers. This is called hallucination and requires careful validation.',
    difficulty: 'Intermediate',
    category: 'NLP',
  ),

  // ── Ethics ──
  const QuizQuestion(
    id: 'q17',
    question: 'What is selection bias in AI?',
    options: [
      'Choosing the wrong algorithm for the task',
      'Training data that doesn\'t represent the real-world population',
      'Selecting too many features for the model',
      'Users selecting biased answers in surveys',
    ],
    correctIndex: 1,
    explanation: 'Selection bias occurs when the training data isn\'t representative of the population the model will serve, leading to systematic errors for underrepresented groups.',
    difficulty: 'Intermediate',
    category: 'AI Ethics',
  ),
  const QuizQuestion(
    id: 'q18',
    question: 'Why is a model with 95% overall accuracy potentially unfair?',
    options: [
      '95% is never good enough for production',
      'It might have 99% accuracy for one group and 80% for another',
      'Overall accuracy always hides overfitting',
      'Fair models must have 100% accuracy',
    ],
    correctIndex: 1,
    explanation: 'Aggregate metrics can mask disparate performance across groups. A model that\'s highly accurate for the majority but poor for minorities is both unfair and practically unreliable.',
    difficulty: 'Advanced',
    category: 'AI Ethics',
  ),

  // ── Computer Vision ──
  const QuizQuestion(
    id: 'q19',
    question: 'What does data augmentation do in computer vision?',
    options: [
      'Collects more images from the internet',
      'Artificially expands the training set using transformations (flips, rotations, etc.)',
      'Improves image resolution',
      'Removes corrupted images from the dataset',
    ],
    correctIndex: 1,
    explanation: 'Data augmentation applies random transformations (flipping, rotating, cropping, color changes) to existing images, creating varied training examples that improve model robustness.',
    difficulty: 'Intermediate',
    category: 'Computer Vision',
  ),
  const QuizQuestion(
    id: 'q20',
    question: 'What is the difference between image classification and object detection?',
    options: [
      'Classification is faster than detection',
      'Classification labels the whole image; detection locates and labels multiple objects',
      'Detection only works on photos, not drawings',
      'Classification uses CNNs; detection uses RNNs',
    ],
    correctIndex: 1,
    explanation: 'Image classification assigns one label to the entire image. Object detection identifies multiple objects within the image and draws bounding boxes around each one.',
    difficulty: 'Beginner',
    category: 'Computer Vision',
  ),
];

/// Get quiz questions filtered by category
List<QuizQuestion> getQuizzesByCategory(String category) {
  return allQuizQuestions.where((q) => q.category == category).toList();
}

/// Get quiz questions filtered by difficulty
List<QuizQuestion> getQuizzesByDifficulty(String difficulty) {
  return allQuizQuestions.where((q) => q.difficulty == difficulty).toList();
}

/// Get all unique quiz categories
List<String> getQuizCategories() {
  return allQuizQuestions.map((q) => q.category).toSet().toList();
}
