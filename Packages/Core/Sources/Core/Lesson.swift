import Foundation

/// A single topic the user can learn about.
public struct Lesson: Identifiable, Equatable, Sendable {
    /// Stable, unique identifier, e.g. `"swiftui.button"`.
    public let id: String
    public let category: LessonCategory
    public let title: LocalizedStringResource
    public let summary: LocalizedStringResource

    public init(
        id: String,
        category: LessonCategory,
        title: LocalizedStringResource,
        summary: LocalizedStringResource
    ) {
        self.id = id
        self.category = category
        self.title = title
        self.summary = summary
    }
}
