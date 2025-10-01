//
//  Dashboard1VC.swift
//  AIEssayConverter
//
//  Created by Rohit on 20/08/25.
//


import UIKit

class Dashboard1VC: UIViewController {

    @IBOutlet weak var languageList: UICollectionView!
    var arr = ["English", "Arabic", "German", "Spanish", "Farsi", "French", "Bangla", "Chinese", "Japanese", "Hindi", "Dutch", "Italian"]
        var selectedLanguageCode = ""
        var selectedIndex = 0
    
        override func viewDidLoad() {
            super.viewDidLoad()
            setupTableView()
        }
    @IBAction func ContinueActionbtn(_ sender: UIButton) {
        UserDefaults.standard.set(true, forKey: "isLanguageSelected")
        UserDefaults.standard.set(selectedLanguageCode, forKey: "AppLanguage")
        LocalizationManager.shared.currentLanguage = selectedLanguageCode
        
        // Agar pehle se language selected thi → restart app (rootVC reset)
        if UserDefaults.standard.bool(forKey: "isLanguageSelected") {
            guard let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate,
                  let window = sceneDelegate.window else { return }
            
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
           // let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeVC")
            let homeVC = storyboard.instantiateViewController(withIdentifier: "DashboardVC")
            let nav = UINavigationController(rootViewController: homeVC)
            
            window.rootViewController = nav
            window.makeKeyAndVisible()
            
            // Animation (optional)
            UIView.transition(with: window, duration: 0.4, options: .transitionCrossDissolve, animations: {}, completion: nil)
        } else {
            // First time language selection → just push HomeVC
            let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "HomeVC")
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }

        private func setupTableView() {
            languageList.delegate = self
            languageList.dataSource = self
            languageList.register(UINib(nibName: "languagesCell", bundle: nil), forCellWithReuseIdentifier: "languagesCell")
        }
    }

    // MARK: - UITableViewDelegate, UITableViewDataSource
extension Dashboard1VC: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        var cell = languageList.dequeueReusableCell(withReuseIdentifier: "languagesCell",for:indexPath) as! languagesCell
        cell.languageLabel.text = arr[indexPath.row]
        
        if indexPath.item == selectedIndex {
            cell.backView.borderColor = hexStringToUIColor(hex: "967EF7")
        }else{
            cell.backView.borderColor = UIColor.lightGray

        }

        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.item
        let selectedLanguage = arr[indexPath.item]
        var languageCode = "en"
        switch selectedLanguage {
        case "English":   languageCode = "en"
        case "Arabic":    languageCode = "ar"
        case "German":    languageCode = "de"
        case "Spanish":   languageCode = "es"
        case "Farsi":     languageCode = "fa"
        case "French":    languageCode = "fr"
        case "Bangla":    languageCode = "bn"
        case "Chinese":   languageCode = "zh-Hans"
        case "Japanese":  languageCode = "ja"
        case "Hindi":     languageCode = "hi"
        case "Dutch":     languageCode = "nl"
        case "Italian":   languageCode = "it"
        default:          languageCode = "en"
        }

        self.selectedLanguageCode = languageCode
        languageList.reloadData()
    }
   
    }
extension Dashboard1VC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
    
        return CGSize(width: collectionView.bounds.width/2 - 10, height: 65)
    }
    

}
