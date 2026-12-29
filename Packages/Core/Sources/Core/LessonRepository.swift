/// Provides the lessons available in the app.
///
/// Synchronous on purpose: the content ships with the app, so there is no I/O to wait for.
public protocol LessonRepository: Sendable {
    /// All lessons, in display order.
    func lessons() -> [Lesson]
}

public extension LessonRepository {
    func lesson(id: Lesson.ID) -> Lesson? {
        lessons().first { $0.id == id }
    }

    func lessons(in category: LessonCategory) -> [Lesson] {
        lessons().filter { $0.category == category }
    }
}
