FROM python:3.12-slim

WORKDIR /app

RUN pip install --no-cache-dir --retries 15 --timeout 180 \
    "psycopg[binary,pool]" \
    langgraph-checkpoint-postgres \
    python-dotenv \
    langgraph \
    langchain \
    langchain-groq \
    langchain-tavily \
    tavily-python \
    requests \
    streamlit

COPY . .