//
//  LessonDetailView.swift
//  LessonsFeature
//
//  Created by Fabian on 30/12/26.
//

import Core
import SwiftUI

struct LessonDetailView: View {
    let lesson: Lesson

    var body: some View {
        ScrollView {
            Text(lesson.summary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
        }
        .navigationTitle(Text(lesson.title))
    }
}

#Preview {
    NavigationStack {
        LessonDetailView(lesson: StaticLessonRepository().lessons()[0])
    }
}
