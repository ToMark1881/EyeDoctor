//
//  BreakTimeModel.swift
//  Eye Doctor
//
//  Created by Vladyslav Vdovychenko on 25.10.2025.
//

import SwiftUI
import AppKit
import UserNotifications

class BreakTimerModel: ObservableObject {
    
    @AppStorage("breakInterval") var intervalMinutes: Int = 30 {
        didSet {
            startTimer()
        }
    }
    
    private var timer: Timer?
    
    init() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, error in
            if let error = error {
                print("Authorization error: \(error)")
            }
        }
        
        startTimer()
        setupSleepWakeObservers()
    }
    
    func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: TimeInterval(intervalMinutes * 60),
                                     repeats: true) { [weak self] _ in
            self?.sendBreakNotification()
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func sendBreakNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Відпочинок для очей"
        content.body = "Минуло \(intervalMinutes) хв – час розім’яти очі!"
        content.sound = UNNotificationSound.default
        let request = UNNotificationRequest(identifier: UUID().uuidString,
                                            content: content, trigger: nil)
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }
    
    private func setupSleepWakeObservers() {
        let center = NSWorkspace.shared.notificationCenter
        center.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in
            self?.stopTimer()
        }
        center.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { [weak self] _ in
            self?.startTimer()
        }
    }
}
