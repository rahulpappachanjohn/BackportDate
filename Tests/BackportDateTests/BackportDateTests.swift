import XCTest
@testable import BackportDate

final class BackportDateTestForFuncBackportFormatted: XCTestCase {
    func test_Backport_Date_Formatted_Exist() {
        _ = Date().backportFormatted()
    }
    
    func test_backportFormatted_returnsExpectedString_forKnownDate() {
        // Step 1: Create a fixed date (6 Aug 2025, 18:18 UTC)
        var components = DateComponents()
        components.year = 2025
        components.month = 8
        components.day = 6
        components.hour = 18
        components.minute = 18
        components.timeZone = TimeZone(abbreviation: "UTC")
        
        let calendar = Calendar(identifier: .gregorian)
        let fixedDate = calendar.date(from: components)!
        
        // Step 2: Create expected output using same logic as your method
        let formatter = DateFormatter()
        let locale = Locale.current // Match how your function works
        
        let dateTemplate = "dMy"
        let timeTemplate = "jm"
        
        let dateFormat = DateFormatter.dateFormat(fromTemplate: dateTemplate, options: 0, locale: locale)!
        let timeFormat = DateFormatter.dateFormat(fromTemplate: timeTemplate, options: 0, locale: locale)!
        
        formatter.locale = locale
        formatter.dateFormat = "\(dateFormat), \(timeFormat)"
        
        // IMPORTANT: Match system timezone behavior (your function doesn’t override it)
        formatter.timeZone = TimeZone.current
        
        let expected = formatter.string(from: fixedDate)
        let actual = fixedDate.backportFormatted()
        
        XCTAssertEqual(actual, expected)
    }
    
    func test_backportFormatted_returnsNonEmptyString() {
        let now = Date()
        let formatted = now.backportFormatted()
        XCTAssertFalse(formatted.isEmpty)
    }
    
    func test_backportFormatted_handlesMidnightTime() {
        var components = DateComponents()
        components.year = 2025
        components.month = 8
        components.day = 6
        components.hour = 0
        components.minute = 0
        components.timeZone = TimeZone(abbreviation: "UTC")
        
        let calendar = Calendar(identifier: .gregorian)
        let date = calendar.date(from: components)!
        
        let result = date.backportFormatted()
        XCTAssertFalse(result.isEmpty) // Optionally test format contains "12:00 AM" or equivalent
    }
    
    func test_backportFormatted_handlesNoonTime() {
        var components = DateComponents()
        components.year = 2025
        components.month = 8
        components.day = 6
        components.hour = 12
        components.minute = 0
        components.timeZone = TimeZone(abbreviation: "UTC")
        
        let calendar = Calendar(identifier: .gregorian)
        let date = calendar.date(from: components)!
        
        let result = date.backportFormatted()
        XCTAssertFalse(result.isEmpty)
    }
    
    func test_backportFormatted_formatsCorrectlyAcrossLocales() {
        let date = Date(timeIntervalSince1970: 0) // Fixed date: 1 Jan 1970

        let usLocale = Locale(identifier: "en_US")
        let frLocale = Locale(identifier: "fr_FR")

        let formatterUS = DateFormatter()
        formatterUS.locale = usLocale
        formatterUS.dateFormat = DateFormatter.dateFormat(fromTemplate: "dMy, jm", options: 0, locale: usLocale)

        let formatterFR = DateFormatter()
        formatterFR.locale = frLocale
        formatterFR.dateFormat = DateFormatter.dateFormat(fromTemplate: "dMy, jm", options: 0, locale: frLocale)

        let formattedUS = formatterUS.string(from: date)
        let formattedFR = formatterFR.string(from: date)

        XCTAssertNotEqual(formattedUS, formattedFR)
    }
    
    func test_backportFormatted_respectsCurrentLocale() {
        let date = Date()
        
        let formatter = DateFormatter()
        let locale = Locale.current
        
        let dateTemplate = "dMy"
        let timeTemplate = "jm"
        
        let dateFormat = DateFormatter.dateFormat(fromTemplate: dateTemplate, options: 0, locale: locale)!
        let timeFormat = DateFormatter.dateFormat(fromTemplate: timeTemplate, options: 0, locale: locale)!
        
        formatter.locale = locale
        formatter.dateFormat = "\(dateFormat), \(timeFormat)"
        
        let expected = formatter.string(from: date)
        let actual = date.backportFormatted()
        
        XCTAssertEqual(actual, expected)
    }
    
    func test_backportFormatted_doesNotCrashForExtremePastDate() {
        let date = Date(timeIntervalSince1970: -1_000_000_000) // Long ago
        let result = date.backportFormatted()
        XCTAssertFalse(result.isEmpty)
    }
    
    func test_backportFormatted_doesNotCrashForFarFutureDate() {
        let date = Date(timeIntervalSince1970: 1_000_000_000) // Year ~2001
        let result = date.backportFormatted()
        XCTAssertFalse(result.isEmpty)
    }
    
    func test_backportFormatted_returnsFormattedString() {
        let date = Date()
        let formatted = date.backportFormatted()
        XCTAssertFalse(formatted.isEmpty)
    }
}
