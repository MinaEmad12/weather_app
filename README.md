# Weather App

![Weather App Banner](screenshot/weather_screen.png)

A Flutter weather application that allows users to search for any city and view real-time weather conditions, temperature details, and dynamic UI themes using Cubit state management and REST API integration.

## Features
- **City Weather Search:** Search for any city worldwide to fetch up-to-date weather data.
- **Dynamic UI States:** Smooth handling of empty state, search view, and weather result screens.
- **Detailed Forecast Info:** Displays current temperature, max/min temperatures, weather condition, and last update time.
- **Secure API Configuration:** Protects the Weather API key using `flutter_dotenv` and environment variables.

## Tech Stack
- **Flutter & Dart**
- **State Management:** Cubit (`flutter_bloc`)
- **Networking:** REST API Integration
- **Environment Security:** `flutter_dotenv`

## App Showcase

### Empty State (No Data)
![Empty State Screen](screenshot/no_data_screen.png)

### Search City
![Search City Screen](screenshot/search_screen.png)

## Getting Started
1. Clone the repository.
2. Create a `.env` file in the project root based on `.env.example`.
3. Add your Weather API key inside `.env`:
   ```env
   WEATHER_API_KEY=your_weather_api_key_here