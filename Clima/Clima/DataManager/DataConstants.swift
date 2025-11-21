//
//  DataConstants.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 17/11/2025.
//

enum DataConstants {
  static let key: String = "93d3218a89b44d876c7869a02268a3ce"
  static let currentLocationWeatherUrl: String = "https://api.openweathermap.org/data/2.5/weather?appid=%@&units=metric&lat=%@&lon=%@"
  static let forecastUrl: String = "https://api.openweathermap.org/data/2.5/forecast?appid=%@&units=metric&lat=%@&lon=%@"
  static let citiesUUrl = "https://api.openweathermap.org/geo/1.0/direct?q=%@&limit=%d&appid=%@"
  static let citiesLimit: Int = 5
  static let latKey: String = "lat"
  static let lonKey: String = "lon"
  static let locationKey: String = "location"
  static let temperatureKey: String = "temperature"
  static let iconKey: String = "icon"
  static let sunriseKey: String = "sunrise"
  static let sunsetKey: String = "sunset"
  static let mainKey: String = "main"
  static let descriptionKey: String = "description"
  static let humidityKey: String = "humidity"
  static let visibilityKey: String = "visibility"
  static let savedCitiesyKey: String = "SavedCities"
}
