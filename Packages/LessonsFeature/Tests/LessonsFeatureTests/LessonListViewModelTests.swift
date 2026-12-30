//
//  LessonListViewModelTests.swift
//  LessonsFeature
//
//  Created by Fabian on 29/12/26.
//

import Core
import Testing
@testable import LessonsFeature

@MainActor
@Suite("LessonListViewModel")
struct LessonListViewModelTests {
    @Test("Groups lessons by category, in order and without empty sections")
    func groupsLessonsByCategory() {
        let repository = StubLessonRepository(items: [
            Lesson(id: "observer", category: .designPatterns, title: "Observer", summary: ""),
            Lesson(id: "button", category: .swiftUI, title: "Button", summary: "")
        ])

        let viewModel = LessonListViewModel(repository: repository)

        #expect(viewModel.sections.map(\.category) == [.swiftUI, .designPatterns])
    }
}

private struct StubLessonRepository: LessonRepository {
    let items: [Lesson]

    func lessons() -> [Lesson] { items }
}
