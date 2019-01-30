//
//  MedicalGuideTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 07/01/19.
//  Copyright © 2019 Victor Catao. All rights reserved.
//

import UIKit

class MedicalGuideTableViewCell: UITableViewCell {

    private let CELL_QUALIFICATION_IDENTIFIER = "ImageCollectionViewCell"
    
    @IBOutlet weak var planView: CataoUIView!
    @IBOutlet weak var cityView: CataoUIView!
    @IBOutlet weak var serviceView: CataoUIView!
    @IBOutlet weak var specialtyView: CataoUIView!
    
    @IBOutlet weak var planLabel: UILabel!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var serviceLabel: UILabel!
    @IBOutlet weak var specialtyLabel: UILabel!
    
    @IBOutlet weak var tituloLabel: UILabel!
    @IBOutlet weak var subtituloLabel: UILabel!
    @IBOutlet weak var kmLabel: UILabel!
    @IBOutlet weak var qualificationsCollectionView: UICollectionView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var qualificationsHeightConstraint: NSLayoutConstraint!
    
    var qualifications: [QualificationGuide] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.qualificationsCollectionView.delegate = self
        self.qualificationsCollectionView.dataSource = self
        self.qualificationsCollectionView.registerNib(named: CELL_QUALIFICATION_IDENTIFIER)
    }
    
    func setup(medicalGuide: MedicalGuideModel) {
        self.planView.isHidden = medicalGuide.plan == nil
        self.cityView.isHidden = medicalGuide.city == nil
        self.serviceView.isHidden = medicalGuide.service == nil
        self.specialtyView.isHidden = medicalGuide.specialty == nil
        
        self.planLabel.text = medicalGuide.plan
        self.cityLabel.text = medicalGuide.city
        self.serviceLabel.text = medicalGuide.service
        self.specialtyLabel.text = medicalGuide.specialty
        
        self.tituloLabel.text = medicalGuide.title
        self.subtituloLabel.text = medicalGuide.subtitle
        
        if let distance = medicalGuide.distance {
            let km = distance.floatValue
            self.kmLabel.text = String(format: "%.1f\nkm", km)
        } else {
            self.kmLabel.text = "-\nkm"
        }
        
        self.descriptionLabel.text = medicalGuide.desc
        
        self.qualifications = medicalGuide.qualifications ?? []
        if let qualif = medicalGuide.qualifications, qualif.count > 0 {
            self.qualificationsHeightConstraint.constant = 20
        } else {
            self.qualificationsHeightConstraint.constant = 0
        }
        self.qualificationsCollectionView.reloadData()
    }
    
}

// MARK: - Collection
extension MedicalGuideTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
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
