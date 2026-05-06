#!/bin/bash

 # General logging
export DEBUG=1

# Shared API Celery worker
export DEBUG_SHARED_TASK=1



python3 manage.py migrate
python3 manage.py runserver 0.0.0.0:8000

exec "$@"
