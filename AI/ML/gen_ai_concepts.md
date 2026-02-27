## Gen AI Concepts

### Words → Tokens → Vectors

Step 1: Tokenization
LLMs cannot process words directly

Example prompt:
"Explain how LLMs work"

This becomes tokens (depending on tokenizer):
["Explain", " how", " L", "LM", "s", " work"]

These tokens are mapped to IDs:
[1342, 892, 551, 9231, 82, 1104]

### A token always maps to the same ID within a specific tokenizer
IDs Are Just Index Positions

Token IDs are just:
Index positions in the embedding matrix

If vocab size = 50,000

Then embedding matrix is:
[50000 x 4096]

Token ID = 1342
→ Use row 1342 from embedding matrix
That row becomes the vector representation

Why?
Because:
The vocabulary is created during model training
Each token is assigned a unique index
The embedding matrix uses those indices
If the ID changed, the model would break (because embeddings depend on those exact indices)

Step 2: Embeddings
Each token ID → converted into a high-dimensional vector

If embedding size = 4096:
Token 1342 → [0.12, -0.91, 0.44, ... 4096 dims]

This is where semantic meaning lives

Embedding size = number of dimensions in the vector used to represent each token

If embedding size = 4096

That means:
Each token is converted into a vector with 4096 numbers

Vocabulary size = total number of unique tokens a tokenizer knows

Parameters = the learned numerical weights inside the model
They are the numbers the model adjusts during training to learn patterns in language
Think of them as:
The memory of the model

## Transformer Core (Inside the LLM)
Modern LLMs are based on the Transformer architecture introduced in:
Attention Is All You Need

Core components:
1. Self-Attention
Each token:
Looks at all other tokens
Decides which ones are important

Example:
In:
"Rahul submitted his dissertation because he worked hard."

"he" attends strongly to "Rahul"

2. Multi-Head Attention
Multiple attention heads:
One learns syntax
One learns long-range dependencies
One learns semantics

3. Feed Forward Layers
Dense neural layers transform representations

4. Next Token Prediction
LLM predicts:
P(next_token | previous_tokens)
This repeats token by token → autoregressive generation

## What Happens When You Send a Prompt?

Full pipeline:

User Prompt
   ↓
Tokenizer
   ↓
Token IDs
   ↓
Embedding Layer
   ↓
Transformer Layers (N layers)
   ↓
Logits (probabilities over vocab)
   ↓
Sampling (temperature, top-k, top-p)
   ↓
Next token
   ↓
Loop

## Context Window
The context window = maximum tokens model can see

Example:
8K tokens
32K tokens
128K tokens
1M tokens (newer models)

If input + output > window:
Old tokens get truncated
Or system fails

This creates:
Token limitation problems
Long conversation memory issues

## RAG (Retrieval Augmented Generation)

Now let’s extend beyond vanilla LLM

RAG was introduced in:
Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks

Why RAG?
LLMs:
Have frozen knowledge
Hallucinate
Don’t know latest data

## Flow 

User Query
   ↓
Embedding model
   ↓
Vector DB search
   ↓
Top-k relevant documents
   ↓
Injected into prompt
   ↓
LLM generates grounded answer

So prompt becomes:

Context:
[Retrieved Docs]

Question:
User query

This reduces hallucination

## Context Engineering

Context engineering = Designing how information is structured inside the context window

Includes:
System prompt design
Tool definitions
Retrieved documents
Conversation memory
Role separation
Chain-of-thought formatting

Bad context → bad outputs
Good context → reliable agent

## MCP (Model Context Protocol)

MCP = standard way to allow LLMs to:
Connect to tools
Access files
Query databases
Call APIs

Think of MCP as:
LLM <-> Tool layer standard interface
Instead of hardcoding tool integrations per model

It enables:
External memory
Real-time access
Structured tool invocation

## A2A (Agent-to-Agent)

In advanced systems:
You don’t just have one LLM

You may have:
Planner agent
Research agent
Critic agent
Executor agent

They communicate with each other

This is called:
Multi-agent architecture or Agent-to-Agent communication

