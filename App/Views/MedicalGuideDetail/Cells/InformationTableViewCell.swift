//
//  InformationTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 09/01/19.
//  Copyright © 2019 Victor Catao. All rights reserved.
//

import UIKit

class InformationTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var informationLabel: UILabel!
    @IBOutlet weak var qualificationCollectionView: UICollectionView!
    
    private var qualifications: [QualificationGuide] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        qualificationCollectionView.registerNib(named: "ImageCollectionViewCell")
        qualificationCollectionView.dataSource = self
        qualificationCollectionView.delegate = self
    }
    
    func setup(title: String?, information: String?) {
        self.qualificationCollectionView.isHidden = true
        self.informationLabel.isHidden = false
        
        self.titleLabel.text = title
        self.informationLabel.text = information
    }
    
    func setup(title: String?, qualifications: [QualificationGuide]) {
        self.qualificationCollectionView.isHidden = false
        self.informationLabel.isHidden = true
        
        self.titleLabel.text = title
        self.qualifications = qualifications
        self.qualificationCollectionView.reloadData()
    }
    
}

extension InformationTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 25, height: 25)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.qualifications.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCollectionViewCell", for: indexPath) as! ImageCollectionViewCell
        cell.setup(img: self.qualifications[indexPath.item].imgQualificacao)
        return cell
    }
    
}
