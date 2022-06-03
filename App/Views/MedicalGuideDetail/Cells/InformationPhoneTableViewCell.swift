//
//  InformationPhoneTableViewCell.swift
//  Policlin
//
//  Created by Victor Catão on 30/05/22.
//  Copyright © 2022 Mobile2You. All rights reserved.
//

import UIKit

final class InformationPhoneTableViewCell: UITableViewCell {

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

    override func awakeFromNib() {
        super.awakeFromNib()
        
        phone1NumberLabel.isUserInteractionEnabled = true
        phone1NumberLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone1Number)))

        phone2NumberLabel.isUserInteractionEnabled = true
        phone2NumberLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone2Number)))
        
        phone1WhatsAppIcon.isUserInteractionEnabled = true
        phone1WhatsAppIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone1WhatsApp)))
        
        phone2WhatsAppIcon.isUserInteractionEnabled = true
        phone2WhatsAppIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(didTapPhone2WhatsApp)))
    }
    
    func setup(phones: [MedicalGuideDetailPhone]) {
        self.phones = phones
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
        
    // MARK: Actions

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

extension Collection where Indices.Iterator.Element == Index {
   public subscript(safe index: Index) -> Iterator.Element? {
     return (startIndex <= index && index < endIndex) ? self[index] : nil
   }
}
