//
//  customTableViewCell.swift
//  Tokio 6
//
//  Created by Osasu sanchez on 18/1/26.
//

import UIKit

class customTableViewCell: UITableViewCell {

    @IBOutlet weak var imageUrl: UIImageView!
    @IBOutlet weak var nameSong: UILabel!
    @IBOutlet weak var cretorSong: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
