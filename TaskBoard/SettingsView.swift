//
//  SettingsView.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct SettingsView: View {
    
    @StateObject private var settingsStore = SettingsViewModel()
    
    var body: some View {
        
        Form{
            Toggle("Dark Mode", isOn: $settingsStore.isDarkMode)
        }
        .navigationTitle("Settings")
        
    }
    
}

#Preview {
    SettingsView()
}
