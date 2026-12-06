import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Standard registration
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // This ensures that when the Scene Delegate creates the engine,
  // the plugins are registered to that specific registry.
  override func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
    let config = UISceneConfiguration(name: "flutter", sessionRole: connectingSceneSession.role)
    config.delegateClass = FlutterSceneDelegate.self
    return config
  }
}

// Implement the Scene Delegate to handle plugin registration for the UI Window
class FlutterSceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        window = UIWindow(windowScene: windowScene)
        let controller = FlutterViewController()

        // CRITICAL: Register plugins with THIS specific controller/engine instance
        GeneratedPluginRegistrant.register(with: controller)

        window?.rootViewController = controller
        window?.makeKeyAndVisible()
    }
}
