import UIKit

final class SessionManager {
    static func logout() {
        // 1) Limpiar sesión
        UserDefaults.standard.removeObject(forKey: "currentUsername")

        // 2) Crear login como root
        let login = ViewController()
        let rootVC: UIViewController = login

        // 3) Reasignar la ventana activa
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = scene.windows.first {
            window.rootViewController = rootVC
            window.makeKeyAndVisible()
            UIView.transition(with: window, duration: 0.3, options: .transitionFlipFromLeft, animations: nil)
        }
    }
}
