//
//  ApiDataManagerMock.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class ApiDataManagerMock: ApiDataManagerProtocol {
  
  var result: Result<Clima.ForecastDTO, Clima.NetworkError>?
  var lastSearchQuery: String?
  var resultCurrentWeather: Result<CurrentWeatherDetailDTO, NetworkError>?
  var resultSearch: Result<[CityResult], NetworkError>?
  var resultGetWeather: Result<CurrentWeatherDetailDTO, NetworkError>?
  
  func getCurrentWeatherDetailData(completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void) {
    completion(resultCurrentWeather ?? .failure(.generic))
  }
  
  func searchCities(query: String, completion: @escaping (Result<[CityResult], NetworkError>) -> Void) {
    lastSearchQuery = query
    completion(resultSearch ?? .failure(.generic))
  }
  
  func getWeather(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void
  ) {
    completion(resultGetWeather ?? .failure(.generic))
  }
  
  func getFiveDaysForecastData(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<Clima.ForecastDTO, Clima.NetworkError>) -> Void
  ) {
    if let result: Result<Clima.ForecastDTO, Clima.NetworkError> = result {
      completion(result)
      return
    }
    
    completion(.failure(.generic))
  }
  
}
