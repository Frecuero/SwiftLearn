//
//  LessonListView.swift
//  LessonsFeature
//
//  Created by Fabian on 30/12/26.
//
import Core
import SwiftUI

public struct LessonListView: View {
    @State private var viewModel: LessonListViewModel

    public init(repository: any LessonRepository) {
        _viewModel = State(initialValue: LessonListViewModel(repository: repository))
    }

    public var body: some View {
        NavigationStack {
            List(viewModel.sections) { section in
                Section {
                    ForEach(section.lessons) { lesson in
                        NavigationLink {
                                LessonDetailView(lesson: lesson)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(lesson.title)
                                    .font(.headline)
                                Text(lesson.summary)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                } header: {
                    Text(section.category.title)
                }
            }
            .navigationTitle(Text(verbatim: "SwiftLearn"))
        }
    }
}

#Preview {
    LessonListView(repository: StaticLessonRepository())
}
