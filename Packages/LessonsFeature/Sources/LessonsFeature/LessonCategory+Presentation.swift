//
//  LessonCategory+Presentation.swift
//  LessonsFeature
//
//  Created by Fabian on 30/12/26.
//
import Core
import Foundation

extension LessonCategory {
    var title: LocalizedStringResource {
        let bundle = LocalizedStringResource.BundleDescription.atURL(Bundle.module.bundleURL)

        return switch self {
        case .swiftLanguage:
            LocalizedStringResource("category.swiftLanguage", defaultValue: "Swift language", bundle: bundle)
        case .swiftUI:
            LocalizedStringResource("category.swiftUI", defaultValue: "SwiftUI", bundle: bundle)
        case .designPatterns:
            LocalizedStringResource("category.designPatterns", defaultValue: "Design patterns", bundle: bundle)
        case .architecture:
            LocalizedStringResource("category.architecture", defaultValue: "Architecture", bundle: bundle)
        case .security:
            LocalizedStringResource("category.security", defaultValue: "Security", bundle: bundle)
        }
    }
}
