import '../models/models.dart';

final List<InterviewQuestion> allInterviewQuestions = [
  // ── Beginner ──
  const InterviewQuestion(
    id: 'iq1',
    question: 'What is the difference between AI, Machine Learning, and Deep Learning?',
    answer:
        'AI is the broadest concept — building systems that simulate human intelligence. Machine Learning is a subset of AI where systems learn from data instead of being explicitly programmed. Deep Learning is a subset of ML that uses neural networks with many layers to learn hierarchical representations.\n\nThink of it as nested circles: AI contains ML, which contains DL. Not all AI is ML (rule-based systems are AI but not ML), and not all ML is DL (random forests are ML but not DL).',
    category: 'AI Fundamentals',
    difficulty: 'Beginner',
    tips: [
      'Use the nested circles analogy — interviewers love clear mental models',
      'Give a concrete example for each level',
      'Mention that most current AI products are ML-based',
    ],
  ),
  const InterviewQuestion(
    id: 'iq2',
    question: 'Explain the bias-variance tradeoff.',
    answer:
        'Bias is error from overly simplistic assumptions — the model underfits and misses relevant patterns. Variance is error from excessive sensitivity to training data fluctuations — the model overfits.\n\nHigh bias, low variance: A linear model on complex data. Consistently wrong but in a predictable way.\nLow bias, high variance: A deep decision tree. Fits training data perfectly but fails on new data.\n\nThe goal is finding the sweet spot where both are reasonably low. Techniques like cross-validation, regularization, and ensemble methods help achieve this balance.',
    category: 'Machine Learning',
    difficulty: 'Beginner',
    tips: [
      'Draw a diagram showing underfitting, good fit, and overfitting',
      'Mention concrete techniques to reduce each (regularization for variance, more complex model for bias)',
      'Use a real-world analogy: a student who memorizes answers vs one who learns concepts',
    ],
  ),
  const InterviewQuestion(
    id: 'iq3',
    question: 'What is overfitting and how do you prevent it?',
    answer:
        'Overfitting occurs when a model learns the noise and specific patterns in training data rather than the underlying signal, resulting in excellent training performance but poor generalization to new data.\n\nPrevention strategies:\n• More training data — the best cure\n• Regularization (L1/L2) — penalizes model complexity\n• Dropout — randomly deactivates neurons during training\n• Early stopping — stop training when validation loss starts increasing\n• Cross-validation — more reliable performance estimation\n• Data augmentation — artificially expand the training set\n• Simpler model — reduce capacity if the problem is simple',
    category: 'Machine Learning',
    difficulty: 'Beginner',
    tips: [
      'Always mention multiple prevention techniques',
      'Explain the root cause, not just the symptom',
      'Be ready to explain how you\'d diagnose overfitting (training vs validation curves)',
    ],
  ),

  // ── Intermediate ──
  const InterviewQuestion(
    id: 'iq4',
    question: 'Explain how gradient descent works.',
    answer:
        'Gradient descent is an optimization algorithm that iteratively adjusts model parameters to minimize a loss function. It works by:\n\n1. Computing the loss (how wrong predictions are)\n2. Calculating the gradient (direction of steepest increase)\n3. Moving parameters in the opposite direction (downhill) by a step proportional to the learning rate\n4. Repeating until convergence\n\nVariants:\n• Batch GD: Uses entire dataset per step. Stable but slow.\n• Stochastic GD (SGD): Uses one sample per step. Fast but noisy.\n• Mini-batch GD: Uses a small batch (32-256 samples). The practical sweet spot.\n\nThe learning rate is critical: too high and you overshoot; too low and training takes forever.',
    category: 'Deep Learning',
    difficulty: 'Intermediate',
    tips: [
      'Use the "walking downhill in fog" analogy — you feel the slope and step downhill',
      'Be prepared to explain learning rate scheduling',
      'Mention Adam optimizer as the practical default choice',
    ],
  ),
  const InterviewQuestion(
    id: 'iq5',
    question: 'What is the difference between bagging and boosting?',
    answer:
        'Both are ensemble methods that combine multiple models, but they work differently:\n\nBagging (Bootstrap Aggregating):\n• Trains models independently on random subsets of data\n• Combines predictions by averaging (regression) or voting (classification)\n• Reduces variance (overfitting)\n• Example: Random Forest\n\nBoosting:\n• Trains models sequentially, each focusing on errors of the previous one\n• Weighted combination of predictions\n• Reduces bias (underfitting)\n• Examples: XGBoost, LightGBM, AdaBoost\n\nIn practice: Use Random Forest (bagging) when you want a reliable, easy-to-tune model. Use XGBoost/LightGBM (boosting) when you need maximum performance and are willing to tune more carefully.',
    category: 'Machine Learning',
    difficulty: 'Intermediate',
    tips: [
      'Emphasize the parallel vs sequential nature',
      'Mention that boosting is prone to overfitting on noisy data',
      'XGBoost is still the go-to for tabular data competitions',
    ],
  ),
  const InterviewQuestion(
    id: 'iq6',
    question: 'How would you handle an imbalanced dataset?',
    answer:
        'Imbalanced datasets (e.g., 95% negative, 5% positive) are common in fraud detection, medical diagnosis, and anomaly detection. A model that always predicts "negative" gets 95% accuracy but is useless.\n\nStrategies:\n1. Use appropriate metrics — F1, precision-recall AUC, not accuracy\n2. Resampling:\n   • Oversample minority class (SMOTE)\n   • Undersample majority class\n   • Combine both\n3. Class weights — Tell the model to penalize minority class errors more heavily\n4. Anomaly detection — Treat the minority class as anomalies\n5. Threshold tuning — Adjust the classification threshold based on precision-recall needs\n6. Generate synthetic data — Use GANs or augmentation for the minority class\n\nThe best approach depends on the domain and how imbalanced the data is.',
    category: 'Machine Learning',
    difficulty: 'Intermediate',
    tips: [
      'Start with metrics and class weights — they\'re the simplest effective solutions',
      'Mention SMOTE by name and explain it briefly',
      'Relate to a real problem (fraud detection) to show practical understanding',
    ],
  ),
  const InterviewQuestion(
    id: 'iq7',
    question: 'What is batch normalization and why is it used?',
    answer:
        'Batch normalization normalizes the inputs to each layer by subtracting the batch mean and dividing by the batch standard deviation, then applies learnable scale and shift parameters.\n\nBenefits:\n• Stabilizes training — prevents internal covariate shift\n• Allows higher learning rates — faster convergence\n• Acts as mild regularization — reduces need for dropout\n• Makes the network less sensitive to weight initialization\n\nApplied between the linear transformation and activation function in each layer. During inference, it uses running statistics (mean/variance computed during training) instead of batch statistics.',
    category: 'Deep Learning',
    difficulty: 'Intermediate',
    tips: [
      'Explain internal covariate shift in simple terms',
      'Mention Layer Normalization as the alternative used in Transformers',
      'Note that BatchNorm behaves differently in training vs inference',
    ],
  ),

  // ── Advanced ──
  const InterviewQuestion(
    id: 'iq8',
    question: 'Explain the attention mechanism in Transformers.',
    answer:
        'Self-attention allows each position in a sequence to attend to all other positions, computing relevance scores dynamically.\n\nFor each token, three vectors are computed:\n• Query (Q): What information am I looking for?\n• Key (K): What information do I contain?\n• Value (V): What information do I pass along?\n\nAttention(Q,K,V) = softmax(QK^T / √d_k) · V\n\nThe dot product QK^T computes similarity scores. Dividing by √d_k prevents softmax saturation. Softmax normalizes scores to sum to 1. The result is a weighted sum of values.\n\nMulti-head attention runs this process multiple times in parallel with different learned projections, allowing the model to attend to different types of relationships simultaneously (syntactic, semantic, positional).',
    category: 'Deep Learning',
    difficulty: 'Advanced',
    tips: [
      'Be able to write the attention formula from memory',
      'Explain why the √d_k scaling is necessary (gradient stability)',
      'Give an example of what different attention heads might learn',
    ],
  ),
  const InterviewQuestion(
    id: 'iq9',
    question: 'How do you deploy a machine learning model to production?',
    answer:
        'Production ML deployment involves several stages beyond training:\n\n1. Model serialization — Save the trained model (pickle, ONNX, TorchScript)\n2. API wrapping — Serve the model behind a REST or gRPC API (FastAPI, Flask, TensorFlow Serving)\n3. Containerization — Package with Docker for reproducible deployment\n4. Infrastructure — Deploy on cloud (AWS SageMaker, GCP Vertex AI) or on-premise\n5. Monitoring — Track prediction latency, accuracy drift, data drift\n6. A/B testing — Compare new model against the current one with real traffic\n7. CI/CD — Automated testing and deployment pipeline for model updates\n\nKey considerations:\n• Latency requirements (batch vs real-time)\n• Scaling strategy (horizontal scaling, load balancing)\n• Model versioning and rollback capability\n• Data pipeline reliability',
    category: 'Machine Learning',
    difficulty: 'Advanced',
    tips: [
      'Show you understand the full lifecycle, not just the training part',
      'Mention MLOps tools: MLflow, Weights & Biases, Kubeflow',
      'Discuss monitoring — many interviewers want to see production awareness',
    ],
  ),
  const InterviewQuestion(
    id: 'iq10',
    question: 'What is RLHF and why is it important for LLMs?',
    answer:
        'Reinforcement Learning from Human Feedback (RLHF) is the technique used to align language models with human preferences and values.\n\nThe process:\n1. Pre-train the base model on large text corpora (next-token prediction)\n2. Supervised fine-tuning on high-quality instruction-following examples\n3. Train a reward model using human comparisons (humans rank multiple model outputs)\n4. Optimize the language model using the reward model via PPO (Proximal Policy Optimization)\n\nWhy it matters:\n• Raw language models can generate toxic, harmful, or unhelpful content\n• RLHF teaches the model to be helpful, harmless, and honest\n• It\'s the key technique that made ChatGPT significantly more useful than raw GPT-3\n\nLimitations: reward hacking (gaming the reward signal), expensive human labeling, and the challenge of defining "aligned" behavior across diverse cultures and contexts.',
    category: 'NLP',
    difficulty: 'Advanced',
    tips: [
      'Mention the three-stage pipeline clearly',
      'Discuss limitations — shows depth of understanding',
      'Reference DPO (Direct Preference Optimization) as a simpler alternative',
    ],
  ),
  const InterviewQuestion(
    id: 'iq11',
    question: 'Explain the curse of dimensionality.',
    answer:
        'The curse of dimensionality refers to problems that arise when working with high-dimensional data:\n\n1. Data sparsity — As dimensions increase, data points become exponentially more spread out. To maintain the same density, you need exponentially more data.\n\n2. Distance meaninglessness — In high dimensions, the difference between the nearest and farthest point approaches zero. Distance-based algorithms (KNN, clustering) break down.\n\n3. Computational cost — More features means more parameters, longer training, and higher memory usage.\n\nSolutions:\n• Feature selection — Remove irrelevant features\n• Dimensionality reduction — PCA, t-SNE, UMAP\n• Regularization — L1 regularization drives irrelevant weights to zero\n• Domain knowledge — Choose meaningful features instead of throwing everything in',
    category: 'Machine Learning',
    difficulty: 'Advanced',
    tips: [
      'Use the unit hypercube example: volume of "corner" regions grows exponentially',
      'Mention PCA and explain how it works at a high level',
      'Connect to practical advice: "more features isn\'t always better"',
    ],
  ),
  const InterviewQuestion(
    id: 'iq12',
    question: 'How do you handle model drift in production?',
    answer:
        'Model drift occurs when the relationship between inputs and outputs changes over time, degrading model performance.\n\nTypes:\n• Data drift — Input distributions change (e.g., customer demographics shift)\n• Concept drift — The relationship between features and target changes (e.g., what defines "spam" evolves)\n• Label drift — The distribution of target values changes\n\nDetection:\n• Monitor prediction distributions over time\n• Track performance metrics on new labeled data\n• Statistical tests comparing training vs production distributions (KS test, PSI)\n\nMitigation:\n• Scheduled retraining (weekly, monthly)\n• Triggered retraining when drift exceeds thresholds\n• Online learning for continuous model updates\n• Ensemble methods that naturally adapt to recent data',
    category: 'Machine Learning',
    difficulty: 'Advanced',
    tips: [
      'Show you understand production ML goes beyond training',
      'Mention specific monitoring tools and statistical tests',
      'Discuss the cost-accuracy tradeoff of retraining frequency',
    ],
  ),
];

/// Get interview questions by category
List<InterviewQuestion> getInterviewsByCategory(String category) {
  return allInterviewQuestions.where((q) => q.category == category).toList();
}

/// Get interview questions by difficulty
List<InterviewQuestion> getInterviewsByDifficulty(String difficulty) {
  return allInterviewQuestions.where((q) => q.difficulty == difficulty).toList();
}

/// Get all interview categories
List<String> getInterviewCategories() {
  return allInterviewQuestions.map((q) => q.category).toSet().toList();
}
