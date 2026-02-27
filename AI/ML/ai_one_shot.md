# AI
Human intelligence Tasks:
1. Pattern recognition
2. Speech recognition - Alexa, Siri
3. Image analysis - Number plate detection system

AI is a broad field. ML is a subset of AI
AI systems can be built using rules, logic, and search algorithms without learning from data, so they are AI but not ML

Simple examples of AI without ML:

1. Chess computer (old style)
It checks many possible moves and picks the best one using logic/search

2. Google Maps shortest path
Uses algorithms like Dijkstra to find the best route (no learning needed)

3. Rule-based chatbot
If user says “hi” → reply “hello”
If user says “bye” → reply “goodbye”

4. Spam filter using rules (not ML)
If email contains “WIN MONEY” → mark as spam

5. Robotics (Classical AI)
Robots can use:
sensors + rules
path planning
obstacle avoidance
No learning required

6. Fuzzy Logic
Instead of true/false, it uses degrees

Example:
temperature is 0.7 hot
fan speed becomes medium-high

Used in ACs, washing machines, car control systems

7. A* Algorithm
A* is a search/pathfinding algorithm

Used in:
robots navigation
games (NPC movement)
GPS-like routing

## DL (Deep Learning)
Deep Learning is a subset of Machine Learning that uses neural networks with many layers

Example:
image recognition
speech recognition
face detection

So:
AI → ML → DL

## GenAI (Generative AI)
Generative AI is mostly built using Deep Learning models that can generate new content

Example:
ChatGPT generates text
DALL·E generates images
Music generation models

So:
GenAI is a subset of DL (and ML)

## Full AI Hierarchy
AI (Artificial Intelligence)
→ Symbolic AI / Classical AI (Non-ML AI)
  → Rule-Based Systems (Expert Systems)
  → Search Algorithms
    → BFS / DFS
    → A* Algorithm
    → Minimax (Game AI)
  → Knowledge Representation & Reasoning
    → Logic / Inference (Prolog)
    → Ontologies
  → Planning Systems
  → Fuzzy Logic
  → Classical Robotics (Rule-based control, navigation)

→ Machine Learning (ML) [Data-driven AI]
  → Supervised Learning
    → Classification
    → Regression
  → Unsupervised Learning
    → Clustering
    → Dimensionality Reduction
  → Semi-Supervised Learning
  → Reinforcement Learning (RL)
    → Q-Learning
    → Deep Reinforcement Learning

  → Deep Learning (DL)
    → Artificial Neural Networks (ANN)
    → Convolutional Neural Networks (CNN) [Images]
    → Recurrent Neural Networks (RNN) [Sequence]
      → LSTM / GRU
    → Transformers (Modern DL)

    → Generative AI (GenAI)
      → GANs (Generative Adversarial Networks)
      → VAEs (Variational Autoencoders)
      → Diffusion Models (Stable Diffusion)
      → Large Language Models (LLMs)
        → GPT / LLaMA / Gemini

      → Foundation Models (Large Pretrained Models)
        → Fine-tuned Models (Domain-specific)
        → Multimodal Models (Text + Image + Audio)

## Machine Learning
→ Training Data (Input Data)
→ Learning Algorithm
→ Trained Model
→ Inference
→ Prediction / Decision

### Types
1. Supervised 
Labelled data as input

Solves:
1. Classification problems -
    1. Binary classification : Yes/No, Dog or Cat
    2. Multi-class classification: Sentiment analysis, Handwritten digit
Classification Algo:
1. Linear classifiers
2. Logistic regression
3. KNN
4. SVM
5. Random Forest

2. Regression problems -
A Regression Problem is when the output you want to predict is a continuous numeric value
Continuous means the value can take any number within a range, including decimals

Examples:
Predict house price (₹ 50 lakhs, ₹ 80 lakhs…)
Predict temperature (32.5°C)
Predict salary (₹ 12 LPA)
Predict stock price
Predict weight / BMI

Example:
Temperature can be:
30°C
30.5°C
30.75°C
So it’s continuous.

Not continuous (Discrete)
Number of students:
1, 2, 3, 4
You can’t have 2.5 students

