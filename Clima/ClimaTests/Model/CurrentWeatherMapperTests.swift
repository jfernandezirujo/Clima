//
//  CurrentWeatherMapperTests.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class CurrentWeatherMapperTests: XCTestCase {
  
  private func makeTestDTO() -> Clima.CurrentWeatherDetailDTO {
    return Clima.CurrentWeatherDetailDTO(
      coord: Clima.CoordDTO(lon: -60.65, lat: -32.95),
      weather: [
        Clima.WeatherInfoDTO(id: 800, main: "Clear", description: "clear sky")
      ],
      main: Clima.MainDTO(temp: 25.0, humidity: 60),
      visibility: 10000,
      dt: 1699003200,
      sys: Clima.SysDTO(sunrise: 1699003200, sunset: 1699046400),
      name: "Rosario",
      timezone: -10800
    )
  }
  
  func testCurrentWeatherMapping() {
    // Given
    let dto: Clima.CurrentWeatherDetailDTO = makeTestDTO()
    let cityName: String = "Rosario"
    
    // When
    let sut: CityWeather = CurrentWeatherMapper.map(
      from: dto,
      cityName: cityName
    )
    
    // Then
    XCTAssertEqual(sut.location, cityName)
    XCTAssertEqual(sut.lat, dto.coord.lat)
    XCTAssertEqual(sut.lon, dto.coord.lon)
    XCTAssertEqual(sut.temperature, "25.0º")
    XCTAssertEqual(sut.main, "Clear")
    XCTAssertEqual(sut.description, "clear sky")
    XCTAssertEqual(sut.humidity, "60")
    XCTAssertEqual(sut.visibility, 10)
  }
  
  func testIconMappingDayTime() {
    // Given
    let dto: Clima.CurrentWeatherDetailDTO  = makeTestDTO()
    let cityName: String = "Rosario"
    
    // When
    let sut: CityWeather = CurrentWeatherMapper.map(
      from: dto,
      cityName: cityName
    )
    
    // Then
    XCTAssertEqual(sut.icon, "sun.max.fill")
  }
  
}
