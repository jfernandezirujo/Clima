//
//  ForecastCell.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import UIKit

class ForecastCell: UICollectionViewCell {
  
  // MARK: - Properties
  @IBOutlet weak var dayLabel: UILabel!
  @IBOutlet weak var iconImageView: UIImageView!
  @IBOutlet weak var minLabel: UILabel!
  @IBOutlet weak var maxLabel: UILabel!
  
  override func awakeFromNib() {
    super.awakeFromNib()
    contentView.layer.cornerRadius = ViewConstants.cornerRadius12
    contentView.layer.borderWidth = ViewConstants.collectionCellborderWidth
    contentView.layer.borderColor = UIColor.darkBlue.cgColor
    contentView.clipsToBounds = true
  }

  // MARK: - Methods
  func configure(with forecast: Forecast) {
    dayLabel.text = formatDay(forecast.date)
    minLabel.text = String(format: ViewConstants.celsiusSymbol, "\(Int(forecast.minTemp))")
    maxLabel.text = String(format: ViewConstants.celsiusSymbol, "\(Int(forecast.maxTemp))")
    iconImageView.image = UIImage(systemName: forecast.icon)
    
  }

  private func formatDay(_ date: String) -> String {
    let formatter: DateFormatter = DateFormatter()
    formatter.dateFormat = ViewConstants.receivedDateFormat
    if let dateFormatted: Date = formatter.date(from: date) {
      formatter.dateFormat = ViewConstants.controllerDateFormat
      return formatter.string(from: dateFormatted)
    }
    return date
  }
}
