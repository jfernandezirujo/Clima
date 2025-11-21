//
//  HomeViewModelTests.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class HomeViewModelTests: XCTestCase {
  
  func test_loadCurrentLocationWeather_success_callsOnWeatherLoaded() {
    let api: ApiDataManagerMock = ApiDataManagerMock()
    let store: CityStorageManagerMock = CityStorageManagerMock()
    
    let currentWeather: CurrentWeatherDetailDTO = CurrentWeatherDetailDTO(
      coord: CoordDTO(lon: 0, lat: 0),
      weather: [WeatherInfoDTO(id: 800, main: "Clear", description: "Sky")],
      main: MainDTO(temp: 20, humidity: 50),
      visibility: 1000,
      dt: 0,
      sys: SysDTO(sunrise: 0, sunset: 0),
      name: "Buenos Aires",
      timezone: 0
    )
    
    api.resultCurrentWeather = .success(currentWeather)
    
    let vm = HomeViewModel(weatherService: api, storeManager: store)
    
    let exp = expectation(description: "weather loaded")
    
    vm.onWeatherLoaded = { weather in
      XCTAssertEqual(weather.location, "Buenos Aires")
      exp.fulfill()
    }
    
    vm.loadCurrentLocationWeather()
    
    wait(for: [exp], timeout: 1)
  }
  
  func test_loadCurrentLocationWeather_failure_callsOnLocationDenied() {
    let api: ApiDataManagerMock = ApiDataManagerMock()
    let store: CityStorageManagerMock = CityStorageManagerMock()
    
    api.resultCurrentWeather = .failure(.generic)
    
    let viewModel: HomeViewModel = HomeViewModel(weatherService: api, storeManager: store)
    
    let exp = expectation(description: "denied")
    
    viewModel.onLocationDenied = {
      exp.fulfill()
    }
    
    viewModel.loadCurrentLocationWeather()
    
    wait(for: [exp], timeout: 1)
  }
}
