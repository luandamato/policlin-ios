//
//  BaseModalViewController.swift
//  Catao
//
//  Created by Marina Bearzi on 12/04/2018.
//  Copyright © 2018 Catao. All rights reserved.
//

import UIKit

class BaseModalViewController: UIViewController {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var inputTextField: CataoTextFieldClass!
    @IBOutlet weak var confirmButton: CataoUIButton!
    @IBOutlet weak var shadowView: UIView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var containerView: CataoUIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupShadow()
        setupTap()
        self.setupAutoScrollWhenKeyboardShowsUp()
    }
    
    override func setScrollViewContentInset(_ inset: UIEdgeInsets) {
        self.scrollView.contentInset = inset
    }
    
    //MARK: - Setups
    func setupShadow(){
        containerView.layer.shadowColor = Colors.MODAL_SHADOW_COLOR.cgColor
        containerView.layer.shadowOpacity = 1.0
        containerView.layer.shadowRadius = 10
        containerView.layer.shadowOffset = CGSize(width: 0, height: 0)
    }
    
    func setupTap(){
        let gesture = UITapGestureRecognizer(target: self, action:  #selector (self.dismiss (_:)))
        shadowView.addGestureRecognizer(gesture)
    }
    
    //MARK: - Taps
    @objc func dismiss(_ sender:UITapGestureRecognizer){
        self.dismiss(animated: true, completion: nil)
    }

    @IBAction func tapButton(_ sender: Any) {
        self.showNotImplementedAlert()
    }
}
