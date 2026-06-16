<h1 align="center">✅ TaskBoard</h1>

<p align="center">
  A clean and intuitive iOS task management app — create, organize, and track your tasks with a beautiful SwiftUI interface.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.9-FA7343?style=for-the-badge&logo=swift&logoColor=white" />
  <img src="https://img.shields.io/badge/SwiftUI-5-0070C9?style=for-the-badge&logo=swift&logoColor=white" />
  <img src="https://img.shields.io/badge/iOS-17%2B-black?style=for-the-badge&logo=apple&logoColor=white" />
  <img src="https://img.shields.io/badge/MVVM-Architecture-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" />
</p>

---

## ✨ Features

- 📋 **Task List** — View all tasks with status indicators
- ➕ **Create Tasks** — Add tasks with title, description, and due dates
- 🔍 **Filter & Search** — Filter by status: All, Open, In Progress, Done
- 📄 **Task Detail** — Detailed view with full task information
- ⚙️ **Settings** — Customizable preferences including theme
- 🌙 **Dark Mode** — Full dark/light mode support

---

## 🏗️ Architecture (MVVM)

```
TaskBoard/
├── TaskModel.swift
├── TaskViewModal.swift
├── TaskFilter.swift
├── TaskAPIService.swift    # REST API integration
├── HomeView.swift
├── DetailView.swift
├── FilterView.swift
├── SettingsView.swift
└── SettingsViewModel.swift
```

---

## 🚀 Getting Started

### Requirements

- Xcode 15+
- iOS 17+ simulator or device

### Setup

1. Clone the repo
2. Open `TaskBoard.xcodeproj` in Xcode
3. Select a simulator (iPhone 15 recommended)
4. Hit **⌘R** to build and run

---

## 📜 License

MIT © [Sithum Raigamage](https://github.com/SithumRaigamage)
