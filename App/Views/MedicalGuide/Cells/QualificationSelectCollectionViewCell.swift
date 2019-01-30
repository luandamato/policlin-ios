//
//  QualificationCollectionViewCell.swift
//  Catao
//
//  Created by Victor Catão on 01/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import UIKit

protocol QualificationSelectCollectionViewCellDelegate {
    func didSelect(index: Int)
}

class QualificationSelectCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var checkBoxButton: CheckboxButton!
    @IBOutlet weak var qualificationPictureImageView: UIImageView!
    
    private var delegate: QualificationSelectCollectionViewCellDelegate!
    private var index: Int!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.checkBoxButton.addTarget(self, action: #selector(didTapCheckbox), for: .touchUpInside)
    }
    
    func setup(qualification: QualificacaoLista?, index: Int, delegate: QualificationSelectCollectionViewCellDelegate) {
        self.index = index
        self.delegate = delegate
        
        self.qualificationPictureImageView.setBlobImage(string: qualification?.imgQualificacao)
        self.checkBoxButton.isSelected = qualification?.isSelected ?? false
    }
    
    @objc func didTapCheckbox(){
        self.delegate.didSelect(index: self.index)
    }
    
    
    
}
