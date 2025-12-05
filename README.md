# Mahkame – Court Case Management System

Mahkame is a full-featured court case management system built as a graduation project using **Flutter** for the frontend, **Firebase** for authentication and cloud storage, and a custom **REST API backend** for business logic and data persistence.

The app is designed to simulate a real-world court environment:

- It allows registering and managing **cases, parties, and hearing sessions**.
- It provides a structured workflow for **adding, updating, and tracking** legal cases.
- It integrates with a backend API to store and retrieve data, while **Firebase Authentication** secures user access.

This is not just a simple UI demo – it is a **multi-screen, data-driven application** that follows a modular architecture suitable for production-style systems.
 ## 🧭 Screens & User Flows

The app consists of multiple screens (modules), each one connected to the backend API and/or Firebase:

### 🔐 Authentication

- **Login Screen**
  - Built with Flutter form widgets and validation.
  - Uses **Firebase Authentication** (email/password or custom token) to authenticate users.
  - On successful login, the app retrieves user information from the backend API.

### ⚖️ Cases Management

- **Cases List Screen**
  - Displays all cases loaded from the **REST API** (e.g. `/cases` endpoint).
  - Supports searching and filtering by case number, party name, or status.
- **Case Details Screen**
  - Shows full case information: parties, subject, type, court, and current status.
  - Fetches data from the API using the case ID.
- **Add / Edit Case Screen**
  - A Flutter form that allows creating or updating a case.
  - Sends requests to the backend API (e.g. `POST /cases`, `PUT /cases/{id}`).

### 📅 Sessions (Hearings)

- **Sessions List Screen**
  - Lists all sessions (hearings) linked to a specific case.
  - Data is fetched from the API (`/cases/{id}/sessions`).
- **Add Session Screen**
  - Allows the user to schedule a new hearing date and time.
  - Validates date/time on the client side with Flutter, then stores it through the API.

### 👥 Parties (Plaintiffs / Defendants / Lawyers)

- **Parties Management Screen**
  - View and manage all parties connected to a case.
  - Each party is a separate entity stored in the backend (e.g. `/parties`).
  - Linked with cases through relations handled by the API.

### 📊 Dashboard

- **Dashboard / Home Screen**
  - Built in Flutter using responsive layouts.
  - Shows summarized statistics retrieved from the API:
    - Number of open cases
    - Number of closed cases
    - Upcoming sessions
  - Provides quick navigation to cases and sessions modules.

---

## 🧱 How Flutter, Firebase, and the API work together

- **Flutter**
  - Handles all UI, navigation, and state management.
  - Organized into feature-based modules (`auth`, `cases`, `sessions`, `dashboard`).

- **Firebase**
  - Used mainly for **Authentication** (login, user identity).
  - Optionally used for **Cloud Storage** (storing documents, attachments, or backups).

- **REST API Backend**
  - Responsible for the **core business logic**:
    - Creating, updating, deleting cases and sessions.
    - Managing parties and their relations to cases.
  - Flutter app communicates with the API via HTTP calls using a dedicated `ApiClient` service.
