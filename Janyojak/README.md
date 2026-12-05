# Janyojak — AI-Powered Mobile Urban Intelligence Platform

SIH 2026 • Problem Statement 26124 • Smart Automation

Janyojak turns public-transport/mobile camera data into geo-tagged urban events that can be reviewed through a government GIS dashboard.

## Working prototype included
- React + Vite citizen reporting UI
- Government officer dashboard with login
- GPS capture and optional address input
- YOLO road-damage inference using `backend/model/best.pt`
- Pothole / crack / manhole detections from the supplied trained model
- Confidence and prototype severity calculation
- SQLite complaint/event storage
- GIS map with street/satellite layers
- Verification, rejection, status updates and complaint history
- Evidence images and linked citizen reports
- Offline report queue in the browser
- Multi-language citizen UI

## SIH architecture alignment
Implemented prototype: road-damage AI + location + event storage + government GIS dashboard.

Proposed expansion (do not claim as implemented unless separately built): vehicle classification/counting, pedestrian safety analytics, ANPR/incident intelligence, waterlogging and city-scale route/traffic analytics.

## Run on Windows
### 1. Backend
```powershell
cd backend
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8002
```
Backend docs: http://127.0.0.1:8002/docs

### 2. Frontend
Open a second PowerShell:
```powershell
cd frontend
npm install
npm run dev
```
Then open the Vite URL shown in the terminal.

The frontend defaults to `http://<host>:8002` for the API. To override it:
```powershell
$env:VITE_API_BASE_URL="http://127.0.0.1:8002"
npm run dev
```

## Demo government login
Officer ID: `gov_admin`
Password: `SIH@2026`

Change these credentials and the signing secret before any real deployment.

## Model
`backend/model/best.pt` is the supplied trained YOLO model. The prototype classes are:
- pothole
- crack
- manhole

The severity rule is a transparent prototype heuristic based on confidence and relative bounding-box area; it is not a calibrated engineering road-condition standard.

## Useful files
- `frontend/src/main.jsx` — UI and API integration
- `frontend/src/style.css` — complete Janyojak UI theme
- `backend/main.py` — FastAPI API, database and YOLO inference
- `backend/model/best.pt` — trained model
- `start_backend.ps1` — one-command backend starter
- `docs/` — SIH architecture and feature-status notes
