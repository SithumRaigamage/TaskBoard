//
//  SettingsViewModel.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation
import Combine
import SwiftUI

class SettingsViewModel:ObservableObject {
    
    @AppStorage("isDarkMode") var isDarkMode: Bool = false
}
