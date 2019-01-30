//
//  DatePickerModalViewController.swift
//  Catao
//
//  Created by Victor Catão on 02/01/19.
//  Copyright © 2019 Catao. All rights reserved.
//

import UIKit

class DatePickerModalViewController: UIViewController {

    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var datePicker: UIDatePicker!
    
    private var minDate: Date?
    private var maxDate: Date?
    private var okBlock: ((Date)->())?
    
    convenience required init(minDate: Date?, maxDate: Date?, okBlock: ((Date)->())?) {
        self.init()
        self.minDate = minDate
        self.maxDate = maxDate
        self.okBlock = okBlock
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    
    func setup() {
        self.datePicker.minimumDate = minDate
        self.datePicker.maximumDate = maxDate
    }

    @IBAction func didTapSelect(_ sender: Any) {
        self.dismiss(animated: true) {
            self.okBlock?(self.datePicker.date)
        }
    }
    
    @IBAction func didTapCancel(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
}
