// import Flutter
// import UIKit

// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     GeneratedPluginRegistrant.register(with: self)
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }


import Flutter
import UIKit
import BackgroundTasks   // <-- IMPORTANT
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
    
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // Allow local notifications to be displayed while the app is in foreground.
    if #available(iOS 10.0, *) {
        UNUserNotificationCenter.current().delegate = self
    }
    
    // REGISTER BACKGROUND TASKS (with error handling)
    do {
        BGTaskScheduler.shared.register(
            forTaskWithIdentifier: "com.tawazon.ai.refresh",
            using: nil
        ) { task in
            self.handleRefreshTask(task: task as! BGAppRefreshTask)
        }

        BGTaskScheduler.shared.register(
            forTaskWithIdentifier: "com.tawazon.ai.processing",
            using: nil
        ) { task in
            self.handleProcessingTask(task: task as! BGProcessingTask)
        }
    } catch {
        // Log error but don't crash the app
        print("Background task registration failed: \(error)")
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // MARK: - BACKGROUND TASK HANDLERS

  func handleRefreshTask(task: BGAppRefreshTask) {
      task.expirationHandler = {
          // Clean up if it takes too long
      }

      // Do your background refresh work here

      task.setTaskCompleted(success: true)
  }

  func handleProcessingTask(task: BGProcessingTask) {
      task.expirationHandler = {
          // Clean up if needed
      }

      // Do your long-running background work here

      task.setTaskCompleted(success: true)
  }
}
