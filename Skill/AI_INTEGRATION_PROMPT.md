# Prompt para Integración de IA y Dashboard (Nuevo Chat)

**Instrucción para el usuario:** Copia el texto que está debajo de la línea y pégalo en un **nuevo chat** de Antigravity (u otra IA) cuando estés listo para automatizar el análisis con la API.

---

**[COPIA A PARTIR DE AQUÍ]**

**Context:**
I am building a "QA Superpower" application that automates Quality Assurance for websites.
Currently, I have:
1. A React frontend ([qa-dashboard/index.html](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/index.html)) that displays QA results in beautiful tables (Designer QA, Content QA, etc.) inspired by a specific Excel checklist.
2. A PowerShell backend ([qa-dashboard/serve.ps1](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/serve.ps1)) that serves the React app on `localhost:8090`.
3. A master QA System Prompt saved in [.agents/skills/qa-agent-skill/SKILL.md](file:///C:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/.agents/skills/qa-agent-skill/SKILL.md) that dictates exactly how the AI should behave as a Senior QA Lead.

**Goal:**
I want to mix the App and the AI. I want to replace the hardcoded test data in the React frontend with a real API call to a Large Language Model (e.g., Gemini Flash), routed through my PowerShell backend.

**Specific Tasks:**

1. **Update [serve.ps1](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/serve.ps1) (Backend):**
   - Add a new route handler for a `POST` request to `/api/audit`.
   - When this endpoint receives a URL from the frontend, it should construct an API call to the Google Gemini API (or OpenAI/Claude, explicitly asking me for the API key approach).
   - The API call must use the system instructions found in [.agents/skills/qa-agent-skill/SKILL.md](file:///C:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/.agents/skills/qa-agent-skill/SKILL.md).
   - The backend must instruct the LLM to return a strict JSON payload that matches the exact structure expected by the frontend's `testData` state:
     `{ summary: [...], status: {...}, designerQA: [...], contentQA: [...] }`
   - Return this JSON to the frontend.

2. **Update [qa-dashboard/index.html](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/index.html) (Frontend):**
   - In the `handleSubmit` function of the `HeroInput` component, prevent the default action and capture the URL.
   - Show a loading state (e.g., a spinner or "Analyzing with AI..." text).
   - Instead of injecting `FREEZO_TEST_DATA`, execute a `fetch('http://localhost:8090/api/audit', { method: 'POST', body: JSON.stringify({ url: targetUrl }) })`.
   - Parse the returned JSON and pass it to the `onStart` function to render the results dynamically in the tabs.

**Constraints:**
- Do not break the existing table logic or CSS.
- Ensure PowerShell handles CORS or JSON parsing correctly.
- Provide clear instructions on how I should provide the API key to the script.

Please provide the necessary code updates for both [serve.ps1](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/serve.ps1) and [index.html](file:///c:/Users/benja/OneDrive/Desktop/_______/AI/QA%20superpower%20App/qa-dashboard/index.html) to complete this integration.
