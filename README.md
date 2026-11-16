# Din kursrepo — Enterprise Software Engineering (Chas Academy × 2Hero)

Öppna repot i en Codespace: **Code → Codespaces → Create codespace on main**. Maskinstorleken är
fast i devcontainern och Codespacen faktureras kursens organisation, inte ditt eget GitHub-konto.

## AI i Codespacen

- **Cline** är kodagenten: klicka på Cline-ikonen i vänsterlisten och skriv. Den är redan inställd på
  OpenRouter och modellen `google/gemini-4-argon` med din personliga nyckel ($20 för kursen).
- Copilot och VS Codes inbyggda chatt är avstängda.
- Nyckeln finns i miljövariabeln `OPENROUTER_API_KEY` och adressen i `OPENROUTER_BASE_URL`.
  Lägg **aldrig** nyckeln i koden, i git eller i en AI-konversation.
- En Codespace som skapades innan något ändrats i `.devcontainer/` behöver
  **Codespaces: Rebuild Container**.

## Labbet (lektion 3)

Bygg en full-stack AI-app med AI, ett steg i taget:

1. Ett API med en endpoint som svarar `hello`.
2. Ett LLM-anrop med en fast text i endpointen; endpointen returnerar det LLM:en svarar.
   OpenRouter är OpenAI-kompatibelt: bas-URL `$OPENROUTER_BASE_URL`, nyckel `$OPENROUTER_API_KEY`,
   modell `google/gemini-4-argon`.
3. En webbsida som visar svaret från endpointen.
4. Ett textfält och en skicka-knapp; endpointen anropar LLM:en med den inskickade texten.
5. Varje inskickad text och LLM-svar sparas i en databas (SQLite räcker).
6. En endpoint som listar alla inskickade texter och svar.
7. Visa alla inskickade texter och svar på sidan.
