# AI Engineer Role Guide

## What is an Agent
An agent is an LLM in a perceive → reason → act → observe loop
Unlike a single LLM call, it has autonomy: it decides which tools to call, when to stop, and can handle multi-step tasks without hardcoded logic

## Tool call vs Agent
Tool call
Single LLM turn decides to call one function
You orchestrate the loop externally
LLM returns structured JSON → you execute it
Deterministic: same input → same call

Agent
LLM drives the loop itself (ReAct / plan-act)
Decides next action based on observation
Can call multiple tools sequentially
Has memory + state across steps

## Agent architectures you should know
ReAct — reason + act interleaved, most used
Plan-and-Execute — planner LLM creates steps, executor runs them
Reflexion — agent critiques its own output, iterates
MRKL — routes to specialist tools based on query type

## Context 
The context window is the entire input the model sees in one forward pass — system prompt + conversation history + tool results + user message
Measured in tokens
Everything in the window = "memory" for that call
Nothing persists automatically across calls
Longer context = more compute (quadratic attention cost)
Agent memory strategies: in-context external DB summarization entity store

##  How does an agent "remember" across a long session?
Three strategies: 
(1) sliding window — keep last N turns
(2) summarize old turns into a compressed summary
(3) extract entities/facts into a key-value store and retrieve relevant ones per turn. Production systems often combine all three.

## Token optimization 
Tokenization: text → subword tokens via BPE/SentencePiece. "unhappiness" → ["un","happiness"] or ["un","happy","ness"] — varies by tokenizer
Cost is per token — prompt + completion both count
Optimization levers: shorter system prompts few-shot compression prompt caching response truncation
Prompt caching (Anthropic/OpenAI): if prefix is identical across calls, it's cached → ~90% cost reduction on that prefix

## How would you reduce LLM costs by 70% in production? 
Use smaller models for classification/routing tasks and large models only for generation. Batch non-real-time requests
Compress few-shot examples
Store tool results in short-term cache to avoid re-calling APIs
Use structured outputs with strict schemas to avoid verbose JSON

## Model Context Protocol (MCP) 
MCP is Anthropic's open standard for how LLMs communicate with external tools, data sources, and services
Think of it as USB-C for AI tools — one standard interface, many devices

Host (Claude / LLM app)
  └── MCP Client
        └── [stdio / SSE / HTTP transport]
              └── MCP Server (your tool)
                    ├── Tools (functions the LLM can call)
                    ├── Resources (data/files it can read)
                    └── Prompts (reusable prompt templates)
3 primitives:
Tools — callable functions. LLM decides when to invoke. Example: search_orders(customer_id)
Resources — read-only data the LLM can load into context. Example: a config file, a schema, a product catalog
Prompts — parameterized prompt templates exposed by the server. Reusable across sessions

## How does an LLM know what tools are available via MCP?
On connection, the MCP server sends a manifest — a JSON list of all tools with their names, descriptions, and input schemas
This manifest is injected into the LLM's system prompt (or context)
The LLM uses the description to decide when to call each tool
Better descriptions = better tool selection

## Why MCP over just function calling?
Function calling is model-specific JSON. MCP is a transport-agnostic open protocol — the same server works with Claude, GPT, Gemini
It separates tool logic from model logic, enables versioning, and supports streaming + resource loading that plain function calling doesn't handle

## Agent-to-Agent (A2A) Protocol 
A2A defines how autonomous agents discover, communicate with, and delegate tasks to other agents — regardless of which framework built them

Key concepts:
Agent Card — a JSON manifest each agent publishes at /.well-known/agent.json. Contains: name, capabilities, skills, authentication requirements, endpoint URL
Task — the unit of work. Has states: submitted → working → input-required → completed / failed
Message Parts — typed content blocks: text, files, data (structured JSON), artifacts
Push Notifications — agents can push updates via webhook instead of client polling

