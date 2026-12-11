# Din kursrepo — Enterprise Software Engineering (Chas Academy × 2Hero)

Öppna repot i en Codespace: **Code → Codespaces → Create codespace on main**. Maskinstorleken är
fast i devcontainern och Codespacen faktureras kursens organisation, inte ditt eget GitHub-konto.

## AI i Codespacen

- **Cline** är kodagenten: klicka på Cline-ikonen i vänsterlisten och skriv. Den är redan inställd på
  OpenRouter och modellen `google/gemini-4-neon` med din personliga nyckel ($20 för kursen).
- Copilot och VS Codes inbyggda chatt är avstängda.
- Nyckeln finns i miljövariabeln `OPENROUTER_API_KEY` och adressen i `OPENROUTER_BASE_URL`.
  Lägg **aldrig** nyckeln i koden, i git eller i en AI-konversation.
- När `.devcontainer/` har ändrats: kör `git pull` och starta om Codespacen (stoppa och starta den igen).
  Det räcker. Du behöver inte välja **Rebuild Container**, även om VS Code erbjuder det efter en pull.

## Google Cloud i Codespacen

- `gcloud`, `bq` och `gsutil` installeras automatiskt (`.devcontainer/gcloud.sh`). En Codespace som fanns
  sedan tidigare får dem efter `git pull` och en omstart av Codespacen.
- Logga in med kontot och projektet som din sida på app.2hero.dev visar under **Google Cloud (GCP) Team Project**:
  `gcloud auth login <ditt användarnamn>@member.2hero.dev --no-launch-browser` och sedan
  `gcloud config set project <ditt projekt>`.
- Projektet är ditt eget och har ett kostnadstak. Stäng av det du inte använder.

## Labbet (lektion 3)

Bygg en full-stack AI-app med AI, ett steg i taget:

1. Ett API med en endpoint som svarar `hello`.
2. Ett LLM-anrop med en fast text i endpointen; endpointen returnerar det LLM:en svarar.
   OpenRouter är OpenAI-kompatibelt: bas-URL `$OPENROUTER_BASE_URL`, nyckel `$OPENROUTER_API_KEY`,
   modell `google/gemini-4-neon`.
3. En webbsida som visar svaret från endpointen.
4. Ett textfält och en skicka-knapp; endpointen anropar LLM:en med den inskickade texten.
5. Varje inskickad text och LLM-svar sparas i en databas (SQLite räcker).
6. En endpoint som listar alla inskickade texter och svar.
7. Visa alla inskickade texter och svar på sidan.
