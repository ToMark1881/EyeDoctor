//
//  Eye_Doctor_LauncherApp.swift
//  Eye Doctor Launcher
//
//  Created by Vladyslav Vdovychenko on 25.10.2025.
//

import SwiftUI

@main
struct Eye_Doctor_LauncherApp: App {
    private let mainBundleID = "com.tomark.Eye-Doctor"
    
    init() {
        let alreadyRunning = NSRunningApplication
            .runningApplications(withBundleIdentifier: mainBundleID)
            .isEmpty == false
        
        if !alreadyRunning {
            NSWorkspace.shared.launchApplication(
                withBundleIdentifier: mainBundleID,
                options: [.withoutActivation, .async],
                additionalEventParamDescriptor: nil,
                launchIdentifier: nil
            )
        }
        DispatchQueue.main.async { NSApp.terminate(nil) }
    }
    
    var body: some Scene { Settings {} }
}
