//
//  HomeViewController.swift
//  Catao
//
//  Created by Catao on 19/12/2017.
//  Copyright © 2017 Catao. All rights reserved.
//

import UIKit
import LGSideMenuController

class HomeViewController: UIViewController {
    
    var forceUpdate = false
    var optionalUpdate = false
    @IBOutlet weak var collection: UICollectionView!
    let BANNER_CELL_IDENTIFIER = "BannerCollectionViewCell"
    
    @IBOutlet weak var viewCarrossel: UIView!
    @IBOutlet weak var alturaLista: NSLayoutConstraint!
    var imgs = [CellHome(id: 10, img: "Central_de_atendimento"),
                CellHome(id: 1, img: "medical_guide"),
                CellHome(id: 4, img: "health_insurance"),
                CellHome(id: 5, img: "home_boleto"),
                CellHome(id: 3, img: "favorites"),
                CellHome(id: 2, img: "own_network"),
                CellHome(id: 7, img: "extrato_home"),
                CellHome(id: 6, img: "pesquisa_valores_home"),
                CellHome(id: 8, img: "home_IR"),
                CellHome(id: 9, img: "autorizador_home"),
                CellHome(id: 11, img: "Gerar_Token")]
    
    
    @IBOutlet weak var userInfosLabel: UILabel!
    @IBOutlet weak var bannersCollectionView: UICollectionView!
    @IBOutlet weak var bannersPageControl: UIPageControl!
    
    @IBOutlet weak var loaderBanners: UIActivityIndicatorView!
    
