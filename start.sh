#!/bin/bash
cd "$(dirname "$0")"
source .venv/bin/activate
set -a; [ -f .env ] && source .env; set +a
sudo systemctl start redis-server
celery -A xcsm_project worker -l info &
trap "kill $!" EXIT
python manage.py runserver
