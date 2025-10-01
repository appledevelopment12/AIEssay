//
//  SubscriptionVC.swift
//  AIEssayConverter
//
//  Created by Rohit on 01/10/25.
//
import UIKit
import StoreKit

class SubscriptionVC: UIViewController  {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        Task {
            await SubscriptionManager.shared.fetchProducts()
        }
    }

    @IBAction func yearlyActionBtn(_ sender: UIButton){
        Task {
            await SubscriptionManager.shared.purchase("com.yearly") { success in
                if success {
                    self.navigateToHome()
                }
            }
        }
    }

    @IBAction func monthlyActionBtn(_ sender: UIButton){
        Task {
            await SubscriptionManager.shared.purchase("com.Monthly") { success in
                if success {
                    self.navigateToHome()
                }
            }
        }
    }

    @IBAction func restoreActionBtn(_ sender: UIButton){
        Task {
            try? await SubscriptionManager.shared.restorePurchases()
            self.navigateToHome()
        }
    }

    
    @IBAction func ContinueWithAddActionBtn(_ sender: UIButton){
        print("📢 Continue with Ads")
        navigateToHome()
    }
    
    private func navigateToHome() {
        print("hii")
        DispatchQueue.main.async {
            if let homeVC = self.storyboard?.instantiateViewController(withIdentifier: "HomeVC") {
                homeVC.modalTransitionStyle = .flipHorizontal
                homeVC.modalPresentationStyle = .fullScreen
                self.present(homeVC, animated: true, completion: nil)
            }
        }
    }
}
