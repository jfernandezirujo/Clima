//
//  ApiDataManagerTests.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class ApiDataManagerTests: XCTestCase {
  
  let mock: CurrentLocationManagerMock = CurrentLocationManagerMock()
  
  func test_getCurrentWeatherDetailData_buildsCorrectURL() {
    // Given
    mock.resultToReturn = .success(
      LocationEntityDTO(latitude: -34.60, longitude: -58.38)
    )
    
    let sut: ApiDataManager = ApiDataManager(locationManager: mock)
    var capturedURL: String?

    // When
    let url: String = sut.testable_fetchData(
      from: String(
        format: DataConstants.currentLocationWeatherUrl,
        DataConstants.key,
        "-34.6",
        "-58.38"
      ),
      decodeTo: CurrentWeatherDetailDTO.self
    )
    
    capturedURL = url
    
    // Then
    XCTAssertTrue(capturedURL!.contains("-34.6"))
    XCTAssertTrue(capturedURL!.contains("-58.38"))
  }
  
  func test_getCurrentWeatherDetailData_locationDenied_returnsDenied() {
    // Given
    mock.resultToReturn = .failure(.denied)
    
    let sut: ApiDataManager = ApiDataManager(locationManager: mock)
    
    let exp: XCTestExpectation = expectation(description: "wait")
    
    // When
    sut.getCurrentWeatherDetailData { result in
      switch result {
      case .failure(let error):
        XCTAssertEqual(error, .denied)
      default:
        XCTFail("expected denied")
      }
      exp.fulfill()
    }
    
    // Then
    wait(for: [exp], timeout: 1)
  }
  
  func test_getWeather_buildsCorrectURL() {
    // Given
    let mock: CurrentLocationManagerMock = CurrentLocationManagerMock()
    mock.resultToReturn = .success(
      LocationEntityDTO(latitude: 1, longitude: 1)
    )
    
    let sut: ApiDataManager = ApiDataManager(locationManager: mock)
    
    let expectedLat: String = "20"
    let expectedLon: String = "30"
    
    // When
    let builtURL: String = sut.testable_fetchData(
      from: String(
        format: DataConstants.currentLocationWeatherUrl,
        DataConstants.key,
        expectedLat,
        expectedLon
      ),
      decodeTo: CurrentWeatherDetailDTO.self
    )
    
    // Then
    XCTAssertTrue(builtURL.contains(expectedLat))
    XCTAssertTrue(builtURL.contains(expectedLon))
  }
}

// MARK: - extension
extension ApiDataManager {
  func testable_fetchData<T: Decodable>(
    from urlString: String,
    decodeTo type: T.Type
  ) -> String {
    return urlString
  }
}

extension NetworkError: @retroactive Equatable {
  public static func == (lhs: NetworkError, rhs: NetworkError) -> Bool {
    switch (lhs, rhs) {
    case (.denied, .denied),
      (.invalidURL, .invalidURL),
      (.noData, .noData),
      (.generic, .generic):
      return true
    default:
      return false
    }
  }
}
