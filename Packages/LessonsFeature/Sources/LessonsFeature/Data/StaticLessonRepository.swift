//
//  StaticLessonRepository.swift
//  LessonsFeature
//
//  Created by Fabian on 29/12/26.
//

import Core
import Foundation

public struct StaticLessonRepository: LessonRepository {
    public init() {}

    public func lessons() -> [Lesson] {
        [
            Lesson(
                id: "swiftui.button",
                category: .swiftUI,
                title: LocalizedStringResource(
                    "lesson.button.title",
                    defaultValue: "Button",
                    bundle: .atURL(Bundle.module.bundleURL)
                ),
                summary: LocalizedStringResource(
                    "lesson.button.summary",
                    defaultValue: "Runs an action when the user taps it.",
                    bundle: .atURL(Bundle.module.bundleURL)
                )
            )
        ]
    }
}
