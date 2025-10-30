#!/bin/bash

# Script to start the weather-mcp-server with API key configuration

echo "Weather MCP Server Startup Script"
echo "=================================="

# Check if Google Gemini API key is already set in environment
if [ -z "$GOOGLE_GEMINI_API_KEY" ]; then
    echo "Google Gemini API key not found in environment."
    echo -n "Please enter your Google Gemini API key: "
    read -s API_KEY
    echo  # New line after reading password
    export GOOGLE_GEMINI_API_KEY="$API_KEY"
    echo "API key loaded into environment."
else
    echo "Using existing GOOGLE_GEMINI_API_KEY from environment."
fi

echo
echo "Building the weather-mcp-server..."
cd /home/deeone/IdeaProjects/weather-mcp-server
mvn clean package -DskipTests

if [ $? -ne 0 ]; then
    echo "Build failed. Exiting."
    exit 1
fi

echo
echo "Starting the weather-mcp-server..."

# Start the server with the API key
java -DGOOGLE_GEMINI_API_KEY="$GOOGLE_GEMINI_API_KEY" -jar target/weather-mcp-server-0.0.1-SNAPSHOT.jar

echo
echo "Server stopped."