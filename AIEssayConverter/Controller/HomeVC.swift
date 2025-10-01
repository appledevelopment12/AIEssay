//
//  HomeVC.swift
//  AIEssayConverter
//
//  Created by Rohit on 20/08/25.
//

import UIKit

class HomeVC: UIViewController {

    @IBOutlet weak var templatelbl: UILabel!
    @IBOutlet weak var premiumlbl: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
      //  self.navigationController?.isNavigationBarHidden = false
       // self.navigationController?.navigationBar.isHidden = false

        templatelbl.text = NSLocalizedString("Recharge", comment: "")
        
        // Observe premium status changes
           NotificationCenter.default.addObserver(self, selector: #selector(updateUIForSubscription), name: .premiumStatusChanged, object: nil)
           
           // Initial UI update
           updateUIForSubscription()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: false)
    }
    
    @objc func updateUIForSubscription() {
        if SubscriptionManager.shared.isPremium {
            premiumlbl.text = "You have take premium."
        } else {
            premiumlbl.text = "You have not take premium."

        }
    }

    // Remove observer to avoid memory leaks
    deinit {
        NotificationCenter.default.removeObserver(self, name: .premiumStatusChanged, object: nil)
    }
    

    @IBAction func templateActionBtn(_ sender: UIButton){
        
        switch sender.tag {
        case 0:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "Our Best Friend"
            self.navigationController?.pushViewController(vc, animated: true)
        case 1:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "Our Country"
            self.navigationController?.pushViewController(vc, animated: true)
        case 2:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "Social Media"
            self.navigationController?.pushViewController(vc, animated: true)
        case 3:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "LeaderShip"
            self.navigationController?.pushViewController(vc, animated: true)
        case 4:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "Leadership"
            self.navigationController?.pushViewController(vc, animated: true)
        case 5:
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "EssayGenerateScreenVC") as! EssayGenerateScreenVC
            vc.selectedTemplate = "Education"
            self.navigationController?.pushViewController(vc, animated: true)
        default:
            print("default")
        }
        
    }
    @IBAction func menuActionBtn(_ sender: UIButton){
        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "Dashboard1VC") as! Dashboard1VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func folderActionBtn(_ sender: UIButton){
        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "HistoryVC") as! HistoryVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
