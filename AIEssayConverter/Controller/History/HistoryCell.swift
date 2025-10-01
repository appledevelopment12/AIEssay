//
//  HistoryCell.swift
//  AIEssayConverter
//
//  Created by Rohit on 22/08/25.
//

import UIKit

class HistoryCell: UICollectionViewCell {
    
    @IBOutlet weak var essayTitleLabel: UILabel!
    @IBOutlet weak var essayTextLabel: UILabel!
    @IBOutlet weak var dateTimeLabel: UILabel!
    @IBOutlet weak var dotBtn: UIButton!
    @IBOutlet weak var backView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    @IBAction func dotActionBtn(_ sender: UIButton){
        
    }

}
