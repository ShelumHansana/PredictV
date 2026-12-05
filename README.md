<div align="center">

<!-- Animated Hero Banner -->
<img src="./.github/assets/hero.svg" alt="PredictV — Petrol Motorbike Fault Finder" width="100%" />

<br/>

<!-- Animated Typing Tagline -->
<a href="https://github.com/ShelumHansana/PredictV">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=16&duration=2600&pause=1000&color=C084FC&center=true&vCenter=true&repeat=true&width=800&height=38&lines=Hybrid+Expert+System+%2B+RandomForest+ML+Motorbike+Diagnostics;Interactive+Three.js+3D+Motorbike+Scene+%E2%80%A2+English+%26+Sinhala+(%E0%B7%83%E0%B7%92%E0%B6%82%E0%B7%84%E0%B6%BD);98.1%25+Blocked+5-Fold+CV+on+55%2C999+EngineFaultDB+Gas+Readings;Zero-Config+Single-Command+Setup+(npm+run+dev)+%2B+Docker+Ready" alt="PredictV Highlights" />
</a>

<p align="center">
  <img src="https://img.shields.io/badge/Version-v3.0.0-A855F7?style=for-the-badge" alt="v3.0.0" />
  <img src="https://img.shields.io/badge/React_18-TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white" alt="TypeScript" />
  <img src="https://img.shields.io/badge/Three.js-3D_Visualizer-000000?style=for-the-badge&logo=threedotjs&logoColor=white" alt="Three.js" />
  <img src="https://img.shields.io/badge/FastAPI-SQLAlchemy-009688?style=for-the-badge&logo=fastapi&logoColor=white" alt="FastAPI" />
  <img src="https://img.shields.io/badge/scikit--learn-98.1%25_CV-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white" alt="scikit-learn" />
  <img src="https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker" />
</p>

<p align="center">
  <a href="#-how-a-diagnosis-is-produced">⚙️ Diagnostic Engine</a> •
  <a href="#-3d-showcase--interface">🏍️ 3D Showcase</a> •
  <a href="#-quick-start">🚀 Quick Start</a> •
  <a href="#-model-benchmarks">📊 Model Results</a> •
  <a href="#-engineering-transparency--limitations">🔍 Limitations</a>
</p>

</div>

---

## 🌟 Overview

**PredictV** is a bilingual (**English & Sinhala / සිංහල**), light/dark-themed diagnostic web application for petrol motorbikes. Riders answer a guided sequence of questions about their bike, overdue maintenance, symptoms, and optional exhaust-gas test sheet values—and receive ranked candidate faults, transparent explanations of *why* each fault matched, Sri Lankan emission compliance checks, and step-by-step repair instructions.

<div align="center">
  <img src="./.github/assets/diagnostic-pipeline.svg" alt="PredictV 4-Stage Hybrid Diagnostic Pipeline" width="100%" />
</div>

---

## 🏍️ 3D Showcase & Interface

<div align="center">
  <img src="frontend/public/showcase/street-bike.webp" alt="Street Bike Showcase" width="32%" />
  <img src="frontend/public/showcase/front-angle.webp" alt="Front Angle Inspection" width="32%" />
  <img src="frontend/public/showcase/rear-angle.webp" alt="Rear Exhaust & Drivetrain" width="32%" />
  <br/>
  <sub><i>Interactive Three.js procedural 3D motorbike inspection scene paired with studio showcase perspectives, bilingual EN/SI localization, and light/dark UI tokens.</i></sub>
</div>

---

## 🛠️ Architecture & Stack

| Layer | Stack | Responsibility |
| :--- | :--- | :--- |
| **Frontend** | React 18, TypeScript, Vite, React Router, **Three.js** | Multi-step diagnostic wizard, interactive 3D motorbike figure, EN/SI i18n & light/dark themes |
| **Backend API** | **FastAPI**, Pydantic, **SQLAlchemy** | Hybrid inference orchestration, validation, anonymous session history & mechanic feedback API |
| **Database** | **SQLite** (`backend/data/predictv.db` or any `DATABASE_URL`) | Stores diagnosis history (`diagnoses`) and confirmed workshop repairs (`feedback`) |
| **Machine Learning** | **scikit-learn** `RandomForestClassifier` | Exhaust-gas mixture classification (`EngineFaultDB`) & learned symptom re-ranker |
| **DevOps & Runner** | Zero-dependency `scripts/run.mjs` + **Docker** | Automatic `.venv` provisioning, model version checks, unified test suite & single-port container |

---

## 🚀 Quick Start

All you need is **Node.js 18+** and **Python 3.10+**. Everything else bootstraps automatically:

```bash
git clone https://github.com/ShelumHansana/PredictV.git
cd PredictV

npm run dev
```

> [!TIP]
> **Zero Manual Setup!** On first run, `scripts/run.mjs` automatically creates `.venv`, installs Python and frontend dependencies, retrains the `scikit-learn` models if your local version differs from the saved artifacts, and starts both FastAPI and Vite with live reload at **`http://localhost:5173`**.

### Available Commands

| Command | Description |
| :--- | :--- |
| `npm run dev` | Starts FastAPI backend + React/Vite frontend with hot reload |
| `npm test` | Runs **20 backend pytest suites** + frontend TypeScript type-checking |
| `npm run build` | Compiles production frontend bundle into `frontend/dist` |
| `npm start` | Builds and serves both the API and SPA from a single production port |
| `npm run train` | Retrains the exhaust-gas RandomForest models (`mixture_full` & `mixture_basic`) |
| `npm run train:symptoms` | Trains the learned symptom model from confirmed mechanic feedback (`≥ 150` cases) |

