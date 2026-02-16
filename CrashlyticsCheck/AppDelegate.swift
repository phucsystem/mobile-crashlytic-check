import UIKit
import FirebaseCore
import FirebaseCrashlytics
import FirebasePerformance

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        if Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil {
            FirebaseApp.configure()
            Crashlytics.crashlytics().setCrashlyticsCollectionEnabled(true)
        } else {
            print("⚠️ GoogleService-Info.plist not found — Firebase not configured")
        }
        return true
    }
}
