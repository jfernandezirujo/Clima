//
//  CurrentLocationManager.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import CoreLocation

final class CurrentLocationManager: NSObject, CLLocationManagerDelegate, CurrentLocationManagerProtocol {
  
  // MARK: - Properties
  private let locationManager: CLLocationManager = CLLocationManager()
  private var locationCallback: ((Result<LocationEntityDTO, LocationError>) -> Void)?
  
  // MARK: - init
  override init() {
    super.init()
    locationManager.delegate = self
    locationManager.desiredAccuracy = kCLLocationAccuracyBest
  }
  
  // MARK: - Methods
  func getCurrentLocation(completion: @escaping (Result<LocationEntityDTO, LocationError>) -> Void) {
    self.locationCallback = completion
    requestPermissions()
    let status: CLAuthorizationStatus = locationManager.authorizationStatus
    handleAuthorization(status)
  }
  
  func requestPermissions() {
    locationManager.requestWhenInUseAuthorization()
  }
  
  // MARK: - Private methods
  private func handleAuthorization(_ status: CLAuthorizationStatus) {
    switch status {
    case .authorizedWhenInUse, .authorizedAlways:
      locationManager.requestLocation()
    case .denied, .restricted:
      locationCallback?(.failure(.denied))
      locationCallback = nil
    case .notDetermined:
      break
    @unknown default:
      locationCallback?(.failure(.unknown))
      locationCallback = nil
    }
  }

  func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
    handleAuthorization(status)
  }
  
  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    guard let last: CLLocation = locations.last else {
      locationCallback?(.failure(.noData))
      locationCallback = nil
      return
    }
    
    let entity: LocationEntityDTO = LocationEntityDTO(
      latitude: last.coordinate.latitude,
      longitude: last.coordinate.longitude
    )
    locationCallback?(.success(entity))
    locationCallback = nil
  }
  
  func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
    locationCallback?(.failure(.locationError(error)))
    locationCallback = nil
  }
}

// MARK: - protocol
protocol CurrentLocationManagerProtocol {
  func getCurrentLocation(completion: @escaping (Result<LocationEntityDTO, LocationError>) -> Void)
}

// MARK: - Errors
enum LocationError: Error {
  case denied
  case locationError(Error)
  case noData
  case unknown
  
}
