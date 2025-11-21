//
//  WeatherIconMapperTests.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class WeatherIconMapperTests: XCTestCase {
  
  func isNightTimeMock(hour: Int) -> Bool {
    return hour < ModelConstants.endNightTime || hour >= ModelConstants.startNightTime
  }
  
  func testMapCode_returnsCorrectIcon_forThunderstorm() {
    let icon: String = WeatherIconMapper.mapCode(id: 201)
    XCTAssertEqual(icon, "cloud.bolt.fill")
  }
  
  func testMapCode_returnsCorrectIcon_forDrizzle() {
    let icon: String = WeatherIconMapper.mapCode(id: 310)
    XCTAssertEqual(icon, "cloud.drizzle.fill")
  }
  
  func testMapCode_returnsCorrectIcon_forRain() {
    let icon: String = WeatherIconMapper.mapCode(id: 500)
    XCTAssertEqual(icon, "cloud.rain.fill")
  }
  
  func testMapCode_returnsCorrectIcon_forSnow() {
    let icon: String = WeatherIconMapper.mapCode(id: 611)
    XCTAssertEqual(icon, "cloud.snow.fill")
  }
  
  func testMapCode_returnsCorrectIcon_forFog() {
    let icon: String = WeatherIconMapper.mapCode(id: 720)
    XCTAssertEqual(icon, "cloud.fog.fill")
  }
  
  func testMapCode_returnsSun_orMoon_forClear() {
    let dayIcon: String = WeatherIconMapper.mapCode(id: 800, isNightTime: false)
    XCTAssertEqual(dayIcon, "sun.max.fill")
    
    let nightIcon: String = WeatherIconMapper.mapCode(id: 800, isNightTime: true)
    XCTAssertEqual(nightIcon, "moon.fill")
  }
  
  func testMapCode_returnsCloudSun_orCloudMoon_forFewClouds() {
    let dayIcon: String = WeatherIconMapper.mapCode(id: 801, isNightTime: false)
    XCTAssertEqual(dayIcon, "cloud.sun.fill")
    
    let nightIcon: String = WeatherIconMapper.mapCode(id: 801, isNightTime: true)
    XCTAssertEqual(nightIcon, "cloud.moon.fill")
  }
  
  func testMapCode_returnsCloud_forScatteredClouds() {
    let icon: String = WeatherIconMapper.mapCode(id: 802)
    XCTAssertEqual(icon, "cloud")
  }
  
  func testMapCode_returnsCloudFill_forBrokenClouds() {
    let icon: String = WeatherIconMapper.mapCode(id: 803)
    XCTAssertEqual(icon, "cloud.fill")
  }
  
  func testMapCode_returnsEmptyString_forNil() {
    let icon: String = WeatherIconMapper.mapCode(id: nil)
    XCTAssertEqual(icon, "")
  }
  
  func testMapCode_returnsCloud_forUnknownCode() {
    let icon: String = WeatherIconMapper.mapCode(id: 999)
    XCTAssertEqual(icon, "cloud")
  }
  
  func testIsNightTime_returnsTrue_forNightHours() {
    let nightHours: [Int] = [23, 0, 1, 5]
    nightHours.forEach { hour in
      let isNight: Bool = isNightTimeMock(hour: hour)
      XCTAssertTrue(isNight, "Hour \(hour) should be night")
    }
  }
  
  func testIsNightTime_returnsFalse_forDayHours() {
    let dayHours: [Int] = [6, 7, 12, 18]
    dayHours.forEach { hour in
      let isNight: Bool = isNightTimeMock(hour: hour)
      XCTAssertFalse(isNight, "Hour \(hour) should be day")
    }
  }
}
