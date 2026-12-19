# SHORT.CUT

A full-stack URL shortener. Paste a long link, get a short one, and anyone who opens the short link is redirected to the original page.

**Live demo:** [short-cut-qzkg.onrender.com](https://short-cut-qzkg.onrender.com/)

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-339933?logo=nodedotjs&logoColor=white)
![Express](https://img.shields.io/badge/Express-000000?logo=express&logoColor=white)
![MongoDB](https://img.shields.io/badge/MongoDB-47A248?logo=mongodb&logoColor=white)

## Features

- Shorten any link with one click
- Short links redirect to the original URL
- Links without `http://` or `https://` are handled automatically
- Responsive Flutter web UI for mobile, tablet and desktop
- Loading indicator and error messages while a link is being created
- REST API built with Express and stored in MongoDB

## Tech Stack

| Layer    | Technology                                      |
| -------- | ----------------------------------------------- |
| Frontend | Flutter (web), Dart, `http`, `responsive_builder` |
| Backend  | Node.js, Express                                |
| Database | MongoDB with Mongoose                           |
| IDs      | `nanoid` (8-character short IDs)                |

## Project Structure

```
SHORT.CUT/
├── Backend/      # Node.js + Express API
├── lib/          # Flutter app source (UI, API calls, components)
├── web/          # Flutter web entry files
├── assets/       # Images and static assets
├── build/web/    # Compiled Flutter web build
└── pubspec.yaml  # Flutter dependencies
```

## How It Works

1. The user enters a long URL in the Flutter app.
2. The app sends it to the backend, which generates an 8-character ID with `nanoid` and saves the pair in MongoDB.
3. The backend returns the short ID and the app displays the short link.
4. When someone opens the short link, the backend looks up the ID and redirects to the original URL. If the ID doesn't exist, it responds with `404`.

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Node.js](https://nodejs.org) 18 or newer
- A MongoDB database ([MongoDB Atlas](https://www.mongodb.com/atlas) or a local instance)

### 1. Clone the repository

```bash
git clone https://github.com/rbose101/SHORT.CUT.git
cd SHORT.CUT
```

### 2. Run the backend

```bash
cd Backend
npm install
```

Create a `.env` file in `Backend/`:

```env
PORT=8000
MONGO_URI=your_mongodb_connection_string
```

Start the server:

```bash
npm start
```

### 3. Run the Flutter app

From the project root:

```bash
flutter pub get
flutter run -d chrome
```

Make sure the API base URL in `lib/api/api.dart` points to your running backend (for example `http://localhost:8000`).

## API

### Create a short link

`POST /url`

Request body:

```json
{ "url": "https://example.com/a/very/long/link" }
```

Response `201`:

```json
{ "msg": "URL Created", "url": "aB3dE9xZ" }
```

| Status | Meaning                  |
| ------ | ------------------------ |
| `201`  | Short link created       |
| `400`  | No URL provided          |
| `500`  | Internal server error    |

### Open a short link

`GET /:id`

Redirects to the original URL, or returns `404` with `{ "msg": "URL Not Found" }` if the ID doesn't exist.

## Deployment

The app is deployed on [Render](https://render.com). To build the Flutter web bundle yourself:

```bash
flutter build web
```

## Author

Built by [rbose101](https://github.com/rbose101).