## MCP vs A2A
MCP:
LLM ↔ tools/data sources
Client controls the loop
Tool is a passive function
Synchronous request-response

A2A:
Agent ↔ Agent (peer-to-peer)
Remote agent drives its own loop
Sub-agent is autonomous
Async tasks + streaming + push

## User Query
  → Joule Orchestrator Agent (A2A client)
      → Finance Sub-Agent (A2A)
          → SAP S/4HANA (MCP tool)
      → HR Sub-Agent (A2A)
          → SuccessFactors (MCP tool)

## Why not just use MCP for everything?
MCP tools are stateless functions — they can't make decisions, run loops, or maintain context
A2A is for delegating to agents that have their own reasoning, memory, and autonomy
In an enterprise setting: the orchestrator delegates via A2A to a specialist agent (e.g. Q2C agent), which then uses MCP tools internally
Different layers of abstraction

## What happens behind the scenes in LLMs
Transformer inference pipeline
Input text
→ Tokenizer → Token IDs [42, 891, 204, ...]
→ Embedding layer → high-dim vectors
→ N × Transformer blocks:
    ├── Multi-head self-attention
    │     (each token attends to all others)
    ├── Layer norm
    ├── Feed-forward network (MLP)
    └── Residual connection
→ Final linear layer → logits over vocabulary
→ Softmax → probability distribution
→ Sample / greedy decode → next token
→ Append token → repeat (autoregressive)

## KV Cache — critical for production
For autoregressive decoding, keys and values from previous tokens are cached. Without it, every new token requires recomputing the entire context. KV cache makes inference practically feasible. Trade-off: GPU memory. At 128K context with a 70B model, KV cache alone can need 80GB+.

## Temperature & sampling
Temperature = 0 → greedy (always pick max prob token) → deterministic
Temperature = 1 → sample from distribution as-is
Temperature > 1 → flatter distribution → more random
Top-p (nucleus sampling) → pick from smallest set of tokens whose cumulative prob ≥ p

## Why does the same prompt give different outputs each time?
Temperature > 0 means sampling from a probability distribution, not always picking the top token. Even with temperature=0, some implementations add small perturbations for GPU parallelism. Use temperature=0 + seed for reproducibility in production pipelines

## What is context length and why does it matter architecturally?
Context length = max tokens in one forward pass. Attention is O(n²) — doubling context length quadruples compute 
Practical implications: 
(1) chunk large documents in RAG instead of dumping everything in
(2) use sliding window attention for very long sequences 
(3) KV cache grows linearly with sequence length, constraining batch size

## Scaling agents They specifically asked this
Scaling dimensions
Horizontal — run multiple agent instances. Stateless agents scale trivially; stateful ones need external state store
Parallel tool calls — modern LLM APIs support calling multiple tools simultaneously in one turn
Sub-agent delegation — orchestrator spawns specialized agents for subtasks (A2A)
Queue-based — async task queue (Celery, Kafka, SQS) so agent instances pull tasks independently

State management patterns
Option 1: Redis for session state
  agent_state[session_id] = {messages, tool_results, plan}

Option 2: Event sourcing
  Every action appended to immutable log
  State = replay of events

Option 3: DB-backed checkpoints
  Persist full conversation state to Postgres
  Resume from checkpoint on failure

## Data structures used in agent systems
In-memory:
List / deque — message history (FIFO sliding window)
Dict — tool registry, entity store
Stack — call stack in plan-execute agents
Graph — dependency graph of tasks (DAG)

External:
Vector DB — semantic memory (FAISS, Pinecone, Weaviate)
KV Store (Redis) — session state, tool result cache
Graph DB (Neo4j) — knowledge graphs, entity relations
Queue (Kafka) — async task distribution

## Observability 
Latency per agent step + per tool call
Token usage (prompt + completion) per session
Tool call failure rate + retry counts
Context length distribution (are you hitting limits?)
LLM cost per task type

