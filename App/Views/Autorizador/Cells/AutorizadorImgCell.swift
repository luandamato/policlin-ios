//
//  AutorizadorImgCell.swift
//  Project
//
//  Created by Luan Rocha Damato on 09/03/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class AutorizadorImgCell: UICollectionViewCell {

    @IBOutlet weak var imgCancel: UIImageView!
    @IBOutlet weak var img: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        img.layer.cornerRadius = 8
    }
    
    func setImageFromStringrURL(stringUrl: String) {
        imgCancel.isHidden = true
        if let url = URL(string: stringUrl) {
        URLSession.shared.dataTask(with: url) { (data, response, error) in
          // Error handling...
          guard let imageData = data else { return }

          DispatchQueue.main.async {
              if let image = UIImage(data: imageData){
                  self.img.image = image
              }
              else{
                  self.img.image = UIImage(named: "add_document")
              }
          }
        }.resume()
      }
    }

}
