//
//  ForecastHelper.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import Foundation

final class ForecastHelper {
  
  private let calendar: Calendar = Calendar.current
  
  func fiveDayForecast(from entries: [ForecastEntryDTO]) -> [Forecast] {
    let today: Date = calendar.startOfDay(for: Date())
    
    let futureEntries: [(ForecastEntryDTO, Date)] = entries.compactMap { entry -> (ForecastEntryDTO, Date)? in
      let date: Date = Date(timeIntervalSince1970: entry.dt)
      return calendar.startOfDay(for: date) > today ? (entry, date) : nil
    }
    
    let grouped: [Date: [(ForecastEntryDTO, Date)]] = Dictionary(grouping: futureEntries) { item in
      calendar.startOfDay(for: item.1)
    }
    
    let sortedDates: [Dictionary<Date, [(ForecastEntryDTO, Date)]>.Keys.Element] = grouped.keys.sorted()
    
    let daily: [Forecast] = sortedDates.compactMap { dayDate in
      guard let items: [(ForecastEntryDTO, Date)] = grouped[dayDate],
            let firstEntry: ForecastEntryDTO = items.first?.0,
            let firstWeather: ForecastWeatherDTO = firstEntry.weather.first else { return nil }
      
      let minTemp: Double = items.map { $0.0.main.tempMin }.min() ?? .zero
      let maxTemp: Double = items.map { $0.0.main.tempMax }.max() ?? .zero
      let iconId: Int = firstWeather.id
      
      let dateString: String = formatDayString(from: dayDate)
      
      return Forecast(
        date: dateString,
        minTemp: minTemp,
        maxTemp: maxTemp,
        icon: WeatherIconMapper.mapCode(id: iconId)
      )
    }
    
    return Array(daily.prefix(ViewConstants.numberOfDays))
  }
  
  private func formatDayString(from date: Date) -> String {
    let formatter: DateFormatter = DateFormatter()
    formatter.locale = Locale.current
    formatter.dateFormat = ViewConstants.forecastDateFormat
    return formatter.string(from: date)
  }
}

