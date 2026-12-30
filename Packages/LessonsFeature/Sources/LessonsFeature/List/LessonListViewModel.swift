//
//  LessonListViewModel.swift
//  LessonsFeature
//
//  Created by Fabian on 30/12/26.
//
import Core
import Observation

struct LessonSection: Identifiable {
    let category: LessonCategory
    let lessons: [Lesson]

    var id: LessonCategory { category }
}

@MainActor
@Observable
final class LessonListViewModel {
    private(set) var sections: [LessonSection]

    init(repository: any LessonRepository) {
        sections = LessonCategory.allCases.compactMap { category in
            let lessons = repository.lessons(in: category)
            return lessons.isEmpty ? nil : LessonSection(category: category, lessons: lessons)
        }
    }
}
