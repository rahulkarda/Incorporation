# Hugging Face Agents Course

## What is an Agent?
Agent is: an AI model capable of reasoning, planning, and interacting with its environment
We call it Agent because it has agency, aka it has the ability to interact with the environment

An Agent is a system that leverages an AI model to interact with its environment in order to achieve a user-defined objective. It combines reasoning, planning, and the execution of actions (often via external tools) to fulfill tasks

## What type of tasks can an Agent do?
An Agent can perform any task we implement via Tools to complete Actions
Actions are not the same as Tools. An Action, for instance, can involve the use of multiple Tools to complete

## What is a Large Language Model?
An LLM is a type of AI model that excels at understanding and generating human language. They are trained on vast amounts of text data, allowing them to learn patterns, structure, and even nuance in language. These models typically consist of many millions of parameters

Most LLMs nowadays are built on the Transformer architecture—a deep learning architecture based on the “Attention” algorithm, that has gained significant interest since the release of BERT from Google in 2018

LLMs are typically decoder-based models with billions of parameters

The underlying principle of an LLM is simple yet highly effective: its objective is to predict the next token, given a sequence of previous tokens. A “token” is the unit of information an LLM works with. You can think of a “token” as if it was a “word”, but for efficiency reasons LLMs don’t use whole words

Each LLM has some special tokens specific to the model. The LLM uses these tokens to open and close the structured components of its generation. For example, to indicate the start or end of a sequence, message, or response. Moreover, the input prompts that we pass to the model are also structured with special tokens. The most important of those is the End of sequence token (EOS)

## Understanding next token prediction
LLMs are said to be autoregressive, meaning that the output from one pass becomes the input for the next one
This loop continues until the model predicts the next token to be the EOS token, at which point the model can stop

## Attention is all you need
A key aspect of the Transformer architecture is Attention. When predicting the next word, not every word in a sentence is equally important; words like “France” and “capital” in the sentence “The capital of France is …” carry the most meaning

Context length, which refers to the maximum number of tokens the LLM can process, and the maximum attention span it has

## Prompting the LLM is important
Considering that the only job of an LLM is to predict the next token by looking at every input token, and to choose which tokens are “important”, the wording of your input sequence is very important

The input sequence you provide an LLM is called a prompt
Careful design of the prompt makes it easier to guide the generation of the LLM toward the desired output

## How are LLMs trained?
LLMs are trained on large datasets of text, where they learn to predict the next word in a sequence through a self-supervised or masked language modeling objective

From this unsupervised learning, the model learns the structure of the language and underlying patterns in text, allowing the model to generalize to unseen data

After this initial pre-training, LLMs can be fine-tuned on a supervised learning objective to perform specific tasks. For example, some models are trained for conversational structures or tool usage, while others focus on classification or code generation

## Messages and Special Tokens
When you chat with systems like ChatGPT or HuggingChat, you’re actually exchanging messages
Behind the scenes, these messages are concatenated and formatted into a prompt that the model can understand

Chat templates - They act as the bridge between conversational messages (user and assistant turns) and the specific formatting requirements of your chosen LLM
In other words, chat templates structure the communication between the user and the agent, ensuring that every model—despite its unique special tokens—receives the correctly formatted prompt

## Messages: The Underlying System of LLMs

### System Messages
System messages (also called System Prompts) define how the model should behave. They serve as persistent instructions, guiding every subsequent interaction

For example:
system_message = {
    "role": "system",
    "content": "You are a professional customer service agent. Always be polite, clear, and helpful."
}

When using Agents, the System Message also gives information about the available tools, provides instructions to the model on how to format the actions to take, and includes guidelines on how the thought process should be segmented

## Conversations: User and Assistant Messages
A conversation consists of alternating messages between a Human (user) and an LLM (assistant)

Chat templates help maintain context by preserving conversation history, storing previous exchanges between the user and the assistant. This leads to more coherent multi-turn conversations

For example:
conversation = [
    {"role": "user", "content": "I need help with my order"},
    {"role": "assistant", "content": "I'd be happy to help. Could you provide your order number?"},
    {"role": "user", "content": "It's ORDER-123"},
]

The chat template converts all the messages inside this Python list into a prompt, which is just a string input that contains all the messages

