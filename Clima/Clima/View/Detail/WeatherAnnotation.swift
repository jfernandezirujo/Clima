//
//  WeatherAnnotation.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import MapKit

class WeatherAnnotation: NSObject, MKAnnotation {
  
  let coordinate: CLLocationCoordinate2D
  let iconName: String
  
  init(
    coordinate: CLLocationCoordinate2D,
    iconName: String
  ) {
    self.coordinate = coordinate
    self.iconName = iconName
  }
}
