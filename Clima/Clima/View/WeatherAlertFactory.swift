//
//  WeatherAlertFactory.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 20/11/2025.
//

import UIKit

struct AlertFactory {
  
  static func makeAlert(
    title: String = ViewConstants.errorTitle,
    message: String,
    actions: [UIAlertAction] = [UIAlertAction(title: ViewConstants.okButton, style: .default)]
  ) -> UIAlertController {
    
    let alert: UIAlertController = UIAlertController(
      title: title,
      message: message,
      preferredStyle: .alert
    )
    
    actions.forEach { alert.addAction($0) }
    return alert
  }
}
