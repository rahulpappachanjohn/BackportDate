// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

extension Date {
    func backportFormatted() -> String {
        let formatter = DateFormatter()
        let locale = Locale.current
        
        let dateTemplate = "dMy"
        let timeTemplate = "jm"
        
        let dateFormat = DateFormatter.dateFormat(fromTemplate: dateTemplate, options: 0, locale: locale)!
        let timeFormat = DateFormatter.dateFormat(fromTemplate: timeTemplate, options: 0, locale: locale)!
        
        formatter.locale = locale
        formatter.dateFormat = "\(dateFormat), \(timeFormat)"
        return formatter.string(from: self)
    }
    
}
