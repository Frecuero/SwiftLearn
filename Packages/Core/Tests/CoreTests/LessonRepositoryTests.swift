import Foundation
import Testing
import Core

@Suite("LessonRepository")
struct LessonRepositoryTests {
    private let repository = StubLessonRepository(items: [
        Lesson(id: "swiftui.button", category: .swiftUI, title: "Button", summary: "Buttons"),
        Lesson(id: "patterns.observer", category: .designPatterns, title: "Observer", summary: "Observer"),
        Lesson(id: "swiftui.text", category: .swiftUI, title: "Text", summary: "Text")
    ])

    @Test("Finds a lesson by its identifier")
    func findsLessonByID() {
        #expect(repository.lesson(id: "patterns.observer")?.category == .designPatterns)
    }

    @Test("Returns nil for an unknown identifier")
    func returnsNilForUnknownID() {
        #expect(repository.lesson(id: "unknown") == nil)
    }

    @Test("Filters by category and keeps the original order")
    func filtersByCategory() {
        #expect(repository.lessons(in: .swiftUI).map(\.id) == ["swiftui.button", "swiftui.text"])
    }

    @Test("Returns an empty list for a category without lessons")
    func returnsEmptyForCategoryWithoutLessons() {
        #expect(repository.lessons(in: .security).isEmpty)
    }
}

private struct StubLessonRepository: LessonRepository {
    let items: [Lesson]

    func lessons() -> [Lesson] { items }
}
