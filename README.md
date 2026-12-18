# AI Chatbot for Assisting Senior Assistance with Digital Services

Simple, accessible full-stack starter scaffold.

## Tech

- Frontend: Flutter (web)
- Backend: Node.js + Express
- Database: MongoDB Atlas + Mongoose
- AI: OpenAI

## Project Structure

```
ai-assistant/
  frontend/
  backend/
  README.md
  .gitignore
```

## Backend Setup

1. Install dependencies:

```bash
cd backend
npm install
```

2. Create `backend/.env` using `backend/.env.example` as a reference.

Important: do not commit `.env` (it is already ignored).

3. Start the server:

```bash
npm run dev
```

Endpoints:

- `GET /api/health`
- `POST /api/chat` with JSON: `{ "message": "..." }`

## Frontend Setup (Flutter Web)

1. Install dependencies:

```bash
cd frontend
flutter pub get
```

2. Run:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:5000
```

## Notes

- If `MONGODB_URI` is not set, the backend starts without saving conversations.
- If `OPENAI_API_KEY` is not set, `/api/chat` returns an error until configured.

