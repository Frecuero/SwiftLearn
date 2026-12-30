//
//  SwiftLearnApp.swift
//  SwiftLearn
//
//  Created by Fabian on 29/12/26.
//

import Core
import LessonsFeature
import SwiftUI

@main
struct SwiftLearnApp: App {
    private let repository: any LessonRepository = StaticLessonRepository()

    var body: some Scene {
        WindowGroup {
            LessonListView(repository: repository)
        }
    }
}
