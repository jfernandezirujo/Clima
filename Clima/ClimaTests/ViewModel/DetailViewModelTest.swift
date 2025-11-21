//
//  DetailViewModelTest.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class DetailViewModelTests: XCTestCase {
  
  func test_loadForecast_success() {
    // Given
    let weather: CityWeather = CityWeather(
      lat: 10,
      lon: 20,
      location: "Buenos Aires",
      temperature: "20",
      icon: "sun.max",
      sunrise: "07:00",
      sunset: "18:00",
      main: "Clear",
      description: "Sunny",
      humidity: "40",
      visibility: 10000
    )
    
    let mock: ApiDataManagerMock = ApiDataManagerMock()
    let futureDt: Double = Date().timeIntervalSince1970 + 86400
    
    let forecast: ForecastDTO = Clima.ForecastDTO(
      list: [
        Clima.ForecastEntryDTO(
          dt: futureDt,
          dt_txt: "2024-10-10 12:00:00",
          main: Clima.ForecastMainDTO(tempMin: 25, tempMax: 25),
          weather: [ForecastWeatherDTO(id: 200)]
          
        )
      ]
    )
    
    mock.result = .success(forecast)
    
    let sut: DetailViewModel = DetailViewModel(weather: weather, weatherService: mock)
    let expectation: XCTestExpectation = XCTestExpectation(description: "Forecast loaded")
    
    // When
    sut.loadForecast {
      expectation.fulfill()
    }
    
    wait(for: [expectation], timeout: 1)
    
    // Then
    XCTAssertEqual(sut.forecast.count, 1)
    XCTAssertEqual(sut.forecast.first?.minTemp, 25)
    XCTAssertEqual(sut.forecast.first?.maxTemp, 25)
  }
  
  func test_loadForecast_failure() {
    // Given
    let weather: CityWeather = CityWeather(
      lat: 10,
      lon: 20,
      location: "Buenos Aires",
      temperature: "20",
      icon: "sun.max",
      sunrise: "07:00",
      sunset: "18:00",
      main: "Clear",
      description: "Sunny",
      humidity: "40",
      visibility: 10000
    )
    
    let mock: ApiDataManagerMock = ApiDataManagerMock()
    mock.result = .failure(.generic)
    
    let sut: DetailViewModel = DetailViewModel(weather: weather, weatherService: mock)
    
    let expectation: XCTestExpectation = XCTestExpectation(description: "Forecast failed")
    
    // When
    sut.loadForecast {
      expectation.fulfill()
    }
    
    wait(for: [expectation], timeout: 1)
    
    // Then
    XCTAssertEqual(sut.forecast.count, 0)
  }
}
