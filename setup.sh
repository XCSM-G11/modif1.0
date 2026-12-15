#!/bin/bash
set -e
cd "$(dirname "$0")"
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
[ -f .env ] || cp .env.example .env
python manage.py migrate
echo "Installation terminée. Remplissez .env (MONGO_URI, GEMINI_API_KEY), puis: python manage.py createsuperuser && ./start.sh"
