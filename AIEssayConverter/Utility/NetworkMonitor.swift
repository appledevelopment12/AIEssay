//
//  NetworkMonitor.swift
//  AIEssayConverter
//
//  Created by Rohit on 19/09/25.
//

import Network
import UIKit

class NetworkMonitor {
    static let shared = NetworkMonitor()
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "InternetMonitor")
    
    var isConnected: Bool = true
    
    private init() {
        monitor.pathUpdateHandler = { path in
            if path.status == .satisfied {
                // Internet available
                if !self.isConnected {
                    print("✅ Internet Restored")
                }
                self.isConnected = true
            } else {
                // Internet lost
                if self.isConnected { // only once trigger
                    print("❌ Internet Lost")
                    self.isConnected = false
                    DispatchQueue.main.async {
                        self.showNoInternetAlert()
                    }
                }
            }
        }
        monitor.start(queue: queue)
    }
    
    private func showNoInternetAlert() {
        guard let topVC = UIApplication.shared.topMostViewController() else { return }
        
        // Agar already alert show ho raha hai to dobara mat dikhao
        if topVC.presentedViewController is UIAlertController { return }
        
        let alert = UIAlertController(
            title: "No Internet Connection",
            message: "Please check your internet connectivity.",
            preferredStyle: .alert
        )
        
        let ok = UIAlertAction(title: "OK", style: .default) { _ in
            // Retry check after 1 sec
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if !self.isConnected {
                    self.showNoInternetAlert()
                }
            }
        }
        
        alert.addAction(ok)
        topVC.present(alert, animated: true, completion: nil)
    }
}
extension UIApplication {
    func topMostViewController(base: UIViewController? = UIApplication.shared.connectedScenes
        .compactMap { ($0 as? UIWindowScene)?.keyWindow }
        .first?.rootViewController) -> UIViewController? {
        
        if let nav = base as? UINavigationController {
            return topMostViewController(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController {
            return topMostViewController(base: tab.selectedViewController)
        }
        if let presented = base?.presentedViewController {
            return topMostViewController(base: presented)
        }
        return base
    }
}
