//
//  TokenVC.swift
//  Project
//
//  Created by Luan Rocha Damato on 20/07/23.
//  Copyright © 2023 Policlin. All rights reserved.
//

import UIKit

class TokenVC: UIViewController {

    @IBOutlet weak var viewBeneficiario: UIView!
    @IBOutlet weak var lblExpira: UILabel!
    @IBOutlet weak var btnNovoToken: CataoUIButton!
    @IBOutlet weak var lblToken: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var lblBeneficiario: UILabel!
    var timer: Timer?
    var notificationDate: Date?
    private var dependentes: [BeneficiarioTokenResponse] = []
    
    let model = TokenViewModel()
    
    var validade = Float(60)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Token de Atendimento"
        self.configureWithoutToken()
        self.verificaDependentes()
        self.lblBeneficiario.text = model.getUserSelected()
        self.addObservable()
    }
    
    func addObservable(){
        let notificationCenter = NotificationCenter.default
        notificationCenter.addObserver(self, selector: #selector(movingToBackground), name: NSNotification.Name.UIApplicationDidEnterBackground, object: nil)
        
        notificationCenter.addObserver(self, selector: #selector(movingToForeground), name: NSNotification.Name.UIApplicationWillEnterForeground, object: nil)

    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        configureWithoutToken()
    }
    
    func verificaDependentes(){
        self.showLoader()
        self.model.getDependents(success: { (lista) in
            self.dependentes = lista
            self.hideLoader()
            self.viewBeneficiario.isHidden = lista.count <= 1
        }, error: {(msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        })
    }
    
    @objc func movingToBackground() {
        notificationDate = Date()
    }

    @objc func movingToForeground() {
        let deltaTime: Int = Int(Date().timeIntervalSince(notificationDate!))
        validade -= Float(deltaTime - 2)
    }
    
    func setTimer(){
        self.lblExpira.text = "Seu token expira em:"
        self.lblToken.text = model.GetToken()
        self.validade = model.getValidade() * 60
        progressBar.progress = 100
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateCounter), userInfo: nil, repeats: true)
    }
    

    @objc func updateCounter() {
        if(validade > 0) {
            validade -= 1
            lblTimer.text = self.timeString(time: TimeInterval(validade))
            self.progressBar.progress = Float((validade*1)/(self.model.getValidade()*60))
        }
        else{
            timer?.invalidate()
            configureWithoutToken()
        }
    }
    
    func configureWithoutToken(){
        timer?.invalidate()
        self.lblToken.text = "- - -"
        self.lblTimer.text = ""
        self.lblExpira.text = "Sem Token disponível"
        self.btnNovoToken.isHidden = false
        
    }
    
    func timeString(time: TimeInterval) -> String {
            let minute = Int(time) / 60 % 60
            let second = Int(time) % 60

            // return formated string
            return String(format: "%02i:%02i", minute, second)
        }

    @IBAction func gotoBeneficiarios(_ sender: Any) {
        let vc = DepentesTokenVC()
        vc.vm = self.model
        vc.delegate = self
        vc.itens = self.dependentes
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func GerarToken(_ sender: Any) {
        self.showLoader()
        model.fetchInfos(success: {
            self.setTimer()
            self.hideLoader()
            self.btnNovoToken.isHidden = true
        }, error: { (msg) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        })
    }

}
extension TokenVC: BeneficiarioDelegate{
    func comeBack(texto: String) {
        self.lblBeneficiario.text = texto
    }
    
}