    var carouselStarted = false
    let viewModel = HomeViewModel()
    let timer = Timer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        let alturaTela = UIScreen.main.bounds.height
        self.alturaLista.constant = alturaTela - 355
        
    }
    
    func verificaBoleto(){
        MAPPManager.getPermissao(success: { (network) in
            let permiteBoleto = network.boleto?.toBool() ?? false
            let permiteCentral = network.central?.toBool() ?? false
            let permiteToken = network.gerarToken?.toBool() ?? false
            let permiteFm = (network.copartFM?.isEmpty) ?? true
            let permiteIR = network.IR?.toBool() ?? false
            let permiteAutorizador = network.autorizador?.toBool() ?? false
            let permiteListaUsuario = network.selecaoBeneficiarioAutorizador?.toBool() ?? false
            UserDefaults.standard.set(permiteListaUsuario, forKey: KEY_LISTA_USUARIOS)
            if !permiteBoleto{
                if let index = self.imgs.firstIndex(where: {$0.id == 5}){
                    self.imgs.remove(at: index)
                }
            }
            if !permiteCentral{
                if let index = self.imgs.firstIndex(where: {$0.id == 10}){
                    self.imgs.remove(at: index)
                }
            }
            if permiteFm{
                if let index = self.imgs.firstIndex(where: {$0.id == 6}){
                    self.imgs.remove(at: index)
                }
                if let index = self.imgs.firstIndex(where: {$0.id == 7}){
                    self.imgs.remove(at: index)
                }
            }
            if !permiteIR{
                if let index = self.imgs.firstIndex(where: {$0.id == 8}){
                    self.imgs.remove(at: index)
                }
            }
            if !permiteAutorizador{
                if let index = self.imgs.firstIndex(where: {$0.id == 9}){
                    self.imgs.remove(at: index)
                }
            }
            if !permiteToken{
                if let index = self.imgs.firstIndex(where: {$0.id == 11}){
                    self.imgs.remove(at: index)
                }
            }
            self.collection.reloadData()
            self.hideLoader()
        }) { (msg, status) in
            self.hideLoader()
            self.showErrorAlert(message: msg)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigation(disappear: false)
        (UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.isLeftViewSwipeGestureEnabled = true
        (UIApplication.shared.windows.first?.rootViewController as?
         LGSideMenuController)?.delegate = self
        
        if(APIManager.isConnectedToInternet) {
            downloadData()
            self.verifyUserLogged {
                self.checkUserLogged()
                self.verificaBoleto()
            }
        }
        else{
            viewCarrossel.isHidden = true
            alturaLista.constant = 190
            self.showAlert(title: "Aviso", message: "Você não está conectado à internet.", okBlock: nil, cancelBlock: nil)
            self.imgs = [CellHome(id: 4, img: "health_insurance")]
            self.collection.reloadData()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        setupNavigation(disappear: true)
        (UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.isLeftViewSwipeGestureEnabled = false
    }
    
    
    func setup() {
        setupBack()
        setupBannersCollection()
        
        self.bannersPageControl.numberOfPages = 0
        
        self.collection.translatesAutoresizingMaskIntoConstraints = false
        self.collection.heightAnchor.constraint(equalToConstant: CGFloat(800)).isActive = true
    }
    
    func setupNavigation(disappear: Bool) {
        
        if viewModel.isUserLogged {
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                image: UIImage(named: "ic-notification"),
                style: .plain,
                target: self,
                action: #selector(didTapNotifications))
        } else {
            navigationItem.rightBarButtonItem = .none
        }
        
        if disappear {
            if #available(iOS 15.0, *) {
                let appearance = UINavigationBarAppearance()
                appearance.configureWithOpaqueBackground()
                appearance.backgroundColor = Colors.MAIN_COLOR
                appearance.titleTextAttributes = [NSAttributedStringKey.foregroundColor: UIColor.white]
                navigationController?.navigationBar.standardAppearance = appearance
                navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
            } else {
                self.navigationController?.navigationBar.setBackgroundImage(nil, for: .default)
                self.navigationController?.navigationBar.isTranslucent = false
                self.navigationController?.navigationBar.barTintColor = Colors.MAIN_COLOR
                self.navigationController?.navigationBar.titleTextAttributes = [NSAttributedStringKey.foregroundColor: UIColor.white]
            }
            
        } else {
            // user informations
            self.userInfosLabel.text = self.viewModel.getUserInfos()
            
            // backgoround navigation
            let image = UIImage(named:"header_home")!
            
            if #available(iOS 15.0, *) {
                let appearance = UINavigationBarAppearance()
                appearance.configureWithTransparentBackground()
                appearance.backgroundImage = image
                navigationController?.navigationBar.standardAppearance = appearance
                navigationController?.navigationBar.scrollEdgeAppearance = navigationController?.navigationBar.standardAppearance
            } else {
                self.navigationController?.navigationBar.setBackgroundImage(image.resizableImage(withCapInsets: UIEdgeInsetsMake(0, 0, 0, 0), resizingMode: .stretch), for: .default)
            }
            
            // sidemenu icon
            let sidemenuBtn: UIButton = UIButton(type: .custom)
            sidemenuBtn.setImage(UIImage(named: "ic_menu_hamburguer")!, for: .normal)
            sidemenuBtn.addTarget(self, action: #selector(self.didtapSide), for: .touchUpInside)
            sidemenuBtn.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
            let sideMenuBarBtn = UIBarButtonItem(customView: sidemenuBtn)

            self.navigationItem.setLeftBarButtonItems([sideMenuBarBtn], animated: false)
        }
    
    }
    
    func checkUserLogged() {
        guard viewModel.isUserLogged else { return }
        viewModel.checkUserLogged { (isLogged, message, update, optional) in
            self.forceUpdate = update
            self.optionalUpdate = optional
            if isLogged { return }
            self.showLogoffUserModal(message: message)
        } errorBlock: { errorMsg in
            self.showErrorAlert(message: errorMsg)
        }
    }
    
    @objc func didtapSide() {
        (UIApplication.shared.windows.first?.rootViewController as? LGSideMenuController)?.showLeftView()
    }
    
    func setupBannersCollection() {
        self.bannersCollectionView.delegate = self
        self.bannersCollectionView.dataSource = self
        
        self.bannersCollectionView.registerNib(named: BANNER_CELL_IDENTIFIER)
        
        collection.delegate = self
        collection.dataSource = self
        self.collection.registerNib(named: "HomeCell")
    }
    
    
    func downloadData() {
        self.loaderBanners.startAnimating()
        self.viewModel.fetchBanners(success: {
            self.loaderBanners.stopAnimating()
            self.bannersPageControl.numberOfPages = self.viewModel.getNumberOfBanners()
            self.bannersCollectionView.reloadData()
            self.startCarousel()
        }) { (msg) in
            self.loaderBanners.stopAnimating()
            self.showErrorAlert(message: msg)
        }
    }
    
    @objc func didTapMedicalGuide() {
        self.navigationController?.pushViewController(MedicalGuideViewController(), animated: true)
    }
    
    @objc func didTapOwnNetwork() {
        self.navigationController?.pushViewController(OwnNetworkViewController(), animated: true)
    }
    
    @objc func didTapFavorites() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(FavoritesViewController(), animated: true)
        }
    }
    
    @objc func didTapHealthInsurance() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(HealthInsuranceViewController(), animated: true)
        }
    }
    
    @objc func didTapBarCode() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(barcodeVC(), animated: true)
        }
    }
    
    @objc func didTapCoparticipacao() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(pesquiserCoop(), animated: true)
        }
    }
    
    @objc func didTapExtrato() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(filtroValoresCopVC(), animated: true)
        }
    }
    
    @objc func didTapIR() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(ListIRVC(), animated: true)
        }
    }
    
    @objc func didTapAutorizador() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(AutorizadorVC(), animated: true)
        }
    }
    
    @objc func didTapCentral() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(CentralAtendimentoVC(), animated: true)
        }
    }
    
    @objc func didTapToken() {
        self.verifyUserLoggedAlert {
            self.navigationController?.pushViewController(TokenVC(), animated: true)
        }
    }
    
    func startCarousel() {
        if (!carouselStarted) {
            carouselStarted = true
            Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { (_) in
                self.goToNext()
            }
        }
    }
    
    func goToNext() {
        let nextIndex = self.bannersPageControl.currentPage + 1
        
        if nextIndex >= self.viewModel.getNumberOfBanners() {
            self.bannersCollectionView.scrollToItem(at: IndexPath(item: 0, section: 0), at: .left, animated: true)
        } else {
            self.bannersCollectionView.scrollToItem(at: IndexPath(item: nextIndex, section: 0), at: .left, animated: true)
        }
    }
    
    func showLogoffUserModal(message: String?) {
        let alert = UIAlertController(title: "Sessão expirada", message: message ?? "Você precisa fazer login novamente.", preferredStyle: .alert)
        
        let ok = UIAlertAction(title: "Ok", style: .default) { (action) in
            alert.dismiss(animated: true)
            self.viewModel.makeLogoff()
        }
        
        alert.addAction(ok)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    @objc private func didTapNotifications() {
        navigationController?.pushViewController(NotificationsViewController(), animated: true)
    }
    
}