## FULL LLM AGENT ARCHITECTURE DIAGRAM
                        ┌────────────────────────────┐
                        │        USER INPUT          │
                        └─────────────┬──────────────┘
                                      ↓
                          ┌─────────────────────┐
                          │   ORCHESTRATOR      │
                          │ (LangGraph style)   │
                          └─────────┬───────────┘
                                    ↓
                   ┌──────────────────────────────────┐
                   │        CONTEXT ENGINEERING       │
                   │  - system prompt                 │
                   │  - memory                        │
                   │  - role definitions              │
                   │  - tool schemas                  │
                   └─────────────┬────────────────────┘
                                 ↓
                     ┌────────────────────────┐
                     │  RETRIEVAL (RAG)       │
                     │  - embed query         │
                     │  - search vector DB    │
                     │  - top-k docs          │
                     └──────────┬─────────────┘
                                ↓
                    ┌───────────────────────────┐
                    │    AUGMENTED PROMPT       │
                    │  (Context + Question)     │
                    └──────────┬────────────────┘
                               ↓
                    ┌───────────────────────────┐
                    │        LLM CORE           │
                    │  - tokenization           │
                    │  - embeddings             │
                    │  - transformer layers     │
                    │  - attention              │
                    │  - sampling               │
                    └──────────┬────────────────┘
                               ↓
                ┌────────────────────────────────┐
                │  TOOL CALL? (Function Calling) │
                └──────────────┬─────────────────┘
                               ↓
                  YES ------------------ NO
                   ↓                     ↓
      ┌────────────────────┐     ┌────────────────┐
      │  TOOL EXECUTION    │     │  FINAL OUTPUT  │
      │  - API call        │     │  to user       │
      │  - DB query        │     └────────────────┘
      │  - Code execution  │
      └──────────┬─────────┘
                 ↓
          Results back to LLM
                 ↓
            Regeneration loop
                 ↓
            Final Answer

## Looping & Multi-Querying

Advanced agents:

1. ReAct Loop
Think → Act → Observe → Think → Act → Final

2. Multi-Query Retrieval
Instead of one query:
Generate 5 reformulated queries
Retrieve for each
Merge results
Improves recall

## Thinking Mode
"Thinking mode" = hidden reasoning tokens

Internally:
User Prompt
→ LLM generates reasoning steps
→ LLM compresses reasoning
→ Outputs final answer

## Multi-Modal Models
Models like:
GPT-4
Gemini

Process:
Text
Image
Audio
Video

How?
Images → converted into patch embeddings
Audio → converted into spectrogram embeddings

All converted into vectors → unified transformer

## Scalability Problems
Quadratic attention cost:
O(n²) memory

Context scaling is expensive

Retrieval latency

Tool execution delays

Multi-agent explosion of tokens

Solutions:

Sparse attention

Mixture of Experts

Caching

Streaming

Distributed inference

## Complete Mental Model

There are 3 layers:

Layer 1 — Foundation Model
Pure transformer, next-token prediction

Layer 2 — Augmentation
Augmentation = Adding something extra to improve something
RAG, memory, tool use

Layer 3 — Agentic Orchestration
Planning, looping, multi-agent, MCP, A2A

## Full Architecture Diagram (Interview-Ready)
                         ┌────────────────────┐
                         │     Frontend       │
                         │  React / Next.js   │
                         └──────────┬─────────┘
                                    ↓
                         ┌────────────────────┐
                         │   FastAPI Gateway  │
                         │  Auth + RateLimit  │
                         └──────────┬─────────┘
                                    ↓
                    ┌────────────────────────────────┐
                    │     LangGraph Orchestrator     │
                    │  (Stateful Multi-Agent Graph)  │
                    └──────┬───────────────┬─────────┘
                           ↓               ↓
                  ┌──────────────┐   ┌──────────────┐
                  │ Planner      │   │ Tool Agent   │
                  └──────┬───────┘   └──────┬───────┘
                         ↓                  ↓
                  ┌──────────────┐   ┌──────────────┐
                  │ Retriever    │   │ SQL / APIs   │
                  └──────┬───────┘   └──────────────┘
                         ↓
               ┌─────────────────────┐
               │ HANA Vector Engine  │
               │ Postgres / Cassandra│
               └──────────┬──────────┘
                          ↓
               ┌─────────────────────┐
               │  Model Router Layer │
               │ (GenAI Hub/Bedrock) │
               └──────────┬──────────┘
                          ↓
               ┌─────────────────────┐
               │ Foundation Models   │
               │ Text / MultiModal   │
               │ Diffusion           │
               └──────────┬──────────┘
                          ↓
               ┌─────────────────────┐
               │ Eval + Logging      │
               │ Safety + Metrics    │
               └─────────────────────┘

