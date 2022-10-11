//
//  ImageDescTableViewCell.swift
//  Policlin
//
//  Created by Policlin on 12/01/19.
//  Copyright © 2019 Policlin. All rights reserved.
//

import UIKit

class ImageDescTableViewCell: UITableViewCell {

    @IBOutlet weak var pictureImageView: UIImageView!
    @IBOutlet weak var descLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func setup(qualification: QualificacaoLista?) {
        self.pictureImageView.setBlobImage(string: qualification?.imgQualificacao)
        self.descLabel.text = qualification?.desc
    }
    
}
