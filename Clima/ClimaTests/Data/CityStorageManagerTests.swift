//
//  CityStorageManagerTests.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class CityStorageManagerTests: XCTestCase {
  
  var sut: CityStorageManager!
  
  override func setUp() {
    super.setUp()
    sut = CityStorageManager()
    UserDefaults.standard.removeObject(forKey: DataConstants.savedCitiesyKey)
  }
  
  override func tearDown() {
    UserDefaults.standard.removeObject(forKey: DataConstants.savedCitiesyKey)
    sut = nil
    super.tearDown()
  }
  
  func test_saveAndLoadCities_returnsSameCities() {

    // Given
    let cities: [CityWeather] = [
      CityWeather(
        lat: 10,
        lon: 20,
        location: "Buenos Aires",
        temperature: "22°",
        icon: "sun.max",
        sunrise: "06:00",
        sunset: "19:00",
        main: "Clear",
        description: "Sunny",
        humidity: "40",
        visibility: 10
      )
    ]
    
    // When
    sut.save(cities: cities)
    let loadedCities: [CityWeather] = sut.load()
    
    // Then
    XCTAssertEqual(loadedCities.count, 1)
    XCTAssertEqual(loadedCities.first?.location, "Buenos Aires")
    XCTAssertEqual(loadedCities.first?.temperature, "22°")
    XCTAssertEqual(loadedCities.first?.icon, "sun.max")
    XCTAssertEqual(loadedCities.first?.humidity, "40")
    XCTAssertEqual(loadedCities.first?.visibility, 10)
  }
  
  func test_load_whenEmpty_returnsEmptyArray() {
    // Given
    UserDefaults.standard.removeObject(forKey: DataConstants.savedCitiesyKey)
    
    // When
    let result: [CityWeather] = sut.load()
    
    // Then
    XCTAssertTrue(result.isEmpty)
  }
}
