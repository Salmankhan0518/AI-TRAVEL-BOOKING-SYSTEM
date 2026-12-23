# AI Travel Planning System using LangGraph

A real-world **Multi-Agent AI Travel Planning System** built with **LangGraph**, **LangChain**, **Groq (Llama 3.3 70B)**, **PostgreSQL**, and **Streamlit**. Four specialized agents collaborate to research flights and hotels, build a day-by-day itinerary, compile the final recommendation, and persist conversation memory across sessions.

## Features

- **Flight Search Agent:** Fetches flight options using real-time aviation data.
- **Hotel Search Agent:** Finds accommodation options matching destination and budget constraints.
- **Itinerary Planning Agent:** Generates structured day-by-day schedules and sightseeing plans.
- **Final Response Agent:** Merges flight, hotel, and itinerary outputs into a cohesive travel proposal.
- **Persistent Memory:** Stores thread/checkpoint state in PostgreSQL via `langgraph-checkpoint-postgres`.
- **Real-Time API Integration:** Combines Tavily web search with AviationStack flight lookups.
- **Streamlit Web Interface:** Interactive UI (`frontend.py`) alongside CLI execution (`main.py`).

## Tech Stack

- **Orchestration & LLM:** LangGraph, LangChain, Groq, Llama 3.3 70B
- **Database & Checkpointing:** PostgreSQL (`postgres:16` / native), `psycopg[binary,pool]`, `langgraph-checkpoint-postgres`
- **Tools & Search:** Tavily API, AviationStack API
- **Frontend & Runtime:** Streamlit, Python (`venv` / `uv`)

## Project Structure

```text
AI-TRAVEL-BOOKING-SYSTEM/
├── langgraph_env3/       # Local virtual environment (ignored by Git)
├── .env                  # API keys & DATABASE_URL (ignored by Git)
├── .gitignore
├── main.py               # CLI entry point for multi-agent testing
└── frontend.py           # Streamlit web application


## Architecture & Workflow

User Prompt
    │
    ▼
┌───────────────────┐     ┌───────────────────┐
│   Flight Agent    │     │    Hotel Agent    │
│ (AviationStack)   │     │     (Tavily)      │
└─────────┬─────────┘     └─────────┬─────────┘
          └────────────┬────────────┘
                       ▼
             ┌───────────────────┐
             │  Itinerary Agent  │
             └─────────┬─────────┘
                       ▼
             ┌───────────────────┐
             │   Final Agent     │
             └─────────┬─────────┘
                       ▼
             PostgreSQL Checkpointer
          (langgraph_memory_demo)


1. Flight Agent searches available flights.

2. Hotel Agent searches suitable hotels.

3. Itinerary Agent builds the trip schedule.

4. Final Agent combines all sections into the final response.

5. PostgreSQL stores conversation and checkpoint memory.