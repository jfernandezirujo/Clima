//
//  CityStorageManagerMock.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

@testable import Clima

final class CityStorageManagerMock: CityStorageManagerProtocol {

  var savedCities: [CityWeather] = []
  var loadCalled = false
  var saveCalled = false
  
  func save(cities: [CityWeather]) {
    savedCities = cities
    saveCalled = true
  }
  
  func load() -> [CityWeather] {
    loadCalled = true
    return savedCities
  }
}
