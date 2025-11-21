//
//  CurrentWeatherMapper.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import Foundation

struct CurrentWeatherMapper {
  
  static func map(
    from weatherDTO: CurrentWeatherDetailDTO,
    cityName: String
  ) -> CityWeather {

    let timezon: Int = weatherDTO.timezone

    return CityWeather(
      lat: weatherDTO.coord.lat,
      lon: weatherDTO.coord.lon,
      location: cityName,
      temperature: String(format: ModelConstants.stringFormatterCelsius, "\(weatherDTO.main.temp)"),
      icon: WeatherIconMapper.mapCode(
        id: weatherDTO.weather.first?.id,
        isNightTime: WeatherIconMapper.isNightTime()
      ),
      sunrise: TimeFormatter.formatTime(
        timeInterval: weatherDTO.sys.sunrise,
        timezone: timezon
      ),
      sunset:TimeFormatter.formatTime(
        timeInterval: weatherDTO.sys.sunset,
        timezone: timezon
      ) ,
      main: weatherDTO.weather.first?.main ?? "",
      description:  weatherDTO.weather.first?.description ?? "",
      humidity: "\(weatherDTO.main.humidity)",
      visibility: (weatherDTO.visibility ?? .zero) /  ModelConstants.visibilityDivider
    )
  }
}
