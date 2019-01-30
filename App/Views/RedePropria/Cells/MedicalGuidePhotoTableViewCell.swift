//
//  MedicalGuidePhotoTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 13/01/19.
//  Copyright © 2019 Mobile2You. All rights reserved.
//

import UIKit

class MedicalGuidePhotoTableViewCell: UITableViewCell {
    
    private let CELL_QUALIFICATION_IDENTIFIER = "ImageCollectionViewCell"
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var qualificationsCollectionView: UICollectionView!
    @IBOutlet weak var pictureImageView: UIImageView!
    @IBOutlet weak var descLabel: UILabel!
    @IBOutlet weak var qualificationsHeight: NSLayoutConstraint!
    
    var qualifications: [QualificationGuide] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.pictureImageView.clipsToBounds = true
        self.pictureImageView.layer.cornerRadius = 8
        
        self.qualificationsCollectionView.delegate = self
        self.qualificationsCollectionView.dataSource = self
        self.qualificationsCollectionView.registerNib(named: CELL_QUALIFICATION_IDENTIFIER)
    }
    
    func setup(medicalGuide: MedicalGuideModel) {
        self.titleLabel.text = medicalGuide.title
        self.descLabel.text = medicalGuide.desc
        self.pictureImageView.setBlobImage(string: medicalGuide.fotoFachada)
        
        self.qualifications = medicalGuide.qualifications ?? []
        if let qualif = medicalGuide.qualifications, qualif.count > 0 {
            self.qualificationsHeight.constant = 20
        } else {
            self.qualificationsHeight.constant = 0
        }
        self.qualificationsCollectionView.reloadData()
    }
    
}

// MARK: - Collection
extension MedicalGuidePhotoTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 20, height: 20)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.qualifications.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CELL_QUALIFICATION_IDENTIFIER, for: indexPath) as! ImageCollectionViewCell
        cell.setup(img: self.qualifications[indexPath.item].imgQualificacao)
        return cell
    }
    
    
}
