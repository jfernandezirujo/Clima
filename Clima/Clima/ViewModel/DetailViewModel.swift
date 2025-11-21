//
//  DetailViewModel.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 19/11/2025.
//

class DetailViewModel: DetailViewModelProtocol {
  
  // MARK: - Properties
  var weather: CityWeather
  private let weatherService: ApiDataManagerProtocol?
  private(set) var forecast: [Forecast] = []
  
  // MARK: - init
  init(
    weather: CityWeather,
    weatherService: ApiDataManagerProtocol?
  ) {
    self.weather = weather
    self.weatherService = weatherService
  }
  
  // MARK: - Methods
  func loadForecast(completion: @escaping () -> Void) {
    guard let service: ApiDataManagerProtocol = weatherService else { return }
    
    service.getFiveDaysForecastData(
      lat: weather.lat,
      lon: weather.lon
    ) { [weak self] result in
      switch result {
      case .success(let dto):
        self?.forecast = ForecastHelper().fiveDayForecast(from: dto.list)
        completion()
      case .failure:
        self?.forecast = []
        completion()
      }
    }
  }
}

// MARK: - protocol
protocol DetailViewModelProtocol {
  var weather: CityWeather { get set }
  var forecast: [Forecast] { get }
  func loadForecast(completion: @escaping () -> Void)
}