For example, this is how the SmolLM2 chat template would format the previous exchange into a prompt:
<|im_start|>system
You are a helpful AI assistant named SmolLM, trained by Hugging Face<|im_end|>
<|im_start|>user
I need help with my order<|im_end|>
<|im_start|>assistant
I'd be happy to help. Could you provide your order number?<|im_end|>
<|im_start|>user
It's ORDER-123<|im_end|>
<|im_start|>assistant

Templates can handle complex multi-turn conversations while maintaining context

## Chat-Templates
Chat templates are essential for structuring conversations between language models and users
They guide how message exchanges are formatted into a single prompt

### Base Models vs. Instruct Models
Another point we need to understand is the difference between a Base Model vs. an Instruct Model:

A Base Model is trained on raw text data to predict the next token

An Instruct Model is fine-tuned specifically to follow instructions and engage in conversations
For example, SmolLM2-135M is a base model, while SmolLM2-135M-Instruct is its instruction-tuned variant

To make a Base Model behave like an instruct model, we need to format our prompts in a consistent way that the model can understand. This is where chat templates come in

ChatML is one such template format that structures conversations with clear role indicators (system, user, assistant). If you have interacted with some AI API lately, you know that’s the standard practice

It’s important to note that a base model could be fine-tuned on different chat templates, so when we’re using an instruct model we need to make sure we’re using the correct chat template

## What are Tools?
Tools Are: Functions that give LLMs extra capabilities, such as performing calculations or accessing external data

How to Define a Tool: By providing a clear textual description, inputs, outputs, and a callable function

Why Tools Are Essential: They enable Agents to overcome the limitations of static model training, handle real-time tasks, and perform specialized actions

### What are AI Tools?
A Tool is a function given to the LLM. This function should fulfill a clear objective

Here are some commonly used tools in AI agents:
Tool	            Description
Web Search	        Allows the agent to fetch up-to-date information from the internet
Image Generation	Creates images based on text descriptions
Retrieval	        Retrieves information from an external source
API Interface	    Interacts with an external API (GitHub, YouTube, Spotify, etc.)

LLMs predict the completion of a prompt based on their training data, which means that their internal knowledge only includes events prior to their training. Therefore, if your agent needs up-to-date data you must provide it through some tool

A Tool should contain:
A textual description of what the function does
A Callable (something to perform an action)
Arguments with typings
(Optional) Outputs with typings

## How do tools work?
LLMs, as we saw, can only receive text inputs and generate text outputs. They have no way to call tools on their own. When we talk about providing tools to an Agent, we mean teaching the LLM about the existence of these tools and instructing it to generate text-based invocations when needed

For example, if we provide a tool to check the weather at a location from the internet and then ask the LLM about the weather in Paris, the LLM will recognize that this is an opportunity to use the “weather” tool. Instead of retrieving the weather data itself, the LLM will generate text that represents a tool call, such as call weather_tool(‘Paris’)

The Agent then reads this response, identifies that a tool call is required, executes the tool on the LLM’s behalf, and retrieves the actual weather data

The Tool-calling steps are typically not shown to the user: the Agent appends them as a new message before passing the updated conversation to the LLM again. The LLM then processes this additional context and generates a natural-sounding response for the user. From the user’s perspective, it appears as if the LLM directly interacted with the tool, but in reality, it was the Agent that handled the entire execution process in the background

## How do we give tools to an LLM?
The complete answer may seem overwhelming, but we essentially use the system prompt to provide textual descriptions of available tools to the model

For this to work, we have to be very precise and accurate about:
What the tool does
What exact inputs it expects

This is the reason why tool descriptions are usually provided using expressive but precise structures, such as computer languages or JSON
It’s not necessary to do it like that, any precise and coherent format would work

## Model Context Protocol (MCP): a unified tool interface
Model Context Protocol (MCP) is an open protocol that standardizes how applications provide tools to LLMs

MCP provides:
A growing list of pre-built integrations that your LLM can directly plug into
The flexibility to switch between LLM providers and vendors
Best practices for securing your data within your infrastructure

This means that any framework implementing MCP can leverage tools defined within the protocol, eliminating the need to reimplement the same tool interface for each framework

## Understanding AI Agents through the Thought-Action-Observation Cycle

### The Core Components
Agents’ work is a continuous cycle of: thinking (Thought) → acting (Act) and observing (Observe)

Thought: The LLM part of the Agent decides what the next step should be
Action: The agent takes an action by calling the tools with the associated arguments
Observation: The model reflects on the response from the tool

