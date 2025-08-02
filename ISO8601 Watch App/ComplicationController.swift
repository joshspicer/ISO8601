//
//  ComplicationController.swift
//  ISO8601 Watch App
//
//  Created by Josh Spicer on 8/2/25.
//

import ClockKit
import SwiftUI

class ComplicationController: NSObject, CLKComplicationDataSource {
    
    // MARK: - Complication Configuration
    
    func getComplicationDescriptors(handler: @escaping ([CLKComplicationDescriptor]) -> Void) {
        let descriptors = [
            CLKComplicationDescriptor(
                identifier: "ISO8601UTC",
                displayName: "ISO8601 UTC",
                supportedFamilies: [
                    .modularSmall,
                    .modularLarge,
                    .utilitarianSmall,
                    .utilitarianLarge,
                    .circularSmall,
                    .extraLarge,
                    .graphicCorner,
                    .graphicBezel,
                    .graphicCircular,
                    .graphicRectangular
                ]
            )
        ]
        handler(descriptors)
    }
    
    // MARK: - Timeline Configuration
    
    func getTimelineStartDate(for complication: CLKComplication, withHandler handler: @escaping (Date?) -> Void) {
        handler(Date())
    }
    
    func getTimelineEndDate(for complication: CLKComplication, withHandler handler: @escaping (Date?) -> Void) {
        handler(Date().addingTimeInterval(24 * 60 * 60))
    }
    
    func getPrivacyBehavior(for complication: CLKComplication, withHandler handler: @escaping (CLKComplicationPrivacyBehavior) -> Void) {
        handler(.showOnLockScreen)
    }
    
    // MARK: - Timeline Population
    
    func getCurrentTimelineEntry(for complication: CLKComplication, withHandler handler: @escaping (CLKComplicationTimelineEntry?) -> Void) {
        let entry = createTimelineEntry(for: Date(), complication: complication)
        handler(entry)
    }
    
    func getTimelineEntries(for complication: CLKComplication, after date: Date, limit: Int, withHandler handler: @escaping ([CLKComplicationTimelineEntry]?) -> Void) {
        var entries: [CLKComplicationTimelineEntry] = []
        let startDate = date
        
        for i in 0..<min(limit, 60) {
            let entryDate = startDate.addingTimeInterval(TimeInterval(i * 60))
            if let entry = createTimelineEntry(for: entryDate, complication: complication) {
                entries.append(entry)
            }
        }
        
        handler(entries)
    }
    
    // MARK: - Sample Templates
    
    func getLocalizableSampleTemplate(for complication: CLKComplication, withHandler handler: @escaping (CLKComplicationTemplate?) -> Void) {
        let template = createTemplate(for: complication.family, date: Date())
        handler(template)
    }
    
    // MARK: - Helper Methods
    
    private func createTimelineEntry(for date: Date, complication: CLKComplication) -> CLKComplicationTimelineEntry? {
        guard let template = createTemplate(for: complication.family, date: date) else {
            return nil
        }
        return CLKComplicationTimelineEntry(date: date, complicationTemplate: template)
    }
    
    private func createTemplate(for family: CLKComplicationFamily, date: Date) -> CLKComplicationTemplate? {
        let iso8601String = formatISO8601UTC(date: date)
        let shortISO8601 = formatShortISO8601UTC(date: date)
        
        switch family {
        case .modularSmall:
            let template = CLKComplicationTemplateModularSmallSimpleText()
            template.textProvider = CLKSimpleTextProvider(text: shortISO8601)
            return template
            
        case .modularLarge:
            let template = CLKComplicationTemplateModularLargeStandardBody()
            template.headerTextProvider = CLKSimpleTextProvider(text: "ISO8601 UTC")
            template.body1TextProvider = CLKSimpleTextProvider(text: iso8601String)
            return template
            
        case .utilitarianSmall:
            let template = CLKComplicationTemplateUtilitarianSmallFlat()
            template.textProvider = CLKSimpleTextProvider(text: shortISO8601)
            return template
            
        case .utilitarianLarge:
            let template = CLKComplicationTemplateUtilitarianLargeFlat()
            template.textProvider = CLKSimpleTextProvider(text: iso8601String)
            return template
            
        case .circularSmall:
            let template = CLKComplicationTemplateCircularSmallSimpleText()
            template.textProvider = CLKSimpleTextProvider(text: shortISO8601)
            return template
            
        case .extraLarge:
            let template = CLKComplicationTemplateExtraLargeSimpleText()
            template.textProvider = CLKSimpleTextProvider(text: shortISO8601)
            return template
            
        case .graphicCorner:
            let template = CLKComplicationTemplateGraphicCornerTextImage()
            template.textProvider = CLKSimpleTextProvider(text: shortISO8601)
            template.imageProvider = CLKFullColorImageProvider(fullColorImage: UIImage(systemName: "clock") ?? UIImage())
            return template
            
        case .graphicBezel:
            let template = CLKComplicationTemplateGraphicBezelCircularText()
            template.textProvider = CLKSimpleTextProvider(text: iso8601String)
            let circularTemplate = CLKComplicationTemplateGraphicCircularImage()
            circularTemplate.imageProvider = CLKFullColorImageProvider(fullColorImage: UIImage(systemName: "clock") ?? UIImage())
            template.circularTemplate = circularTemplate
            return template
            
        case .graphicCircular:
            let template = CLKComplicationTemplateGraphicCircularImage()
            template.imageProvider = CLKFullColorImageProvider(fullColorImage: UIImage(systemName: "clock") ?? UIImage())
            return template
            
        case .graphicRectangular:
            let template = CLKComplicationTemplateGraphicRectangularStandardBody()
            template.headerTextProvider = CLKSimpleTextProvider(text: "ISO8601 UTC")
            template.body1TextProvider = CLKSimpleTextProvider(text: iso8601String)
            return template
            
        @unknown default:
            return nil
        }
    }
    
    private func formatISO8601UTC(date: Date) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        return formatter.string(from: date)
    }
    
    private func formatShortISO8601UTC(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}