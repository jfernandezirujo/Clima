//
//  CityStorageManager.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 20/11/2025.
//

import Foundation

struct CityStorageManager: CityStorageManagerProtocol {
  
  // MARK: - Properties
  private let key: String = DataConstants.savedCitiesyKey
  
  // MARK: - Methods
  func save(cities: [CityWeather]) {
    let citiesDictArray: [[String: Any]] = cities.map { city in
      [
        DataConstants.latKey: city.lat,
        DataConstants.lonKey: city.lon,
        DataConstants.locationKey: city.location,
        DataConstants.temperatureKey: city.temperature,
        DataConstants.iconKey: city.icon,
        DataConstants.sunriseKey: city.sunrise,
        DataConstants.sunsetKey: city.sunset,
        DataConstants.mainKey: city.main,
        DataConstants.descriptionKey: city.description,
        DataConstants.humidityKey: city.humidity,
        DataConstants.visibilityKey: city.visibility
      ]
    }
    UserDefaults.standard.set(citiesDictArray, forKey: key)
  }
  
  func load() -> [CityWeather] {
    guard let saved: [[String: Any]] = UserDefaults.standard.array(forKey: key) as? [[String: Any]] else { return [] }
    return saved.map { dict in
      CityWeather(
        lat: dict[DataConstants.latKey] as? Double ?? .zero,
        lon: dict[DataConstants.lonKey] as? Double ?? .zero,
        location: dict[DataConstants.locationKey] as? String ?? "",
        temperature: dict[DataConstants.temperatureKey] as? String ?? "",
        icon: dict[DataConstants.iconKey] as? String ?? "",
        sunrise: dict[DataConstants.sunriseKey] as? String ?? "",
        sunset: dict[DataConstants.sunsetKey] as? String ?? "",
        main: dict[DataConstants.mainKey] as? String ?? "",
        description: dict[DataConstants.descriptionKey] as? String ?? "",
        humidity: dict[DataConstants.humidityKey] as? String ?? "0",
        visibility: dict[DataConstants.visibilityKey] as? Int ?? .zero
      )
    }
  }
}

// MARK: - protocol
protocol CityStorageManagerProtocol {
  func save(cities: [CityWeather])
  func load() -> [CityWeather]
}