### The Thought-Action-Observation Cycle
The three components work together in a continuous loop. To use an analogy from programming, the agent uses a while loop: the loop continues until the objective of the agent has been fulfilled

In many Agent frameworks, the rules and guidelines are embedded directly into the system prompt, ensuring that every cycle adheres to a defined logic

## Thought: Internal Reasoning and the ReAct Approach
Thoughts represent the Agent’s internal reasoning and planning processes to solve the task

This utilises the agent’s Large Language Model (LLM) capacity to analyze information when presented in its prompt — essentially, its inner monologue as it works through a problem

## Chain-of-Thought (CoT)
Chain-of-Thought (CoT) is a prompting technique that guides a model to think through a problem step-by-step before producing a final answer

It typically starts with:
“Let’s think step by step.”

This approach helps the model reason internally, especially for logical or mathematical tasks, without interacting with external tools

## ReAct: Reasoning + Acting
A key method is the ReAct approach, which combines “Reasoning” (Think) with “Acting” (Act)

ReAct is a prompting technique that encourages the model to think step-by-step and interleave actions (like using tools) between reasoning steps

This enables the agent to solve complex multi-step tasks by alternating between:
Thought: internal reasoning
Action: tool usage
Observation: receiving tool output

## Comparison: ReAct vs. CoT
Feature	            Chain-of-Thought (CoT)	        ReAct
Step-by-step logic	✅ Yes	                        ✅ Yes
External tools	    ❌ No	                        ✅ Yes (Actions + Observations)
Best suited for	    Logic, math, internal tasks	     Info-seeking, dynamic multi-step tasks

## Actions: Enabling the Agent to Engage with Its Environment
Actions are the concrete steps an AI agent takes to interact with its environment

### Types of Agent Actions
There are multiple types of Agents that take actions differently:
Type of Agent	        Description
JSON Agent	            The Action to take is specified in JSON format.
Code Agent	            The Agent writes a code block that is interpreted externally.
Function-calling Agent	It is a subcategory of the JSON Agent which has been fine-tuned to generate a new message for each action

## The Stop and Parse Approach
One key method for implementing actions is the stop and parse approach
This method ensures that the agent’s output is structured and predictable:

1. Generation in a Structured Format:
The agent outputs its intended action in a clear, predetermined format (JSON or code)

2. Halting Further Generation:
Once the text defining the action has been emitted, the LLM stops generating additional tokens. This prevents extra or erroneous output

3. Parsing the Output:
An external parser reads the formatted action, determines which Tool to call, and extracts the required parameters

## Code Agents
An alternative approach is using Code Agents. The idea is: instead of outputting a simple JSON object, a Code Agent generates an executable code block—typically in a high-level language like Python

This approach offers several advantages:
Expressiveness: Code can naturally represent complex logic, including loops, conditionals, and nested functions, providing greater flexibility than JSON
Modularity and Reusability: Generated code can include functions and modules that are reusable across different actions or tasks
Enhanced Debuggability: With a well-defined programming syntax, code errors are often easier to detect and correct
Direct Integration: Code Agents can integrate directly with external libraries and APIs, enabling more complex operations such as data processing or real-time decision making

## Observe: Integrating Feedback to Reflect and Adapt
Observations are how an Agent perceives the consequences of its actions
They provide crucial information that fuels the Agent’s thought process and guides future actions
They are signals from the environment—whether it’s data from an API, error messages, or system logs—that guide the next cycle of thought

In the observation phase, the agent:

Collects Feedback: Receives data or confirmation that its action was successful (or not)
Appends Results: Integrates the new information into its existing context, effectively updating its memory
Adapts its Strategy: Uses this updated context to refine subsequent thoughts and actions

This iterative incorporation of feedback ensures the agent remains dynamically aligned with its goals, constantly learning and adjusting based on real-world outcomes

## Serverless API
In the Hugging Face ecosystem, there is a convenient feature called Serverless API that allows you to easily run inference on many models. There’s no installation or deployment required

## What is smolagents?
A library that provides a framework for developing your agents with ease
This lightweight library is designed for simplicity, but it abstracts away much of the complexity of building an Agent, allowing you to focus on designing your agent’s behavior
In short, smolagents is a library that focuses on codeAgent, a kind of agent that performs “Actions” through code blocks, and then “Observes” results by executing the code