# SATYA KAVACH

## AI-Powered Information Verification & Analysis Platform

**Satya Kavach** is an AI-powered information analysis platform designed to help users evaluate potentially misleading, manipulated, or unreliable information.

Instead of simply asking **"Is this true?"**, Satya Kavach analyzes the provided information, identifies suspicious claims and patterns, evaluates credibility, and presents the results in a simple and understandable format.

---

## 1. THE PROBLEM

The internet makes it extremely easy for misinformation and misleading content to spread.

Users frequently encounter:

* Fake or misleading claims
* Manipulated information
* Unverified social media content
* Suspicious articles or messages
* Information presented without reliable context

Traditional fact-checking can be slow, complicated, or difficult for everyday users.

**Satya Kavach aims to make information verification faster, simpler, and more accessible.**

---

## 2. OUR SOLUTION

Satya Kavach provides an AI-assisted analysis workflow where users can submit information and receive an analysis of its credibility.

The platform can:

1. Accept user-provided information
2. Analyze the content using AI
3. Identify important claims and suspicious patterns
4. Evaluate the reliability of the information
5. Present the analysis in an understandable format
6. Save analysis history for authenticated users

The goal is not to blindly replace human fact-checking, but to provide users with a **first layer of intelligent information analysis.**

---

## 3. KEY FEATURES

### AI-Powered Analysis

Analyze claims and information using an AI-powered backend.

### Intelligent Reasoning

The system breaks information into meaningful components and evaluates potential credibility issues.

### Clear Results

Analysis results are presented through a user-friendly interface instead of overwhelming users with raw AI output.

### Authentication

Users can create accounts, log in, and access protected functionality.

### Analysis History

Authenticated users can view previously performed analyses.

### Speech Assistant

The application includes speech-based interaction capabilities to improve accessibility.

### Modern Web Interface

Built with React and TypeScript for a responsive and interactive user experience.

### Backend API

The application includes server-side API routes for analysis, authentication, history, and AI services.

### Supabase Integration

Supabase is used for database and authentication-related functionality.

---

## 4. SYSTEM ARCHITECTURE

```text
                         +----------------+
                         |      USER      |
                         +-------+--------+
                                 |
                                 v
                    +-------------------------+
                    |    REACT FRONTEND       |
                    |    TypeScript + Vite    |
                    +-----------+-------------+
                                |
                                v
                    +-------------------------+
                    |       API LAYER          |
                    |                         |
                    |  Authentication         |
                    |  Content Analysis       |
                    |  History Management     |
                    +------+------------+-----+
                           |            |
                           v            v
                +----------------+  +----------------+
                |  AI SERVICES   |  |    SUPABASE    |
                |  Gemini API    |  | Database / Auth|
                +----------------+  +----------------+
```

---

## 5. TECHNOLOGY STACK

### Frontend

* React
* TypeScript
* Vite
* HTML/CSS

### Backend

* Node.js
* TypeScript
* API Routes
* Authentication Middleware

### Artificial Intelligence

* Google Gemini API

### Database and Authentication

* Supabase
* PostgreSQL

### Deployment

* Vercel

---

## 6. PROJECT STRUCTURE

```text
satyakavach-main/
|
+-- api/
|   +-- analyze.ts
|   +-- history.ts
|   |
|   +-- auth/
|   |   +-- login.ts
|   |   +-- logout.ts
|   |   +-- me.ts
|   |   +-- signup.ts
|   |
|   +-- middleware/
|   +-- services/
|   +-- utils/
|
+-- components/
|   +-- Analyzer.tsx
|   +-- InputForm.tsx
|   +-- ResultsView.tsx
|   +-- ResultsCard.tsx
|   +-- HistoryPanel.tsx
|   +-- SpeechAssistant.tsx
|
+-- contexts/
|   +-- AuthContext.tsx
|
+-- pages/
|   +-- Home.tsx
|   +-- Landing.tsx
|   +-- Login.tsx
|   +-- Signup.tsx
|   +-- HistoryView.tsx
|
+-- services/
|   +-- apiService.ts
|   +-- geminiService.ts
|
+-- supabase/
|   +-- migrations/
|
+-- App.tsx
+-- index.tsx
+-- package.json
+-- tsconfig.json
+-- vite.config.ts
+-- vercel.json
```

