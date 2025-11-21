//
//  CurrentLocationManagerMock.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

@testable import Clima

final class CurrentLocationManagerMock: CurrentLocationManagerProtocol {
  
  var resultToReturn: Result<LocationEntityDTO, LocationError>!
  
  func getCurrentLocation(completion: @escaping (Result<LocationEntityDTO, LocationError>) -> Void) {
    completion(resultToReturn)
  }
}
