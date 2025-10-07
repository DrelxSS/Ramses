#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

# --- Build Step ---
echo "Building the website..."
./build.sh

# --- Server Setup ---
PORT=8000
echo "Starting a server on port $PORT..."
python3 -m http.server $PORT --directory public &
SERVER_PID=$!

# Give the server a moment to start
sleep 2

# --- Test Step ---
echo "Running tests..."
if curl -s http://localhost:$PORT | grep -q "<title>BarajaStudio - Barajas Personalizadas Profesionales</title>"; then
  echo "Test PASSED: Title found."
  # --- Cleanup ---
  kill $SERVER_PID
  exit 0
else
  echo "Test FAILED: Title not found."
  # --- Cleanup ---
  kill $SERVER_PID
  exit 1
fi