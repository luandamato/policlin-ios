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
    
    @IBOutlet private weak var phoneStackView: UIStackView!
    
    @IBOutlet private weak var phone1StackView: UIStackView!
    @IBOutlet private weak var phone1NumberLabel: UILabel!
    @IBOutlet private weak var phone1WhatsAppIcon: UIImageView!
    
    @IBOutlet private weak var phone2StackView: UIStackView!
    @IBOutlet private weak var phone2NumberLabel: UILabel!
    @IBOutlet private weak var phone2WhatsAppIcon: UIImageView!
    
    private var phones: [MedicalGuideDetailPhone] = []
    
    private var phone1: MedicalGuideDetailPhone? {
        return phones[safe: 0]
    }
    
    private var phone2: MedicalGuideDetailPhone? {
        return phones[safe: 1]
    }

    var qualifications: [QualificationGuide] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.qualificationsCollectionView.delegate = self
        self.qualificationsCollectionView.dataSource = self
        self.qualificationsCollectionView.registerNib(named: CELL_QUALIFICATION_IDENTIFIER)
        
        phone1NumberLabel.isUserInteractionEnabled = true
        phone1NumberLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone1Number)))

        phone2NumberLabel.isUserInteractionEnabled = true
        phone2NumberLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone2Number)))
        
        phone1WhatsAppIcon.isUserInteractionEnabled = true
        phone1WhatsAppIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone1WhatsApp)))
        
        phone2WhatsAppIcon.isUserInteractionEnabled = true
        phone2WhatsAppIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone2WhatsApp)))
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
        
        var phonesArray: [MedicalGuideDetailPhone] = []
        if let phone1 = medicalGuide.phone1, phone1 != "" {
            phonesArray.append(
                MedicalGuideDetailPhone(phone: phone1, isWhatsApp: medicalGuide.phone1Type == "2")
            )
        }
        
        if let phone2 = medicalGuide.phone2, phone2 != "" {
            phonesArray.append(
                MedicalGuideDetailPhone(phone: phone2, isWhatsApp: medicalGuide.phone2Type == "2")
            )
        }
        
        setup(phones: phonesArray)
    }
    
    private func setup(phones: [MedicalGuideDetailPhone]) {
        self.phones = phones
        
        guard phones.isEmpty == false else {
            self.phoneStackView.isHidden = true
            return
        }
        self.phoneStackView.isHidden = false
        
        guard let phone1 = self.phone1 else { return }
        phone1NumberLabel.text = phone1.phone
        phone1WhatsAppIcon.isHidden = !phone1.isWhatsApp
        
        guard let phone2 = self.phone2 else {
            phone2StackView.isHidden = true
            return
        }
        phone2StackView.isHidden = false
        phone2NumberLabel.text = phone2.phone
        phone2WhatsAppIcon.isHidden = !phone2.isWhatsApp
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

extension MedicalGuideTableViewCell {

    @objc private func didTapPhone1Number() {
        guard let phone = self.phone1 else { return }
        call(to: phone.phone)
    }
    
    @objc private func didTapPhone2Number() {
        guard let phone = self.phone2 else { return }
        call(to: phone.phone)
    }
    
    @objc private func didTapPhone1WhatsApp() {
        guard let phone = self.phone1 else { return }
        openWhatsApp(with: phone.phone)
    }
    
    @objc private func didTapPhone2WhatsApp() {
        guard let phone = self.phone2 else { return }
        openWhatsApp(with: phone.phone)
    }
    
    // MARK: Helpers

    private func call(to number: String) {
        guard let url = URL(string: "tel://\(number.cleanPhone)") else { return }
        UIApplication.shared.open(url)
    }
    
    private func openWhatsApp(with number: String) {
        guard let url = URL(string: "https://wa.me/+55\(number.cleanPhone)") else {
            return
        }
        UIApplication.shared.open(url)
    }
}
