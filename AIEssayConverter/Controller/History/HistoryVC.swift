//
//  HistoryVC.swift
//  AIEssayConverter
//
//  Created by Rohit on 22/08/25.
//

import UIKit

class HistoryVC: UIViewController {

    @IBOutlet weak var essayCountLabel: UILabel!
    @IBOutlet weak var essayListCV: UICollectionView!
    var essays: [EssayGenerateModel] = []   // CoreData से आने वाला data

   
        override func viewDidLoad() {
            super.viewDidLoad()
            setupCollectionView()
            fetchEssays()
        }
   
    private func setupCollectionView() {
            essayListCV.delegate = self
            essayListCV.dataSource = self
            essayListCV.register(UINib(nibName: "HistoryCell", bundle: nil), forCellWithReuseIdentifier: "HistoryCell")
        }
        
        private func fetchEssays() {
            essays = CoreDataManager.shared.fetchEssays()   // ✅ CoreData से data लाओ
            essayCountLabel.text = "Essays: \(essays.count)" // Top label update
            essayListCV.reloadData()
        }
        
        // Helper for formatting date
        private func formattedDate(from date: Date?) -> String {
            guard let date = date else { return "" }
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a, dd/MM/yyyy"  // Example: 4:30 PM, 21/05/2025
            return formatter.string(from: date)
        }
    
    @IBAction func Backbtn(_ sender: UIButton){
        self.navigationController?.popViewController(animated: true)
    }
    }

    // MARK: - UITableViewDelegate, UITableViewDataSource
extension HistoryVC: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return essays.count   // ✅ CoreData count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = essayListCV.dequeueReusableCell(withReuseIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
        
        let essay = essays[indexPath.item]
        cell.essayTitleLabel.text = essay.title ?? "No Title"
        cell.essayTextLabel.text = essay.content ?? "No Content"
        cell.dateTimeLabel.text = formattedDate(from: essay.date)
        
        return cell
    }
}
extension HistoryVC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
    
        return CGSize(width: collectionView.bounds.width/2 - 5, height: 200)
    }
    

}
