//
//  DashboardVC.swift
//  AIEssayConverter
//
//  Created by Rohit on 20/08/25.
//

import UIKit

class DashboardVC: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func GenerateActionBtn(_ sender: UIButton){
        
        // First, check if user has premium
        if SubscriptionManager.shared.isPremium {
            navigateNextScreen()
        } else {
            // Not premium → show subscription screen
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SubscriptionVC")
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    private func navigateNextScreen() {
        let isLanguageSelected = UserDefaults.standard.bool(forKey: "isLanguageSelected")
        
        if isLanguageSelected {
            // Navigate to HomeVC
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "HomeVC")
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            // Navigate to language selection
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "Dashboard1VC")
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}
