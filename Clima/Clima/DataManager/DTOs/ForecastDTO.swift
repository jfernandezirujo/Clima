//
//  ForecastDTO.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import Foundation

struct ForecastDTO: Decodable {
  let list: [ForecastEntryDTO]
}

struct ForecastEntryDTO: Decodable {
  let dt: TimeInterval
  let dt_txt: String
  let main: ForecastMainDTO
  let weather: [ForecastWeatherDTO]
}

struct ForecastMainDTO: Decodable {
  let tempMin: Double
  let tempMax: Double
  
  enum CodingKeys: String, CodingKey {
    case tempMin = "temp_min"
    case tempMax = "temp_max"
  }
}

struct ForecastWeatherDTO: Decodable {
  let id: Int
}
