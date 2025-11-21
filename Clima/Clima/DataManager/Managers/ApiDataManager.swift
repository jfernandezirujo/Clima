//
//  ApiDataManager.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import Foundation

struct ApiDataManager: ApiDataManagerProtocol {
  
  // MARK: - Properties
  private var locationManager: CurrentLocationManagerProtocol
  private let apiKey: String = DataConstants.key
  
  // MARK: - init
  init(locationManager: CurrentLocationManagerProtocol) {
    self.locationManager = locationManager
  }
  
  // MARK: - Private methods
  private func fetchData<T: Decodable>(
    from urlString: String,
    decodeTo type: T.Type,
    completion: @escaping (Result<T, NetworkError>) -> Void
  ) {
    guard let url: URL = URL(string: urlString) else {
      completion(.failure(.invalidURL))
      return
    }
    URLSession.shared.dataTask(with: url) { data, response, error in
      if let error: Error = error {
        DispatchQueue.main.async {
          completion(.failure(.networkError(error)))
        }
        return
      }
      guard let data: Data = data else {
        DispatchQueue.main.async {
          completion(.failure(.noData))
        }
        return
      }
      do {
        let decodedObject: T = try JSONDecoder().decode(T.self, from: data)
        DispatchQueue.main.async {
          completion(.success(decodedObject))
        }
      } catch {
        DispatchQueue.main.async {
          completion(.failure(.decodingError(error)))
        }
      }
    }
    .resume()
  }
  
  // MARK: - Methods
  func getWeather(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void
  ) {
    let urlString: String = String(
      format: DataConstants.currentLocationWeatherUrl,
      apiKey,
      "\(lat)",
      "\(lon)"
    )
    fetchData(
      from: urlString,
      decodeTo: CurrentWeatherDetailDTO.self,
      completion: completion
    )
  }
  
  func getCurrentWeatherDetailData(completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void) {
    locationManager.getCurrentLocation { result in
      switch result {
      case .success(let location):
        let urlString: String = String(
          format: DataConstants.currentLocationWeatherUrl,
          self.apiKey,
          "\(location.latitude)",
          "\(location.longitude)"
        )
        
        self.fetchData(
          from: urlString,
          decodeTo: CurrentWeatherDetailDTO.self,
          completion: completion
        )
        
      case .failure:
        completion(.failure(NetworkError.denied))
      }
    }
  }
  
  func getFiveDaysForecastData(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<ForecastDTO, NetworkError>) -> Void
  ) {
    
    let urlString: String = String(
      format: DataConstants.forecastUrl,
      apiKey,
      "\(lat)",
      "\(lon)"
    )
    
    fetchData(
      from: urlString,
      decodeTo: ForecastDTO.self,
      completion: completion
    )
  }
  
  func searchCities(
    query: String,
    completion: @escaping (Result<[CityResult], NetworkError>) -> Void
  ) {
    guard let encodedQuery: String = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
      completion(.failure(.invalidURL))
      return
    }
    
    let urlString: String = String(
      format: DataConstants.citiesUUrl,
      encodedQuery,
      DataConstants.citiesLimit,
      apiKey
    )
    
    fetchData(
      from: urlString,
      decodeTo: [CityResult].self
    ) { (result: Result<[CityResult], NetworkError>) in
      switch result {
      case .success(let city):
        completion(.success(city))
      case .failure:
        completion(.failure(.generic))
      }
    }
  }
}

// MARK: - protocol
protocol ApiDataManagerProtocol {
  func searchCities(
    query: String,
    completion: @escaping (Result<[CityResult], NetworkError>) -> Void
  )
  func getWeather(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void
  )
  func getCurrentWeatherDetailData(completion: @escaping (Result<CurrentWeatherDetailDTO, NetworkError>) -> Void)
  func getFiveDaysForecastData(
    lat: Double,
    lon: Double,
    completion: @escaping (Result<ForecastDTO, NetworkError>) -> Void
  )
}

// MARK: - Errors
enum NetworkError: Error {
  case networkError(Error)
  case generic
  case noData
  case invalidURL
  case decodingError(Error)
  case denied
}

