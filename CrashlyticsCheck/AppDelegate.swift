import UIKit
import DatadogCore
import DatadogRUM
import DatadogCrashReporting
import DatadogLogs

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        Datadog.initialize(
            with: Datadog.Configuration(
                clientToken: "pubad00d78327859b3f551ce96fc19d6ae2",
                env: "dev",
                site: .ap1,
                service: "crashlytics-check"
            ),
            trackingConsent: .granted
        )

        RUM.enable(
            with: RUM.Configuration(
                applicationID: "12e95616-f93b-4cee-8dc3-0e3cf21542ac",
                sessionSampleRate: 100
            )
        )

        CrashReporting.enable()

        Logs.enable()

        return true
    }
}