## An agent is taking 45 seconds per request. How do you fix it?
Profile each step: 
(1) Is it sequential tool calls that could be parallel? Enable parallel function calling
(2) Is it repeated LLM calls for routing? Replace with a classifier
(3) Is context too large? Compress history
(4) Is the model too big for the task? Use a smaller model for sub-steps
(5) Cache repeated tool calls (same input = same output)

## SAP Joule SAP's AI assistant 
Joule is SAP's embedded GenAI copilot
It's not a standalone LLM — it's an orchestration layer that routes user intent to the right SAP capabilities using AI skills and Generative AI Hub on BTP

### Architecture stack
User Input (natural language)
→ Joule Orchestration Layer
    ├── Intent Classification
    ├── Context Enrichment (user role, tenant, active app)
    ├── Skill Routing
    │     ├── Native Joule Skills (S/4HANA, SF, Ariba)
    │     └── Custom Skills (your code on BTP)
    └── Response Generation (Gen AI Hub → LLM)

Gen AI Hub (BTP)
  ├── LLM access: GPT-4, Claude, Mistral, Llama
  ├── Orchestration: prompt templates, grounding
  ├── Vector store: document embeddings
  └── Monitoring: usage, cost, latency

### BTP (Business Technology Platform) — key services
AI Core — train, deploy, serve ML models. Kubernetes under the hood
AI Launchpad — UI to manage AI Core deployments
Gen AI Hub — unified API access to multiple LLMs + orchestration
HANA Cloud — vector store capability (HANA Vector Engine)
Integration Suite — connect Joule skills to external APIs
SAP Build — low-code extension to add Joule skills

### Creating a custom Joule skill (flow)
1. Define skill manifest (YAML)
   - Intent patterns
   - Input parameters
   - Output format

2. Build skill logic on BTP (Node.js / Python)
   - Call Gen AI Hub for LLM reasoning
   - Use MCP tools to hit SAP APIs

3. Register skill in Joule Skill Directory
   - Joule discovers it via skill manifest

4. Test in Joule Studio
   - Simulate user intents, verify routing

5. Deploy via CI/CD (Jenkins pipeline)
   - ai-core deployment YAML → Jenkins → AI Core

## What is Joule's relationship with MCP and A2A?
Joule acts as the orchestrator agent
MCP servers expose SAP backend tools (S/4HANA APIs, HANA queries)
A2A allows Joule to delegate to specialist sub-agents — e.g. a Q2C agent that handles the full quote-to-cash workflow autonomously and reports back
The 2025 roadmap has Joule becoming a full A2A-compatible orchestrator

## RAG — Retrieval Augmented Generation
Full pipeline
Indexing (offline):
Documents → Chunking → Embedding model → Vectors → Vector DB

Retrieval (runtime):
User query → Embed query → ANN search in Vector DB
→ Top-k chunks → Inject into LLM context → Answer

### Chunking strategies
Fixed-size — simple, fast, may cut sentences mid-way
Sentence/paragraph — semantically coherent, variable size
Recursive character — tries paragraph → sentence → word (LangChain default)
Semantic — group sentences by embedding similarity (best quality, slowest)

Hybrid search (production standard)
score = α × dense_score + (1-α) × sparse_score
dense = cosine similarity of embeddings (BM25 handles typos/keywords)
sparse = BM25 keyword match
→ RRF (Reciprocal Rank Fusion) to merge rankings

## LLMOps essentials
Evaluation: RAGAS metrics — faithfulness, answer relevancy, context recall
Prompt versioning: Git + LangSmith / PromptLayer
A/B testing: route % of traffic to new prompt, compare metrics
Guardrails: output validation — schema check, toxicity, hallucination detection
Drift monitoring: track answer quality over time; alert on RAGAS metric drops

