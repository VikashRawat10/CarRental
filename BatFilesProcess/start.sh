#!/bin/bash

LOG_DIR="/Users/vipulmalyan/Workspace/JavaWorkspace/CarRental-Project/logs"
mkdir -p "$LOG_DIR"

# Start Spring Boot backend
echo "🚀 Starting Spring Boot backend..."
cd /Users/vipulmalyan/Workspace/JavaWorkspace/CarRental-Project/server || exit
mvn spring-boot:run > "$LOG_DIR/backend.log" 2>&1 &

# Wait for backend to be ready
echo "⏳ Waiting for backend to be ready on port 8080..."
while ! nc -z localhost 8080; do
  sleep 1
done
echo "✅ Backend is ready!"

# Start Angular frontend
echo "🌐 Starting Angular frontend..."
cd /Users/vipulmalyan/Workspace/JavaWorkspace/CarRental-Project/client || exit
npm install >> "$LOG_DIR/frontend.log" 2>&1
npm start -- --port 4200 >> "$LOG_DIR/frontend.log" 2>&1