//
//  ViewModelConstants.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 20/11/2025.
//

enum ViewModelConstants {
  static let defaultCityCoord: (lat: Double, lon: Double) = (lat: -34.6037, lon: -58.3816)
  // alerts
  static let genericAlertTitle: String = "Tuvimos un problema"
  static let maxCitiesAlertTitle: String = "Solo podés agregar hasta 5 ciudades."
  static let alreadyInListAlertTitle: String = "La ciudad ya está en la lista."
  static let cantFetchWeatherAlertTitle: String = "No se pudo obtener clima"
}
