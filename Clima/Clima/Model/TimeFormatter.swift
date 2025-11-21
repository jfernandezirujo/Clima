//
//  TimeFormatter.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 20/11/2025.
//

import Foundation

struct TimeFormatter {

  static func formatTime(
    timeInterval: TimeInterval,
    timezone: Int
  ) -> String {
    let date: Date = Date(timeIntervalSince1970: timeInterval)

    let formatter: DateFormatter = DateFormatter()
    formatter.dateStyle = .none
    formatter.timeStyle = .short
    formatter.dateFormat = ModelConstants.timeFromat
    formatter.timeZone = TimeZone(secondsFromGMT: timezone)

    return formatter.string(from: date)
  }
}
