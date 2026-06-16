//
//  ContentView.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isDarkMode") var isDarkMode: Bool = false
    @StateObject var viewModel = TaskViewModal()
    var body: some View {
        
        TabView {
    
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            
            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gear")
            }
            
            NavigationStack {
                FilterView(viewModel: viewModel)
            }
            .tabItem {
                Label("Filter", systemImage: "filemenu.and.selection")
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

#Preview {
    ContentView()
}