### Run with Docker
```bash
docker build -t predictv .
docker run -p 8000:8000 predictv
```

---

## ⚙️ How a Diagnosis is Produced

```mermaid
flowchart LR
    Input["📝 Rider Answers\n(Bike, Service, Symptoms, Gas)"] --> Rules["⚖️ 11-Fault Rule Engine\n(knowledge.py + engine.py)"]
    Input --> EcoSri["🌿 Sri Lanka EcoSri Check\n(CO ≤ 4%, HC ≤ 6,000 ppm)"]
    Input --> RF["🌲 Mixture RandomForest\n(Normal / Rich / Lean-Ignition)"]
    Rules & EcoSri & RF --> Ranker["🎯 Hybrid Evidence Aggregator"]
    Feedback[("🔧 Mechanic Feedback DB\n(Active once ≥ 150 cases)")] -.-> Ranker
    Ranker --> Output["✅ Ranked Faults + Why + Fixes\n(English & සිංහල)"]
```

1. **Expert Rule System (`knowledge.py`, `engine.py`):** Evaluates 11 motorbike faults against reported symptoms, overdue service items, and gas readings using workshop troubleshooting weights.
2. **Sri Lankan Emission Compliance:** Checks CO and HC against official Sri Lankan in-use petrol motorcycle limits (**CO ≤ 4%**, **HC ≤ 6,000 ppm**, per [EcoSri Standards](https://ecosri.lk/?p=5723)).
3. **Domain-Gated Mixture ML (`mixture_*.joblib`):** RandomForest trained on **EngineFaultDB** classifies exhaust gas into *normal*, *rich*, or *lean-or-ignition*. Inputs outside training bounds are safely rejected, and the ML model only reinforces faults corroborated by rider evidence.
4. **Learned Symptom Model (`train_symptoms.py`):** Riders can submit what their mechanic actually fixed. Once at least **150 confirmed cases** are recorded, `npm run train:symptoms` trains a secondary classifier to re-rank results—with zero synthetic data.

---

## 📊 Model Benchmarks

Metrics are written to `backend/models/metrics.json` by `backend/ml/train.py` and surfaced live on the in-app *"How it works"* page (`scikit-learn 1.9.1`):

| Model Variant | Input Features | Random 80/20 Hold-Out | **Blocked 5-Fold CV** *(Recommended)* |
| :--- | :--- | :---: | :---: |
| **`mixture_full`** | `CO`, `HC`, `CO₂`, `O₂`, `Lambda` | `99.9%` | **`98.1% ± 3.5%`** |
| **`mixture_basic`** | `CO`, `HC` | `93.0%` | **`90.8% ± 2.8%`** |

> [!NOTE]
> **Why Blocked 5-Fold CV?** Laboratory gas rows are consecutive time-series readings, so random splits leak near-identical neighbors across train/test. Blocked cross-validation reflects true generalization.

---

## 🔍 Engineering Transparency & Limitations

1. **Cross-Domain Exhaust Dataset:** `EngineFaultDB` (`backend/data/raw/EngineFaultDB_Final.csv` — 55,999 lab readings, IEEE Access 2023, GPL-3.0; see `backend/data/SOURCE.md`) was recorded on a 1.4 L C14NE petrol engine because no public labeled motorbike emission/fault dataset exists. Consequently, ML predictions never raise a fault standalone without matching rider symptoms.
2. **Merged Lean / Low-Voltage Class:** Separating all four raw classes yields `74%` accuracy due to 50/50 overlap between lean mixture and low ignition voltage; merging them into `lean-or-ignition` ensures reliable separation.
3. **Heuristic Rule Weights:** Rule scores represent structured workshop troubleshooting match strength (*Likely / Possible*), not calibrated probabilities.
4. **Privacy-Preserving History:** No user accounts are required; history uses an anonymous `HttpOnly` browser cookie.

---

## 📂 Project Structure

```text
PredictV/
├── package.json              # Unified npm scripts delegated to scripts/run.mjs
├── scripts/run.mjs           # Zero-dependency Python/Node environment & build orchestrator
├── Dockerfile                # Multi-stage single-port production container
├── backend/
│   ├── app/
│   │   ├── main.py           # FastAPI entry point & static SPA host in production
│   │   ├── engine.py         # Hybrid rule + ML diagnostic engine
│   │   ├── knowledge.py      # 11 faults, symptoms, bilingual (EN/SI) fixes & EcoSri limits
│   │   ├── features.py       # Feature vector encoding for learned symptom model
│   │   ├── routers/          # meta.py & diagnoses.py REST endpoints
│   │   └── db.py             # SQLAlchemy models (diagnoses & mechanic feedback)
│   ├── ml/                   # train.py (EngineFaultDB RF) & train_symptoms.py
│   ├── data/                 # EngineFaultDB_Final.csv & dataset attribution (SOURCE.md)
│   └── tests/                # 20 automated backend & ML pytest test cases
└── frontend/
    └── src/
        ├── pages/            # HomePage, CheckPage, ResultPage, HistoryPage, AboutPage
        ├── components/scene/ # Interactive Three.js 3D motorbike builder (BikeCanvas)
        ├── components/check/ # BikeStep, ServiceQuestion, SymptomStep, EmissionStep
        ├── components/result/# Verdict, FaultCard, EmissionCard, FeedbackForm
        └── i18n/             # Full English & Sinhala localization dictionaries
```

---

<div align="center">

**Designed & Engineered by [Shelum Hansana](https://github.com/ShelumHansana)**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:070812,50:221236,100:a855f7&height=110&section=footer" width="100%" alt="Footer" />

</div>
