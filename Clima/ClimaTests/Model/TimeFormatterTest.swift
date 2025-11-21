//
//  TimeFormatterTest.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 21/11/2025.
//

import XCTest
@testable import Clima

final class TimeFormatterTests: XCTestCase {
  
  func testFormatTime() {
    // Given
    let timestamp: TimeInterval = 1700000000
    let timezone: Int = .zero
    
    // When
    let result: String = TimeFormatter.formatTime(timeInterval: timestamp, timezone: timezone)
    
    // Then
    XCTAssertFalse(result.isEmpty)
  }
  
  func testFormatTime_WithTimezoneIncorrect() {
    // Given
    let timestamp: TimeInterval = 1700000000
    let timezone: Int = 3 * 3600
    
    // When
    let result: String = TimeFormatter.formatTime(timeInterval: timestamp, timezone: .zero)
    let resultIncorrectTimezone: String = TimeFormatter.formatTime(timeInterval: timestamp, timezone: timezone)
    
    // Then
    XCTAssertNotEqual(result, resultIncorrectTimezone)
  }
}

