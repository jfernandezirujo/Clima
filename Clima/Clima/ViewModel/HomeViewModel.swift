//
//  HomeViewModel.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import Foundation

final class HomeViewModel: HomeViewModelProtocol {
  
  // MARK: - Properties
  var weatherService: ApiDataManagerProtocol
  var storeManager: CityStorageManagerProtocol
  var onWeatherLoaded: ((CityWeather) -> Void)?
  var onError: ((String) -> Void)?
  var onCitiesUpdated: (() -> Void)?
  var onSearchResults: (([CityResult]) -> Void)?
  var onLocationDenied: (() -> Void)?
  var currentWeather: CityWeather?
  var items: [CityWeather] = [] {
    didSet {
      DispatchQueue.global(qos: .background).async { [items] in
        self.storeManager.save(cities: items)
      }
      DispatchQueue.main.async { [onCitiesUpdated] in
        onCitiesUpdated?()
      }
    }
  }
  
  // MARK: - init
  init(
    weatherService: ApiDataManagerProtocol,
    storeManager: CityStorageManagerProtocol
  ) {
    self.weatherService = weatherService
    self.storeManager = storeManager
    self.items = storeManager.load()
  }
  
  // MARK: - Methods
  func loadCurrentLocationWeather() {
    weatherService.getCurrentWeatherDetailData { [weak self] response in
      switch response {
      case .success(let dto):
        let data: CityWeather = CurrentWeatherMapper.map(from: dto, cityName: dto.name ?? "")
        self?.currentWeather = data
        self?.onWeatherLoaded?(data)
      case .failure:
        self?.onLocationDenied?()
      }
    }
  }
  
  func search(city: String) {
    weatherService.searchCities(query: city) { [weak self] response in
      switch response {
      case .success(let response):
        self?.onSearchResults?(response)
      case .failure:
        self?.onError?(ViewModelConstants.genericAlertTitle)
      }
    }
  }
  
  func addCity(from result: CityResult) {
    if items.count >= ViewConstants.numberOfCities {
      onError?(ViewModelConstants.maxCitiesAlertTitle)
      return
    }
    
    if items.contains(where: {
      $0.location.lowercased() == result.name.lowercased() &&
      $0.lat == result.lat &&
      $0.lon == result.lon
    }) {
      onError?(ViewModelConstants.alreadyInListAlertTitle)
      return
    }
    
    weatherService.getWeather(lat: result.lat, lon: result.lon) { [weak self] (response: Result<CurrentWeatherDetailDTO, NetworkError>) in
      
      guard let self: HomeViewModel = self else { return }
      
      switch response {
      case .success(let dto):
        let mapped: CityWeather = CurrentWeatherMapper.map(from: dto, cityName: result.name)
        self.items.append(mapped)
        
      case .failure:
        self.onError?(ViewModelConstants.cantFetchWeatherAlertTitle)
      }
    }
  }
  
  func removeCity(at index: Int) {
    guard index < items.count else { return }
    items.remove(at: index)
  }
  
  func loadWeatherForDefaultLocation() {
    weatherService.getWeather(
      lat: ViewModelConstants.defaultCityCoord.lat,
      lon: ViewModelConstants.defaultCityCoord.lon
    ) { [weak self] response in
      switch response {
      case .success(let dto):
        let data: CityWeather = CurrentWeatherMapper.map(from: dto, cityName: dto.name ?? "")
        self?.onWeatherLoaded?(data)
      case .failure:
        self?.onError?(ViewModelConstants.genericAlertTitle)
      }
    }
  }
}

// MARK: - protocol
protocol HomeViewModelProtocol {
  var weatherService: ApiDataManagerProtocol { get set }
  var onLocationDenied: (() -> Void)?  { get set }
  var onWeatherLoaded: ((CityWeather) -> Void)? { get set }
  var onError: ((String) -> Void)? { get set }
  var onCitiesUpdated: (() -> Void)? { get set }
  var onSearchResults: (([CityResult]) -> Void)? { get set }
  var items: [CityWeather] { get set }
  var currentWeather: CityWeather? { get set }
  
  func loadCurrentLocationWeather()
  func search(city: String)
  func addCity(from result: CityResult)
  func removeCity(at index: Int)
  func loadWeatherForDefaultLocation()
}
