NOTE:  This is a test project only!  It exists just to test some workflows and agent assignments over slack.  Please ignore unless you like looking at in-flight demos of agentic coding flows!

# usdagent

**USD Asset Generation API** — creates USD assets from text descriptions via API, supports iterative refinement, web UI with Google Drive integration.

## Overview

usdagent is an open-source service that lets you generate Universal Scene Description (USD) 3D assets from plain-text descriptions. It exposes a REST API for programmatic access and a web UI for interactive use.

Key features:
- **Text-to-USD generation**: POST a description, get back a USD file
- **Iterative refinement**: PATCH an existing asset with feedback to improve it
- **Web viewer**: Preview generated USD assets in your browser
- **Google Drive export**: One-click export to Google Drive

## Quick Start

```bash
# Create venv and install dependencies
make install-dev

# Run the API server with auto-reload
make dev

# Open http://localhost:8000/ui for the web UI
```

Run `make help` to see all available targets.

## Google Drive Setup

To enable the **Export to Drive** feature you need a Google Cloud OAuth 2.0 client.

### 1. Create OAuth credentials

1. Go to the [Google Cloud Console](https://console.cloud.google.com/) and select (or create) a project.
2. Enable the **Google Drive API**: APIs & Services → Library → search "Google Drive API" → Enable.
3. Go to **APIs & Services → Credentials → Create Credentials → OAuth client ID**.
4. Choose **Web application**.
5. Under **Authorized redirect URIs** add:
   ```
   http://localhost:8000/auth/google/callback
   ```
   (Add your production URL here when deploying.)
6. Download the credentials JSON or copy the **Client ID** and **Client Secret**.

### 2. Set environment variables

```bash
export GOOGLE_CLIENT_ID="your-client-id.apps.googleusercontent.com"
export GOOGLE_CLIENT_SECRET="your-client-secret"
```

Or add them to a `.env` file (never commit this file).

### 3. OAuth flow

| Step | What happens |
|------|-------------|
| User clicks **Export to Drive** | Browser redirects to `/auth/google` |
| Google consent screen | User grants Drive file access |
| Callback | Server stores credentials in-memory for the session |
| Export | Asset `.usda` file is uploaded; a link to the file is shown |

> **Note:** Credentials are stored in-memory only and are lost on server restart. For production, persist them in a database or secrets manager.

## API

| Method | Path | Description |
|--------|------|-------------|
| POST | `/assets` | Create a new USD asset from a text description |
| GET | `/assets/{id}` | Retrieve an asset and its status |
| PATCH | `/assets/{id}/refine` | Iteratively refine an existing asset |
| GET | `/ui` | Web UI for asset viewer and Google Drive export |
| GET | `/auth/google` | Initiate Google OAuth2 flow |
| GET | `/auth/google/callback` | OAuth2 callback (handled automatically) |
| GET | `/auth/google/status` | Returns `{"authenticated": bool}` |
| POST | `/assets/{id}/export/drive` | Upload asset to authenticated user's Drive |

See [docs/api.md](docs/api.md) for the full API spec.

## Architecture

See [docs/architecture.md](docs/architecture.md) for the high-level design.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidelines.

<!-- ai-template:narrative:start -->
## The Totally True and Not At All Embellished History of usdagent

### The continuing adventures of Jordan Hubbard and Sir Reginald von Fluffington III

> *Part 11 of an ongoing chronicle. [← Part 10: WebMux](https://github.com/jordanhubbard/webmux#the-totally-true-and-not-at-all-embellished-history-of-webmux) | [Part 12: Theseus →](https://github.com/jordanhubbard/Theseus#the-totally-true-and-not-at-all-embellished-history-of-theseus)*
> *[Chronicle index](https://github.com/jordanhubbard/ai-template/blob/main/CHRONICLE.md) · Ordered by first recorded AI-assisted commit.*

“This is only a test project,” the programmer announced.

Sir Reginald von Fluffington III had heard this before. In his private classification system, the phrase belonged beside “a quick experiment” and “I will be finished before dinner.”

The experiment concerned agents, workflow assignments, and the production of Universal Scene Description assets from text. A request would arrive at an API. An asset would come back. Further feedback could refine it. This sounded admirably bounded until the programmer mentioned a browser viewer and Google Drive export.

Sir Reginald lowered his head onto the desk with the care of a magistrate declining jurisdiction.

The API acquired `POST /assets`, a way to retrieve an asset, and a refinement endpoint. The web interface supplied a place to look at the result. OAuth supplied an opportunity for the programmer to explain redirect URIs to a cat who had successfully redirected every conversation toward lunch without ever registering a callback.

“An asset should be something you can inspect,” the programmer said. “Then you can ask for a change.”

Sir Reginald inspected a pen. He requested a change in its altitude by moving it over the edge of the desk. The operation completed without authentication.

The project remained a demonstration. Its README said so at the top, where an optimistic reader would have to pass it on the way to the instructions. Even the credential-storage limitation was written down: a restarted service would not magically remember an in-memory session. The programmer had, for once, given the small experiment a prominently labeled boundary.

Sir Reginald found this encouraging, though not enough to endorse it. His outstanding refinement request concerned the generated scene's lack of a sufficiently large food bowl.

<!-- ai-template:narrative:end -->

## License

Apache 2.0
