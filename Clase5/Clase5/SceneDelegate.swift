import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)

        // 🔥 Primera pantalla creada por código
        let inicioVC = ViewController()

        let navigationController = UINavigationController(rootViewController: inicioVC)

        window.rootViewController = navigationController
        self.window = window
        window.makeKeyAndVisible()
    }
}

    func sceneDidDisconnect(_ scene: UIScene) {
        // Se libera cuando la escena se descarta
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // La app vuelve a estar activa
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // La app pasa a estado inactivo
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Vuelve del fondo
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Entra en segundo plano
    }

