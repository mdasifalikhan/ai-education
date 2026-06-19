import 'package:flutter/material.dart';
import '../models/models.dart';

final List<Resource> allResources = [
  // ── Documentation ──
  const Resource(
    id: 'res_1',
    title: 'Python Official Documentation',
    description: 'Complete reference for the Python programming language. Essential for looking up standard library functions.',
    url: 'https://docs.python.org/3/',
    category: 'Documentation',
    icon: Icons.description_outlined,
  ),
  const Resource(
    id: 'res_2',
    title: 'Scikit-learn User Guide',
    description: 'Comprehensive guide to classical ML algorithms with clear explanations and code examples.',
    url: 'https://scikit-learn.org/stable/user_guide.html',
    category: 'Documentation',
    icon: Icons.description_outlined,
  ),
  const Resource(
    id: 'res_3',
    title: 'PyTorch Tutorials',
    description: 'Official step-by-step tutorials for deep learning with PyTorch. From basics to advanced topics.',
    url: 'https://pytorch.org/tutorials/',
    category: 'Documentation',
    icon: Icons.description_outlined,
  ),
  const Resource(
    id: 'res_4',
    title: 'Hugging Face Documentation',
    description: 'Everything about Transformers, datasets, and model hub. The fastest path to using pre-trained models.',
    url: 'https://huggingface.co/docs',
    category: 'Documentation',
    icon: Icons.description_outlined,
  ),

  // ── Tools ──
  const Resource(
    id: 'res_5',
    title: 'Google Colab',
    description: 'Free cloud Jupyter notebooks with GPU access. The easiest way to run AI code without local setup.',
    url: 'https://colab.research.google.com/',
    category: 'Tools',
    icon: Icons.build_outlined,
  ),
  const Resource(
    id: 'res_6',
    title: 'Kaggle',
    description: 'Data science platform with datasets, competitions, and free GPU notebooks. Great for practice.',
    url: 'https://www.kaggle.com/',
    category: 'Tools',
    icon: Icons.build_outlined,
  ),
  const Resource(
    id: 'res_7',
    title: 'Weights & Biases',
    description: 'ML experiment tracking, visualization, and model management. Industry standard for MLOps.',
    url: 'https://wandb.ai/',
    category: 'Tools',
    icon: Icons.build_outlined,
  ),
  const Resource(
    id: 'res_8',
    title: 'LangChain',
    description: 'Framework for building applications with LLMs. Chains, agents, and retrieval-augmented generation.',
    url: 'https://python.langchain.com/',
    category: 'Tools',
    icon: Icons.build_outlined,
  ),

  // ── Learning Resources ──
  const Resource(
    id: 'res_9',
    title: 'Fast.ai Courses',
    description: 'Practical deep learning courses that teach top-down. Start building, then learn the theory. Free and excellent.',
    url: 'https://www.fast.ai/',
    category: 'Learning',
    icon: Icons.school_outlined,
  ),
  const Resource(
    id: 'res_10',
    title: 'Stanford CS229 — Machine Learning',
    description: 'Andrew Ng\'s legendary ML course. Rigorous mathematical foundation with clear explanations.',
    url: 'https://cs229.stanford.edu/',
    category: 'Learning',
    icon: Icons.school_outlined,
  ),
  const Resource(
    id: 'res_11',
    title: '3Blue1Brown — Neural Networks',
    description: 'Beautiful visual explanations of how neural networks learn. The best visual introduction to deep learning.',
    url: 'https://www.3blue1brown.com/topics/neural-networks',
    category: 'Learning',
    icon: Icons.school_outlined,
  ),
  const Resource(
    id: 'res_12',
    title: 'Papers With Code',
    description: 'Browse state-of-the-art ML papers with their implementations. See what\'s cutting edge and how to reproduce it.',
    url: 'https://paperswithcode.com/',
    category: 'Learning',
    icon: Icons.school_outlined,
  ),

  // ── Research ──
  const Resource(
    id: 'res_13',
    title: 'arXiv — AI/ML Papers',
    description: 'Where all new AI research papers are published first. Follow the latest developments in the field.',
    url: 'https://arxiv.org/list/cs.AI/recent',
    category: 'Research',
    icon: Icons.science_outlined,
  ),
  const Resource(
    id: 'res_14',
    title: 'Google AI Blog',
    description: 'Research updates and practical insights from one of the leading AI research organizations.',
    url: 'https://ai.googleblog.com/',
    category: 'Research',
    icon: Icons.science_outlined,
  ),
  const Resource(
    id: 'res_15',
    title: 'The Batch by Andrew Ng',
    description: 'Weekly AI newsletter curating the most important developments. Concise and well-explained.',
    url: 'https://www.deeplearning.ai/the-batch/',
    category: 'Research',
    icon: Icons.science_outlined,
  ),

  // ── Datasets ──
  const Resource(
    id: 'res_16',
    title: 'Hugging Face Datasets',
    description: 'Thousands of ML-ready datasets for NLP, vision, audio, and more. Easy to load with one line of code.',
    url: 'https://huggingface.co/datasets',
    category: 'Datasets',
    icon: Icons.storage_outlined,
  ),
  const Resource(
    id: 'res_17',
    title: 'UCI Machine Learning Repository',
    description: 'Classic ML datasets used in academic research. Great for learning and benchmarking algorithms.',
    url: 'https://archive.ics.uci.edu/',
    category: 'Datasets',
    icon: Icons.storage_outlined,
  ),
];

/// Get resources by category
List<Resource> getResourcesByCategory(String category) {
  return allResources.where((r) => r.category == category).toList();
}

/// Get all resource categories
List<String> getResourceCategories() {
  return allResources.map((r) => r.category).toSet().toList();
}
