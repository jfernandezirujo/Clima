//
//  CityWeatherCell.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import UIKit

final class CityWeatherCell: UITableViewCell {
  @IBOutlet weak var cityLabel: UILabel!
  @IBOutlet weak var tempLabel: UILabel!
  @IBOutlet weak var iconImageView: UIImageView!
  var onTap: (() -> Void)?
}
