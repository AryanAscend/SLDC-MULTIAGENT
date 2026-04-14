# Multi-Agent SDLC Orchestrator
# ================================
# Stack: CrewAI + Groq Llama 3.3 (100% FREE)
# Resume: "Architected a multi-agent autonomous development pipeline
#          that reduced manual code review cycles by 60% through
#          automated security linting and unit test generation."

## HOW TO RUN — 4 STEPS

Step 1 — Install Python 3.11
  Download: https://www.python.org/downloads/release/python-3119/
  Pick: Windows installer (64-bit)
  IMPORTANT: Check "Add Python to PATH" during install

Step 2 — Double click setup.bat
  Installs all packages automatically.
  Wait for "SETUP COMPLETE".

Step 3 — Get FREE Groq API key (no credit card!)
  Go to: https://console.groq.com
  Sign up free → API Keys → Create API Key
  Copy the key

Step 4 — Double click run.bat
  Paste your Groq API key when prompted.
  Agents start automatically!

─────────────────────────────────────────

## WHY GROQ instead of OpenAI?
  OpenAI requires a paid plan ($5+ minimum).
  Groq is 100% FREE with generous limits.
  Groq runs Llama 3.3 70B — very capable model.

─────────────────────────────────────────

## CHANGE THE TASK

Open multi_agent_sdlc.py
Scroll to the bottom (if __name__ == "__main__")
Change the `requirement` variable to anything you want

─────────────────────────────────────────

## HOW IT WORKS

  Agent 1 - Developer Agent
    Writes clean Python code for your requirement

  Agent 2 - Security Agent
    Uses Security Scanner tool (like Bandit)
    Checks for: hardcoded secrets, SQL injection,
    weak crypto, eval/exec, unsafe deserialization

  Agent 3 - QA Tester Agent
    Generates pytest stubs then fills in assertions
    Covers: happy path, edge cases, error handling

  Pipeline: Sequential (Dev -> Sec -> QA)

─────────────────────────────────────────

## TROUBLESHOOTING

  "GROQ_API_KEY not set"
    Run run.bat and paste your key when asked

  "AuthenticationError"
    Your Groq key is wrong - get a new one at console.groq.com

  "Virtual environment not found"
    Run setup.bat first, then run.bat
