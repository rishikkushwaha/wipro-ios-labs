import SwiftUI

struct CourseListView: View {
    @State private var courses: [Course] = Course.sampleCourses

    private var categories: [String] {
        Array(Set(courses.map { $0.category })).sorted()
    }

    var body: some View {
        NavigationStack {
            Group {
                if courses.isEmpty {
                    EmptyCoursesView()
                } else {
                    courseList
                }
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Course Explorer")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var courseList: some View {
        List {
            Section {
                welcomeHeader
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }

            Section("Explore Categories") {
                categoryScroller
                    .listRowInsets(
                        EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16)
                    )
            }

            Section {
                ForEach(courses) { course in
                    NavigationLink {
                        CourseDetailView(course: course)
                    } label: {
                        CourseCardView(course: course)
                    }
                }
            } header: {
                Text("All Courses")
            }
        }
        .listStyle(.insetGrouped)
    }

    private var welcomeHeader: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Learn Something New")
                .font(.title2.weight(.bold))

            Text("Discover courses and build skills for your future.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                Label("\(courses.count) Courses", systemImage: "book")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.blue)

                Spacer()

                Text("Start Learning")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.green)
            }
            .padding(.top, 6)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private var categoryScroller: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 9) {
                ForEach(categories, id: \.self) { category in
                    CategoryLabelView(category: category)
                }
            }
        }
    }
}

#Preview("Courses Available") {
    CourseListView()
}

#Preview("Empty State") {
    NavigationStack {
        EmptyCoursesView()
            .navigationTitle("Course Explorer")
    }
}
