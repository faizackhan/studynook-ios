import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {

            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            TasksView()
                .tabItem {
                    Image(systemName: "checklist")
                    Text("Tasks")
                }

            CalendarView()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Plan")
                }

            StatsView()
                .tabItem {
                    Image(systemName: "chart.bar")
                    Text("Stats")
                }

            WellnessView()
                .tabItem {
                    Image(systemName: "heart")
                    Text("Wellness")
                }
        }
    }
}
