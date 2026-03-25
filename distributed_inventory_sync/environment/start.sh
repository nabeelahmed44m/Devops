#!/bin/sh
mkdir /app/logs
exec python3 main.py > /app/logs/app.log 2>&1
