//
//  ViewConstants.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import Foundation

enum ViewConstants {
  static let title: String = "Clima"
  static let currentLocationFontSize: CGFloat = 35
  static let temperatureFontSize: CGFloat = 85
  static let descriptionFontSize: CGFloat = 30
  static let numberOfCities: Int = 5
  static let cellIdentifier: String = "CityWeatherCell"
  static let cardViewCornerRadius: CGFloat = 16
  static let cornerRadius12: CGFloat = 12
  static let borderWidth: CGFloat =  1.5
  static let detailViewController: String = "DetailViewController"
  static let detailViewControllerStoryboard: String = "DetailViewControllerStoryboard"
  static let homeViewController: String = "HomeViewController"
  static let homeViewControllerStoryboard: String = "HomeViewControllerStoryboard"
  static let cellHeight: CGFloat = 60
  static let colorAlpha: CGFloat = 0.3
  static let topAnchorConstraint: CGFloat = -12
  static let bottomAnchorConstraint: CGFloat = 12
  static let leadingAnchorConstraint: CGFloat = -16
  static let trailingAnchorConstraint: CGFloat = 16
  static let searchControllerPlaceholder: String = "Buscar ciudad"
  static let typingCount: Int = 2
  static let okButton: String = "OK"
  static let errorTitle: String = "Error"
  static let deniedAlertTitle: String = "Ubicación denegada"
  static let deniedAlertMessage: String = "Necesitamos tu ubicación para mostrar el clima. ¿Quieres intentar nuevamente?"
  static let cancelButton: String = "Cancelar"
  static let openSettingButton: String = "Abrir configuración"
  static let addCityButtonTitle: String = "+"
  static let numberOfSections: Int = 1
  static let sunriseLebel: String = "Sunrise: %@"
  static let sunsetLabel: String = "Sunset: %@"
  static let sunriseImageView: String = "sunrise.fill"
  static let sunsetImageView: String = "sunset.fill"
  static let humidityLabel: String = "Humidity:"
  static let visibilityLabel: String = "Visibility:"
  static let cityFontSize: CGFloat = 20
  static let latitudinalMeters: Double = 5000
  static let longitudinalMeters: Double = 5000
  static let defaulIcon: String = "sun.max.fill"
  static let visibilityKm: String = "%@ km"
  static let id: String = "weatherAnnotation"
  static let mapAnnotationSize: CGFloat = 28
  static let forecastCellIdentifier: String = "ForecastCell"
  static let collectionSpacing: CGFloat = 8
  static let collectionWidth: CGFloat = 100
  static let collectionHeight: CGFloat = 120
  static let forecastDateFormat: String = "E"
  static let numberOfDays: Int = 5
  static let celsiusSymbol: String = "%@º"
  static let receivedDateFormat: String = "yyyy-MM-dd"
  static let controllerDateFormat: String = "EEE"
  static let collectionCellborderWidth: CGFloat =  1.0

}
