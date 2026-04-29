#!/usr/bin/env bash
# ============================================================
# DataSense AI — Local Setup Script
# ============================================================
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}"
echo "  ██████╗  █████╗ ████████╗ █████╗ ███████╗███████╗███╗   ██╗███████╗███████╗"
echo "  ██╔══██╗██╔══██╗╚══██╔══╝██╔══██╗██╔════╝██╔════╝████╗  ██║██╔════╝██╔════╝"
echo "  ██║  ██║███████║   ██║   ███████║███████╗█████╗  ██╔██╗ ██║███████╗█████╗  "
echo "  ██║  ██║██╔══██║   ██║   ██╔══██║╚════██║██╔══╝  ██║╚██╗██║╚════██║██╔══╝  "
echo "  ██████╔╝██║  ██║   ██║   ██║  ██║███████║███████╗██║ ╚████║███████║███████╗"
echo "  ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═══╝╚══════╝╚══════╝"
echo -e "${NC}"
echo -e "${GREEN}🧠 AI Data Analyzer — Setup${NC}"
echo ""

# ── 1. Python venv ─────────────────────────────────────────
echo -e "${YELLOW}[1/3] Setting up Python virtual environment...${NC}"
cd backend
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip -q
pip install -r requirements.txt -q
echo -e "${GREEN}  ✅ Backend dependencies installed${NC}"
deactivate
cd ..

# ── 2. Done ────────────────────────────────────────────────
echo ""
echo -e "${GREEN}[2/3] Frontend is pure HTML — no build step needed!${NC}"

# ── 3. Instructions ────────────────────────────────────────
echo ""
echo -e "${GREEN}[3/3] Setup complete! To start:${NC}"
echo ""
echo -e "  ${BLUE}# Terminal 1 — Backend:${NC}"
echo "  cd backend && source venv/bin/activate && uvicorn main:app --reload --port 8000"
echo ""
echo -e "  ${BLUE}# Terminal 2 — Frontend:${NC}"
echo "  cd frontend && python3 -m http.server 3000"
echo ""
echo -e "  ${BLUE}# Or with Docker:${NC}"
echo "  docker-compose up --build"
echo ""
echo -e "  ${GREEN}Open: http://localhost:3000${NC}"
echo ""