## RAG is returning irrelevant chunks. How do you debug it?
Systematic debug: 
(1) Check chunk size — too large dilutes signal; try 256-512 tokens with 50-token overlap
(2) Inspect embedding model — is it domain-trained? Generic embeddings underperform on SAP terminology
(3) Add hybrid search — pure dense search misses keyword-heavy queries
(4) Check top-k — increase k and add a reranker (cross-encoder)
(5) Query expansion — rewrite the query before embedding using the LLM itself

## Pydantic for tool schemas (industry standard)
from pydantic import BaseModel, Field

class OrderQuery(BaseModel):
    customer_id: str = Field(..., description="SAP customer ID")
    date_from: str = Field(..., description="ISO date YYYY-MM-DD")
    limit: int = Field(10, ge=1, le=100)

## Pydantic model → LLM tool schema automatically
Used by LangChain, LlamaIndex, OpenAI SDK
YAML — you need to be fluent

## Agent config example
agent:
  name: q2c-assistant
  model: gpt-4o
  max_iterations: 10
  tools:
    - name: get_order
      endpoint: http://s4hana/api/orders/{id}
      auth: bearer
  memory:
    type: redis
    ttl: 3600
  prompts:
    system: prompts/system_q2c.txt

## Where do we store cache?
Redis (fast)
Vector DB (for semantic cache)
In-memory (small scale)

## In-Context Learning
In-Context Learning is closely tied to the concept of shot-based prompting methods, where "shots" refer to the number of examples included in the prompt
1. Zero shot - No examples
2. One shot - One example
3. Few shot - Multiple examples

## Chain-of-thought (CoT) 
Chain of Thought (CoT) prompting is a prompt engineering technique that improves the reasoning capabilities of large language models (LLMs) by guiding them to generate intermediate reasoning steps before producing a final answer
Instead of providing a direct response, the model articulates a logical sequence of thoughts, which significantly enhances accuracy on complex tasks involving arithmetic, commonsense, and symbolic reasoning

## System prompt Design 
An effective system prompt shapes how the model interacts with users, ensuring that responses are consistent and aligned with the intended behavior
It is the big one in production — you define the model's role, its constraints, what it should never do, what format to respond in
This is what makes a generic LLM behave like a SAP assistant

## Build a RAG pipeline for Joule that answers questions about SAP's Q2C process using internal documents
Phase 1 — Indexing the documents
First collect all Q2C documents — process guides, SAP help articles, internal SOPs. Clean them, remove boilerplate headers and footers. Then chunk them — I'd use recursive character chunking with around 400 tokens per chunk and 50 token overlap so context doesn't break at boundaries. Then run each chunk through an embedding model — on BTP I'd use the embedding models available in Gen AI Hub. Store the vectors in HANA Cloud Vector Engine since we're already on BTP — no need for external vector DB.
Phase 2 — Retrieval
When Joule receives a user question, I'd rewrite it first using the LLM — query expansion — because users ask things vaguely. Then embed the rewritten query, do a hybrid search — vector similarity plus BM25 keyword match — fetch top 5 chunks, run them through a reranker to sort by actual relevance, then inject the top 3 into the LLM context.
Phase 3 — Joule integration
Wrap the retrieval logic as a custom Joule skill on BTP. Define the skill manifest in YAML, deploy the Python service on AI Core, register it in Joule's skill directory. Set up a Jenkins pipeline so any document update triggers a re-indexing job automatically.
Evaluation
Before going live I'd run RAGAS metrics on a test set — faithfulness, answer relevancy, context recall — and set a quality threshold the Jenkins pipeline must pass."*

## RAG Flow
Phase 1 — Document Ingestion
You collect your raw documents — PDFs, Word files, web pages, whatever. You clean them — strip out headers, footers, page numbers, irrelevant metadata. You want pure meaningful text going forward.

Phase 2 — Chunking
You can't embed an entire 50-page document as one vector — too much information gets compressed into one point, similarity search becomes useless. So you split it into smaller pieces called chunks.
Example — a 50 page document becomes 200 chunks of ~400 tokens each. You add a small overlap between chunks — last 50 tokens of chunk 1 appear again at the start of chunk 2 — so you don't lose context at boundaries.