## Grounded Response
A grounded answer means:
The answer is based on real, verified, external information — not just the model’s memory
Why Grounding Is Important

Grounding helps:
Reduce hallucinations
Improve factual accuracy
Provide citations
Use up-to-date data
Make enterprise AI trustworthy

## RAG Pipeline (Simple Version)
Convert query → embedding
Search vector DB
Get top-k similar docs
Add docs into prompt
LLM generates answer

To find Top-K efficiently, systems use algorithms like:
Sorting
Heap (Min-Heap / Max-Heap)
Approximate Nearest Neighbor (ANN)

## Why Not Just Fine-Tune?
Fine-tuning:
Expensive
Hard to update
Not good for frequently changing data

RAG:
Dynamic
Cheaper
Enterprise-friendly

## Vector
In LLM systems, a vector is a numerical representation of text, usually a list of hundreds or thousands of numbers that capture its semantic meaning

## Flow
User
  ↓
Frontend (Chat UI)
  ↓
Backend API
  ↓
Check Cache
    ↙        ↘
 Cache Hit    Cache Miss
    ↓             ↓
Return        Embed Query
Response           ↓
               Vector DB Search (Top-K)
                    ↓
              Retrieved Chunks
                    ↓
              Construct Prompt
                    ↓
                   LLM
                    ↓
              Generate Answer
                    ↓
                Store in Cache
                    ↓
                Return Response
                    ↓
                  Frontend
                    ↓
                   User

## RAG
Scenario:
Company internal chatbot

User asks:
“What is the maternity leave policy?”

Without RAG:
LLM might:
Guess generic policy
Or hallucinate details

With RAG:
Step 1 → Convert question into embedding
Step 2 → Search company HR documents
Step 3 → Retrieve top-k relevant chunks like:
"Maternity leave is 26 weeks paid leave..."
Step 4 → Send this to LLM like:

Context:
"Maternity leave is 26 weeks paid leave..."

Question:
"What is the maternity leave policy?"

Answer:
Now LLM answers based on that text

So answer becomes accurate

## MCP = Model Context Protocol
It was introduced by Anthropic
It is a standard protocol that allows LLMs to connect to external tools, data sources, and systems in a structured way

Think of it as:
A universal adapter between LLMs and tools

Why MCP Exists

Without MCP:
Every tool integration is custom
Different APIs, formats, auth systems
Hard to standardize

With MCP:
Tools describe themselves in a standard way
LLMs can discover and call them dynamically

## MCP Flow
User
  ↓
MCP Client (VS Code / Chat UI)
  ↓
MCP Server
  ↓
LLM  ←─────────────── Tool Descriptions (schemas)
  ↓
(LLM decides tool call)
  ↓
MCP Orchestrator
  ↓
External Tool / API / DB
  ↓
MCP Orchestrator
  ↓
LLM (gets tool result)
  ↓
Final Answer Generated
  ↓
MCP Client
  ↓
User

1. User Question
      ↓
2. MCP Client sends request
      ↓
3. MCP Server provides:
      - User query
      - Available tools (name + description + input schema)
      ↓
4. LLM decides:
      - Direct answer OR
      - Structured tool call
      ↓
5. If tool call →
      MCP Orchestrator executes tool
      ↓
6. Tool returns structured data
      ↓
7. LLM generates final natural language response
      ↓
8. Response returned to User

## MCP Tools
Each tool has structured metadata