---

## 7. GETTING STARTED

### Prerequisites

Make sure the following are installed:

* Node.js
* npm
* Git

You will also need:

* Google Gemini API credentials
* Supabase project credentials

---

### Step 1 — Clone the Repository

```bash
git clone https://github.com/nikkcodes/Satya-Kavach.git
```

Navigate into the project:

```bash
cd Satya-Kavach
cd satyakavach-main
```

---

### Step 2 — Install Dependencies

```bash
npm install
```

---

### Step 3 — Configure Environment Variables

Create an environment file containing the required configuration.

Example:

```env
GEMINI_API_KEY=your_gemini_api_key

SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key
```

**Never commit real API keys, passwords, or service-role credentials to GitHub.**

Use environment variables to store sensitive configuration.

---

### Step 4 — Configure Supabase

Create a Supabase project and configure the required database tables.

The repository contains SQL setup and migration files:

```text
setup_db.sql
fix_db.sql
supabase_full_setup.sql
supabase/migrations/
```

Run the required SQL scripts through the Supabase SQL Editor.

---

### Step 5 — Run the Application

Start the development server:

```bash
npm run dev
```

The application will be available through the local development server.

---

## 8. HOW IT WORKS

```text
User Input
    |
    v
Content Analysis
    |
    v
Claim and Pattern Identification
    |
    v
AI Processing
    |
    v
Credibility Analysis
    |
    v
Structured Results
    |
    v
User
```

Satya Kavach combines frontend interaction, backend APIs, AI processing, authentication, and database services into a single information-analysis workflow.

---

## 9. SECURITY

Satya Kavach uses authentication and server-side API functionality to protect user-specific features.

Important security practices:

* Keep API keys server-side
* Never expose service-role credentials in frontend code
* Use environment variables for secrets
* Validate authenticated requests
* Configure appropriate database permissions
* Use HTTPS in production
* Never commit `.env` files containing secrets

---

## 10. USE CASES

Satya Kavach can assist:

* Students evaluating information online
* Social media users checking suspicious claims
* Researchers performing preliminary information analysis
* Content creators evaluating sources
* Organizations monitoring potentially misleading information
* Users who want a quick first-pass analysis of questionable content

---

## 11. WHY SATYA KAVACH?

The internet does not have an information shortage.

It has a **trust problem**.

Satya Kavach is built around a simple principle:

> **Give users an intelligent layer of protection before they trust or share information.**

Instead of expecting every user to become an expert fact-checker, Satya Kavach helps users understand **why information may or may not be trustworthy.**

---

## 12. FUTURE DEVELOPMENT

Planned or potential improvements include:

* Automated web-source verification
* Real-time news credibility analysis
* Browser extension
* Mobile application
* Multi-language analysis
* Advanced credibility scoring
* Source reliability graphs
* Multi-agent verification pipeline
* Automatic evidence and citation collection
* Collaborative fact-checking
* Real-time misinformation monitoring

---

## 13. LIMITATIONS

Satya Kavach is an AI-assisted information analysis system.

AI-generated analysis should **not be treated as absolute proof of truth or falsehood**.

Important claims should be independently verified using reliable primary sources and trusted fact-checking organizations.

The platform is designed to **assist human judgment, not replace professional journalism, research, or fact-checking.**

---

## 14. CONTRIBUTING

Contributions, suggestions, and improvements are welcome.

To contribute:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test the application
5. Commit your changes
6. Open a pull request

---

## 15. LICENSE

This project is currently provided for educational, research, and hackathon purposes.

---

# SATYA KAVACH

**Think before you trust.
Verify before you share.**

**React | TypeScript | Gemini | Supabase | Vercel**
