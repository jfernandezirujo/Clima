//
//  WeatherIconMapper.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 20/11/2025.
//

import Foundation

struct WeatherIconMapper {
  static func mapCode(
    id: Int?,
    isNightTime: Bool = false
  ) -> String {
  
    guard let id: Int = id else { return "" }
  
    switch id {
    case 200...232:
      return "cloud.bolt.fill"
    case 300...321:
      return "cloud.drizzle.fill"
    case 500...531:
      return "cloud.rain.fill"
    case 600...622:
      return "cloud.snow.fill"
    case 701...781:
      return "cloud.fog.fill"
    case 800 where isNightTime:
      return "moon.fill"
    case 800:
      return "sun.max.fill"
    case 801 where isNightTime:
      return "cloud.moon.fill"
    case 801:
      return "cloud.sun.fill"
    case 802:
      return "cloud"
    case 803...804:
      return "cloud.fill"
    default:
      return "cloud"
    }
  }

  static func isNightTime() -> Bool {
    let hour: Int = Calendar.current.component(.hour, from: Date())
    return hour < ModelConstants.endNightTime || hour >= ModelConstants.startNightTime
  }
}
