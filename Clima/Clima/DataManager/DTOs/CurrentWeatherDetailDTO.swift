//
//  CurrentWeatherDetailDTO.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 17/11/2025.
//

import Foundation

struct CurrentWeatherDTO: Decodable {
  struct Main: Decodable {
    let temp: Double
  }

  struct WeatherItem: Decodable {
    let main: String
    let description: String
    let icon: String
  }
  let name: String
  let main: Main
  let weather: [WeatherItem]
}


struct CurrentWeatherDetailDTO: Decodable {
  let coord: CoordDTO
  let weather: [WeatherInfoDTO]
  let main: MainDTO
  let visibility: Int?
  let dt: TimeInterval
  let sys: SysDTO
  let name: String?
  let timezone: Int
}

struct CoordDTO: Decodable {
  let lon: Double
  let lat: Double
}

struct WeatherInfoDTO: Decodable {
  let id: Int
  let main: String
  let description: String
}

struct MainDTO: Decodable {
  let temp: Double
  let humidity: Int
}

struct SysDTO: Decodable {
  let sunrise: TimeInterval
  let sunset: TimeInterval
}