extension HomeViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == self.collection{
            let flowayout = collectionViewLayout as? UICollectionViewFlowLayout
            let space: CGFloat = (flowayout?.minimumInteritemSpacing ?? 0.0) + (flowayout?.sectionInset.left ?? 0.0) + (flowayout?.sectionInset.right ?? 0.0)
            let size:CGFloat = (collection.frame.size.width - space) / 2.0
            return CGSize(width: size, height: size)
        }
        return CGSize(width: UIScreen.main.bounds.size.width, height: self.bannersCollectionView.bounds.size.height)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.collection{
            return self.imgs.count
        }
        return self.viewModel.getNumberOfBanners()
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == self.collection{
            if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeCell", for: indexPath) as? HomeCell{
                cell.img.image = UIImage(named: self.imgs[indexPath.row].imagem ?? "")
                return cell
            }

            return UICollectionViewCell()
        }
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BANNER_CELL_IDENTIFIER, for: indexPath) as! BannerCollectionViewCell
        cell.setup(banner: self.viewModel.getBanner(atIndex: indexPath.row))
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if collectionView != self.collection{
            self.bannersPageControl.currentPage = indexPath.item
        }
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == self.collection{
            let id = self.imgs[indexPath.row].id
            
            if self.forceUpdate{
                if id == 4{
                    self.didTapHealthInsurance()
                }
                else{
                    APIManager.openUpdateAppModal(message: nil)
                }
                return
            }
            
            switch id{
            case 1:
                self.didTapMedicalGuide()
                break
            case 2:
                self.didTapOwnNetwork()
                break
            case 3:
                self.didTapFavorites()
                break
            case 4:
                self.didTapHealthInsurance()
                break
            case 5:
                self.didTapBarCode()
                break
            case 6:
                self.didTapCoparticipacao()
                break
            case 7:
                self.didTapExtrato()
                break
            case 8:
                self.didTapIR()
                break
            case 9:
                self.didTapAutorizador()
                break
            case 10:
                self.didTapCentral()
                break
            case 11:
                self.didTapToken()
                break
            default:
                break
            }
            
        }
        else{
            if let urlString = self.viewModel.getBanner(atIndex: indexPath.row).url, let url = URL(string: urlString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
    }

}

extension HomeViewController: LGSideMenuDelegate {
    func didTransformRootView(sideMenuController: LGSideMenuController, percentage: CGFloat) {
        //protocol
    }
    
    func didTransformLeftView(sideMenuController: LGSideMenuController, percentage: CGFloat) {
        //protocol
    }
    
    func didTransformRightView(sideMenuController: LGSideMenuController, percentage: CGFloat) {
        //protocol
    }
    
    func willShowLeftView(sideMenuController: LGSideMenuController) {
        if self.optionalUpdate{
                APIManager.openUpdateAppModal(message: nil)
        }
    }
//    func willHideLeftView(sideMenuController: LGSideMenuController) {
//        if self.optionalUpdate{
//                APIManager.openUpdateAppModal(message: nil)
//        }
//    }
}

