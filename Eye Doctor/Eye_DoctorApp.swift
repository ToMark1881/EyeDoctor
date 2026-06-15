//
//  Eye_DoctorApp.swift
//  Eye Doctor
//
//  Created by Vladyslav Vdovychenko on 25.10.2025.
//

import SwiftUI
import AppKit
import UserNotifications

@main
struct Eye_DoctorApp: App {
    
    @StateObject var breakModel = BreakTimerModel()
    
    var body: some Scene {
        MenuBarExtra("Eye Breaks", systemImage: "eye") {
            VStack {
                Text("Інтервал: \(breakModel.intervalMinutes) хв")
                Stepper("Інтервал", value: $breakModel.intervalMinutes, in: 5...60)
                LaunchAtLoginToggle()
                Divider()
                Button("Вийти") { NSApp.terminate(nil) }
            }
            .padding()
            .frame(width: 220)
        }
        .menuBarExtraStyle(.window)
    }
}
