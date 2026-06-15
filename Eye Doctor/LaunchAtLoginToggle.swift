//
//  LaunchAtLoginToggle.swift
//  Eye Doctor
//
//  Created by Vladyslav Vdovychenko on 25.10.2025.
//

import ServiceManagement
import SwiftUI

struct LaunchAtLoginToggle: View {
    @AppStorage("launchAtLogin") private var launchAtLogin = false
    
    private let helperID = "com.tomark.Eye-Doctor-Launcher" // Bundle ID хелпера

    var body: some View {
        Toggle("Запускати на старті", isOn: Binding(
            get: {
                launchAtLogin || (SMAppService.loginItem(identifier: helperID).status == .enabled)
            },
            set: { newValue in
                do {
                    if newValue {
                        try SMAppService.loginItem(identifier: helperID).register()
                    } else {
                        try SMAppService.loginItem(identifier: helperID).unregister()
                    }
                    
                    launchAtLogin = newValue
                } catch {
                    print("Failed to set login item: \(error)")
                }
            }
        ))
    }
}