Phase 3 — Embedding
Each chunk gets passed through an embedding model — a model that converts text into a vector, basically a list of numbers like [0.23, -0.87, 0.41 ...] with hundreds of dimensions. Semantically similar text produces similar vectors. So "order is delayed" and "shipment is late" end up close to each other in vector space even though the words are different.

Phase 4 — Storage
Those vectors get stored in a vector database — Pinecone, FAISS, Weaviate, or HANA Cloud Vector Engine on BTP. Along with each vector you store the original chunk text and metadata — document name, page number, date — so you can retrieve the actual content later.

Phase 5 — Query time — Retrieval
User asks a question. That question gets passed through the same embedding model — produces a query vector. You then do a similarity search in the vector DB — find the top-k chunks whose vectors are closest to the query vector. Closest = most semantically relevant.

Phase 6 — Context Injection
You take those top-k chunks — say top 3 — and inject them into the LLM's prompt along with the user's question.
System: You are a Q2C assistant. Answer only based on the context below.

Context:
[Chunk 1 text]
[Chunk 2 text]
[Chunk 3 text]

User: What is the process for creating a quote in S/4HANA?

Phase 7 — Generation
LLM reads the context, generates an answer grounded in those chunks. It's not guessing from training data — it's reading the actual retrieved content and summarizing it.

One line summary:
Documents → clean → chunk → embed → store. Query → embed → search → retrieve → inject → generate

## MCP Flow
MCP (Model Context Protocol) is a way for an LLM (like ChatGPT) to:

Access external tools (APIs, DBs, files)
Maintain structured context
Execute actions safely

Think of it as:

“Standard interface between AI model ↔ tools ↔ data”

🔁 MCP Flow (Step-by-Step)
1. User Input

User sends a request:

"Get me today's weather in Bangalore"
2. Context Building

System prepares context:

User query
Past conversation
Available tools (weather API, DB, etc.)
3. Tool Discovery (Capability Matching)

Model checks:

Do I have a tool for this?

Example:

Weather API tool found ✅
4. Tool Invocation (Structured Call)

Instead of guessing, model creates a structured request:

{
  "tool": "weather_api",
  "location": "Bangalore"
}
5. Tool Execution

Backend executes:

Calls API
Gets response:
{
  "temp": "28°C",
  "condition": "Sunny"
}
6. Response Integration

Model converts raw data → human response:

"It's 28°C and sunny in Bangalore today."
7. Memory Update (Optional)
Store context if needed
Helps in follow-ups
📊 Visual Flow
User → LLM → (Check Tools)
             ↓
        Tool Call → External System
             ↓
        Response → LLM → Final Answer

## A2A Protocol
A2A Protocol Flow (Step-by-Step)
1. Task Initiation

User sends request:

“Book me a flight and hotel”

Primary agent receives it (Orchestrator)
2. Task Decomposition 🧩
Break into subtasks:
Flight booking → Agent A
Hotel booking → Agent B
3. Agent Discovery 🔍
Find which agents can do what
Uses:
Registry / service discovery
Capability metadata
4. Communication Setup 📡
Agents establish communication via:
REST / gRPC / message queues
Structured format (JSON)
5. Request Passing 📤

Example message:

{
  "task": "book_flight",
  "source": "orchestrator",
  "destination": "flight_agent",
  "payload": {
    "from": "BLR",
    "to": "DEL"
  }
}
6. Execution ⚙️
Agent performs task:
Calls APIs
Applies logic
7. Response Sharing 📥
{
  "status": "success",
  "ticket_id": "AI123"
}
8. Aggregation 🧠
Orchestrator collects results
Combines:
Flight + hotel
9. Final Response ✅

User gets:

“Flight and hotel booked successfully”