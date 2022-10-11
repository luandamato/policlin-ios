//
//  NotificationTableViewCell.swift
//  Project
//
//  Created by Policlin on 18/09/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import UIKit

class NotificationTableViewCell: UITableViewCell {

    @IBOutlet weak var checkButton: CheckboxButton!
    @IBOutlet weak var notificationTitleLabel: UILabel!
    @IBOutlet weak var notificationDescriptionLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!

    func setup(isEditing: Bool, isSelected: Bool, notificaton: NotificationApp) {
        checkButton.isHidden = !isEditing
        checkButton.isUserInteractionEnabled = false
        checkButton.isSelected = isSelected
        notificationTitleLabel.text = notificaton.titulo
        notificationDescriptionLabel.text = notificaton.descricao
        dateLabel.text = notificaton.dataHoraEnvio
    }
    
}
