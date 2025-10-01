//
//  EssayOptionPopupVC.swift
//  AIEssayConverter
//
//  Created by Rohit on 21/08/25.
//

import UIKit

// MARK: - Popup VC
class EssayOptionPopupVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var options: [String] = []
    var selectedOption: String?
    var onOptionSelected: ((String) -> Void)?
    
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    // TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return options.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: "cell")
        let option = options[indexPath.row]
        cell.textLabel?.text = option
        
        // Add checkbox style
        if option == selectedOption {
            cell.accessoryType = .checkmark
        } else {
            cell.accessoryType = .none
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedOption = options[indexPath.row]
        onOptionSelected?(selectedOption!)
        dismiss(animated: true, completion: nil)
    }
}