Types: 
1. Linear regression
2. Lasso regression

2. Unsupervised Learning
Unlabelled data
Clusters

Outlier/Anamoly detection

Cluster - Partitional, Hierarchical

Association - 
Market basket analysis

Unsupervised Algo:
K-means clustering
PCA
Hierarchical clustering

3. Reinforcement Learning
Agent learns to make decisions by interacting with the environment, receiving rewards and penalties for its actions

RL Algos:
Q-learning
Deep Q networks

## Deep Learning (DL) is generally better for unstructured data

Why?
Because DL can automatically learn features/patterns from raw data, unlike traditional ML which often needs manual feature engineering

Unstructured Data Examples:
Images
Audio / Speech
Video
Text (raw sentences, reviews, chats)

DL models like CNNs, RNNs, Transformers perform very well here

Structured Data
For structured/tabular data (Excel-like tables):
Traditional ML (XGBoost, Random Forest, Logistic Regression) often performs equally good or better with less compute



 # Neural Network Basics (Forward + Backward Propagation)

## 1. Forward Propagation (Forward Pass)

### Step 1: Weighted Sum (Linear Combination)
For each neuron:

z = w·x + b

Where:
- x = input
- w = weight
- b = bias
- z = weighted sum (pre-activation value)

### Step 2: Activation Function
a = f(z)

Where:
- a = neuron output (activation)
- f = activation function

---

## 2. Common Activation Functions

### Sigmoid Activation
sigmoid(z) = 1 / (1 + e^(-z))

- Output range: 0 to 1
- Used mostly in binary classification output layer

---

### ReLU Activation
ReLU(z) = max(0, z)

- Output range: 0 to infinity
- Used mostly in hidden layers

---

## 3. Backward Propagation (Backward Pass)

### Step 1: Compute Loss (Error)
Example: Mean Squared Error (MSE)

L = (1/n) * Σ(y - y_hat)^2

Where:
- y = actual output
- y_hat = predicted output

---

### Step 2: Compute Gradients
Find partial derivatives:

∂L/∂w  and  ∂L/∂b

This is done using the **chain rule**.

---

### Step 3: Update Weights and Bias (Gradient Descent)

w = w - η * (∂L/∂w)

b = b - η * (∂L/∂b)

Where:
- η (eta) = learning rate
- Δw = -η * (∂L/∂w)
- Δb = -η * (∂L/∂b)

---

## Final Summary 
Forward propagation calculates output using weighted sum + activation
Backward propagation calculates gradients and updates weights and bias to reduce loss

## Tools
Tensorflow - Google
PyTorch - Meta

## Neural Network Architectures
FNN (Feed Forward neural network) (fixed data like medical)
RNN (Recurrent neural network) - memory, loop back (textual data -> context) (raj is happy, who is happy)
CNN (Convolutional neural network) (images,videos) (grid form data)
Transformers

# Image Representation (Pixels)

## Black & White / Grayscale Image
For a **1000 × 1000** image:

1000 × 1000 = 10^6 pixels

So, a grayscale image requires **10^6 grid values** (1 value per pixel).

## Colored Image (RGB)
A colored image uses **3 channels**:
- R (Red)
- G (Green)
- B (Blue)

So for a **1000 × 1000** RGB image:

1000 × 1000 × 3 = 3 × 10^6 values

So, an RGB image requires **3 times more values than grayscale**.

## Final Summary
- Grayscale image: **10^6 values**
- RGB image: **3 × 10^6 values**

## Transformers
They use Self-Attention which helps them understand:
context
long-range dependencies
meaning of words based on surrounding words

Example:
“I deposited money in the bank”
vs
“I sat near the river bank”

Transformer understands which "bank" based on context

## Context In LLM / ChatGPT terms
Context = all the information the model can “see” before answering, such as:

User prompt (current question)
Previous chat history
System / developer instructions
Retrieved documents (RAG)
Tool outputs (MCP / API calls)

Language Model → a model trained to understand and predict/generate human language (next word/token prediction).
Large → because it has huge number of parameters (millions to billions) and is trained on massive text data.