A tool description typically includes:

1. Name
Unique identifier
Example:
weather_api

2. Description
Natural language explanation for the model

Example:
Get the current weather for a given city

🔹 3. Input Schema (Very Important)
Defined using JSON Schema

Example:
{
  "name": "weather_api",
  "description": "Get current weather by city name",
  "input_schema": {
    "type": "object",
    "properties": {
      "city": {
        "type": "string",
        "description": "Name of the city"
      }
    },
    "required": ["city"]
  }
}

The schema tells the model:
What parameters are required
Their types
Structure of expected input

## Role of MCP Orchestrator

Orchestrator:
Validates tool call
Checks schema
Executes actual API
Handles authentication
Sends result back to model
Model then generates final answer

## How will you handle too many tokens?”

Problem:
Large documents + long chats.

Solutions:
1. Chunking
Break document into smaller parts

2. Retrieval (RAG)
Only send relevant chunks, not full document

3. Sliding Window
Keep last N messages only

4. Summarization
Summarize old conversation

## How do you reduce cost?

LLMs cost = tokens × requests

Solutions:
Cache frequent queries
Use smaller model for simple queries
Use larger model only when needed
Reduce unnecessary context
Batch requests

## How will you scale vector database?
If millions of documents:
Use distributed vector DB
Sharding
Approximate Nearest Neighbor (ANN) search

Example tools:
FAISS
Pinecone
Weaviate


## What happens if LLM API is down?

Retry mechanism
Fallback model
Graceful error message
Circuit breaker pattern


## How to reduce hallucination?

Use RAG
Use grounding
Use stricter prompts
Validate outputs

## How to handle concurrent chat sessions?
Each user must have:
Session ID
Conversation stored in DB
Stateless backend

## How to monitor system?
Logging
Metrics (latency, token usage)
Rate limiting
Alerts

## Caching
LLMs are probabilistic. But in enterprise systems we use low temperature and cache responses using prompt hashing. We can also cache embeddings and retrieval results to reduce latency and cost

## Enterprise Chatbot Handling 10k Users
Users (10k concurrent)
        ↓
Load Balancer
        ↓
Stateless Backend Servers
        ↓
Redis (Cache Layer)
        ↓
Vector DB (RAG Retrieval)
        ↓
LLM API
        ↓
Monitoring + Logging

## Temperature
Temperature controls:
How random or creative the output is

Temperature = 0
Always pick highest probability
Deterministic
Same input → Same output

Good for:
Enterprise bots
Factual answers
Coding

## Top-k Sampling
Instead of considering all possible words:
Top-k keeps only the top k most probable tokens

## Context Window
Maximum tokens model can process:
input tokens + output tokens

If exceeded → truncation

## Context Engineering
Few shot prompting
RAG (Vector DB)
MCP (External servers, actions)

Challenges:
1. User preferences
2. Prompt summarization : Sliding window (Last 100 chats send to LLM and summarize rest)

## AI Agent
AI agent is usually:
An LLM + tools + memory + decision loop

A system that can decide actions and use tools autonomously to accomplish a goal

## HITL (Human-In-The-Loop)

Human oversight is critical

Challenges
When to escalate?
How to interrupt agent safely?
Partial execution rollback?
Human correction feedback loop

Use confidence thresholds:
If confidence < X → escalate to human

## Memory & State Problems
Agents forget things

Problems:
Long conversations
Cross-session memory
Updating knowledge
Contradictory memory

Solutions:
Short-term memory (context window)
Long-term memory (vector DB)
Memory summarization
Structured state stores

## Chain of Thought (CoT) 
It is a prompting technique where a model reasons through intermediate steps before giving a final answer

CoT improves performance on:
Math problems
Logical reasoning
Multi-step planning
Code generation
Agent task decomposition

## Distillation (Knowledge Distillation) is:
Training a smaller model (student) to mimic a larger, more powerful model (teacher)

Why Do We Need It?
Large models:
Expensive 
Slow 
Hard to deploy on edge devices

Distillation lets us:
Reduce size
Reduce latency
Reduce cost
Keep most performance