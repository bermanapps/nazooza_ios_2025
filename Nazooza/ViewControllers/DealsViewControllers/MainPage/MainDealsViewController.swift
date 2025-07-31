//
//  MainDealsViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseFirestore
import ImageSlideshow
import FirebaseAuth

class MainDealsViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UISearchBarDelegate, ImageSlideshowDelegate {
    
    var totalProfits = ""
    var totalDeals = 0
    var db = Firestore.firestore()
    var lastDealNumberOfDownloadedDeals = 0
    @IBOutlet weak var searchButtonImageView: UIImageView!
    @IBOutlet weak var dealsTableView: UITableView!
    @IBOutlet weak var searchBarView: UISearchBar!
    
    var agentsArray = [Agent]()
    var dealsArray = [Deal]()
    var dealsArrayToDisplay = [Deal]()
    var typingTimer: Timer?
    

    var profitsCollected = false
    var agentsCollected = false
    var dealsCollected = false
    var stringLinkToShareApp = NSLocalizedString("app_share", comment: "")

    @IBAction func shareAppButtonPressed(_ sender: Any) {
        print("2124: Share app presed")
        
        let content = """
 Nazooza

\(stringLinkToShareApp)

To download on iPhone:
https://apps.apple.com/us/app/נזוזה-nazooza/id1525267975

To download on Android:
https://play.google.com/store/apps/details?id=il.co.nazooza
"""
        
        let shareAll = [content] as [Any]
        let activityViewController = UIActivityViewController(activityItems: shareAll, applicationActivities: nil)
        activityViewController.popoverPresentationController?.sourceView = self.view
        self.present(activityViewController, animated: true, completion: nil)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
       // fakeCrash()
        
        searchBarView.isHidden = true
        self.searchBarView.delegate = self
        self.searchBarView.showsCancelButton = true

        let singleTap = UITapGestureRecognizer(target: self, action: #selector(searchTapped))
        searchButtonImageView.isUserInteractionEnabled = true
        searchButtonImageView.addGestureRecognizer(singleTap)
 
        print("2124 lastDealNumberOfDownloadedDeals \(lastDealNumberOfDownloadedDeals)")
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(self, action: #selector(refreshTableView), for: .valueChanged)
        // this is the replacement of implementing: "collectionView.addSubview(refreshControl)"
        dealsTableView.refreshControl = refreshControl
        dealsTableView.separatorStyle = .none
        dealsTableView.backgroundView = UIImageView(image: UIImage(named: "background_cloud.png"))
        // careful here...
        if(dealsArrayToDisplay.count<5){
            print("2124: Displaying less than 5, loading more")
            getNextBunchOfDeals(lastDealNumberOfDownloadedDeals)
        }
    }
    
    func fakeCrash(){
        // Do any additional setup after loading the view, typically from a nib.
//            let button = UIButton(type: .roundedRect)
//            button.frame = CGRect(x: 20, y: 50, width: 100, height: 30)
//            button.setTitle("Crash", for: [])
//            button.addTarget(self, action: #selector(self.crashButtonTapped(_:)), for: .touchUpInside)
//            view.addSubview(button)
    }
    
    @IBAction func crashButtonTapped(_ sender: AnyObject) {
       }

    @objc func refreshTableView(refreshControl: UIRefreshControl) {
        print("2124: Refresh view")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7, execute: {
            self.openLoadDealsViewController()
        })
        refreshControl.endRefreshing()
    }

    //Search Bar Methods
    @objc func searchTapped() {
        print("Search Clicked")
        searchBarView.isHidden = false
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        print("2124: searchBarCancelButtonClicked")
        searchBarView.isHidden = true
        searchBarView.endEditing(true)
        searchBar.text = nil
        
        dealsArrayToDisplay.removeAll()
        dealsArrayToDisplay.append(contentsOf: dealsArray)
        self.dealsTableView.reloadData()
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        print("2124: searchText: \(searchText)")
        dealsArrayToDisplay.removeAll()
        for deal in dealsArray{
            if(deal.freeText!.contains(searchText)){
                dealsArrayToDisplay.append(deal)
            }
        }
        if searchText == "" {
            dealsArrayToDisplay.removeAll()
            dealsArrayToDisplay.append(contentsOf: dealsArray)
            self.dealsTableView.reloadData()
        }
        typingTimer?.invalidate()
            
            typingTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { [weak self] _ in
                if self?.dealsArrayToDisplay.isEmpty == true {
                    let alert = UIAlertController(title: "No Results oops...", message: "You probably filtered too much. Please clear filters and try again.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
                    self?.present(alert, animated: true, completion: nil)
                }
            }
        self.dealsTableView.reloadData()
    }
    

    func attemptReload() {
        if(self.profitsCollected && self.agentsCollected && self.dealsCollected){
            self.dealsTableView.reloadData()
        }
    }

    //Action
    @objc func dealTextToShare(sender:UIButton) {
        print("Share button Clicked")
        let positionInDealsList = sender.tag-1
        let currentDeal = dealsArrayToDisplay[positionInDealsList]
        //\(currentDeal.country ?? "")
        let dealTextToShare = """
\(currentDeal.freeText ?? "")
        
Nazooza
        
For secret deals and holiday on your phone,Download the Nazooza app
        
To download on iPhone:
\(Constants.IOS_URL)
        
To download on Android:
\(Constants.ANDROID_URL)
"""
        if let imageUrlStrings = currentDeal.picturesUrls, let firstImageUrlString = imageUrlStrings.first, let imageUrl = URL(string: firstImageUrlString) {
               downloadImage(from: imageUrl) { image in
                   DispatchQueue.main.async {
                       let shareItems: [Any] = [dealTextToShare, image ?? UIImage(named: "compass_image 1")!]
                       let activityViewController = UIActivityViewController(activityItems: shareItems, applicationActivities: nil)
                       activityViewController.popoverPresentationController?.sourceView = self.view
                       self.present(activityViewController, animated: true, completion: nil)
                   }
               }
           } else {
               let image = UIImage(named: "compass_image 1")
               let shareItems: [Any] = [dealTextToShare, image as Any]
               let activityViewController = UIActivityViewController(activityItems: shareItems, applicationActivities: nil)
               activityViewController.popoverPresentationController?.sourceView = self.view
               present(activityViewController, animated: true, completion: nil)
           }
    }

    func downloadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data, error == nil {
                completion(UIImage(data: data))
            } else {
                completion(nil)
            }
        }.resume()
    }
    
    @objc
    func readMoreTapped(sender:UIButton) {
        print("2124: Sender tag: \(sender.tag)")
        let positionInDealsList = sender.tag-1
        let currentDeal = dealsArrayToDisplay[positionInDealsList]
        
        if let currentAgent = agentsArray.first(where: {$0.agentNumber == currentDeal.agentNumber}) {
            let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let dealViewController = storyBoard.instantiateViewController(withIdentifier: "DealViewController") as! DealViewController
            
            dealViewController.currentAgent = currentAgent
            dealViewController.currentDeal = currentDeal
            self.present(dealViewController, animated: true, completion: nil)
        }
    }
    
    @objc func backgroundTapped(_ sender: UITapGestureRecognizer? = nil) {
        print("2124: Background tapped")
        print("2124: Sender tag: \(sender?.view?.tag ?? 0)")
        if(sender?.view?.tag == nil){
            return
        }
        let positionInDealsList = (sender?.view!.tag)! - 1
        let currentDeal = dealsArrayToDisplay[positionInDealsList]
        if let currentAgent = agentsArray.first(where: { ($0.agentNumber ?? 0) == (currentDeal.agentNumber ?? 0) }) {
            let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let dealViewController = storyBoard.instantiateViewController(withIdentifier: "DealViewController") as! DealViewController
            dealViewController.currentAgent = currentAgent
            dealViewController.currentDeal = currentDeal
            self.present(dealViewController, animated: true, completion: nil)
        }
    }

    // TABLE VIEW METHODS
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1 + dealsArrayToDisplay.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(indexPath.row==0) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "NazoozaTitleCell", for: indexPath) as! NazoozaTitleCell
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            cell.titleLabelLeft.text = NSLocalizedString("nazooza_app_text_short", comment: "")
            cell.titleLabelRight.text = NSLocalizedString("nazooza_app_text_short", comment: "")
            cell.configureCell()
            return cell
        } else {
            let positionInDealsList = indexPath.row-1
            let cell = tableView.dequeueReusableCell(withIdentifier: "DealTableViewCell", for: indexPath) as! DealTableViewCell
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            let currentDeal = dealsArrayToDisplay[positionInDealsList]
            if let currentAgent = agentsArray.first(where: {$0.agentNumber == currentDeal.agentNumber}) {
                cell.configureCell(currentDeal, currentAgent)
            }
            cell.shareButton.tag = indexPath.row
            cell.shareButton.addTarget(self, action: #selector(dealTextToShare), for: .touchUpInside)
            cell.dealBackgroundView.tag = indexPath.row
            cell.readMoreButton.tag = indexPath.row
            cell.readMoreButton.addTarget(self, action: #selector(readMoreTapped), for: .touchUpInside)
            let tap = UITapGestureRecognizer(target: self, action: #selector(self.backgroundTapped(_:)))
            cell.dealBackgroundView.addGestureRecognizer(tap)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            tabBarController?.selectedIndex = 4
        }
    }

    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if let lastVisibleIndexPath = tableView.indexPathsForVisibleRows?.last {
            if indexPath == lastVisibleIndexPath && indexPath.row == dealsArrayToDisplay.count {
                    print("2124: At bottom of table view.")
                print("2124: lastDealNumberOfDownloadedDeals: \(lastDealNumberOfDownloadedDeals)")
                getNextBunchOfDeals(lastDealNumberOfDownloadedDeals)
            }
        }
    }

    func getNextBunchOfDeals(_ lastDealNumber: Int){
        print("2124: getNextBunchOfDeals. Last deal number: \(lastDealNumber)")
        fetchNextBunchOfDeals(db: db, lastDealNumber, callback: { (dealsArray: [Deal]) -> Void in
            print("2124: callback deals count: \(dealsArray.count)")
            if(dealsArray.count == 0){
                return
            }
            self.lastDealNumberOfDownloadedDeals = dealsArray.last?.dealNumberInt() as! Int
            print("2124: lastDealNumberOfDownloadedDeals: \(self.lastDealNumberOfDownloadedDeals)")
            let filteredDealsList: [Deal] = filterDeals(dealsArray)
            if(dealsArray.count != 0) {
                self.dealsArrayToDisplay.append(contentsOf: filteredDealsList)
                self.dealsArray.append(contentsOf: filteredDealsList)
                self.dealsTableView.reloadData()
            }
        })
    }
    
    @IBAction func menuAction(_ sender: Any) {
        showSideMenu()
    }
    
}



extension ViewController: ImageSlideshowDelegate {
    func imageSlideshow(_ imageSlideshow: ImageSlideshow, didChangeCurrentPageTo page: Int) {
        print("current page:", page)
    }
}


import SideMenu

extension MainDealsViewController: SideMenuListVCDelegate {
    var isRTL: Bool {
        if UIView.userInterfaceLayoutDirection(
            for: self.view.semanticContentAttribute) == .rightToLeft {
            return true
        } else {
            return false
        }
    }
    
    func showSideMenu() {
        if let vc = self.storyboard?.instantiateViewController(withIdentifier: "SideMenuListVC") as? SideMenuListVC {
            vc.delegate = self
            let menu = SideMenuNavigationController(rootViewController: vc)
            menu.presentationStyle = .menuSlideIn
            menu.menuWidth = view.frame.width
                menu.leftSide = true
                menu.statusBarEndAlpha = 0 // Hide status bar
                menu.presentationStyle.presentingEndAlpha = 0.5
            present(menu, animated: true, completion: nil)
        }

    }
        
    
    func didSelect(option: MenuOption) {
        print(option)
        
        var url: URL?
        switch option {
        case .terms:
            let fileName = NSLocalizedString("full_terms_conditions_user", comment: "")
            url = Bundle.main.url(forResource: fileName, withExtension: "pdf")
        case .about:
            if isRTL {
                url = Bundle.main.url(forResource: "about_us_hebrew", withExtension: "pdf")
            } else {
                url = Bundle.main.url(forResource: "about_us", withExtension: "pdf")
            }
        case .home:
            print("Do nothing")
        case .filterDeal:
            tabBarController?.selectedIndex = 1
        case .phoneNotification:
            tabBarController?.selectedIndex = 3
        case .joinAsAgent:
            tabBarController?.selectedIndex = 4
        case .changeDepartureCountry:
            tabBarController?.selectedIndex = 2
        }
        
        guard let url = url else { return }
        let vc = WebViewController(url: url)
       // let nav = UINavigationController(rootViewController: vc)
        self.present(vc, animated: true)
    }
}

enum MenuOption: CaseIterable {
    case home
    case filterDeal
    case phoneNotification
    case joinAsAgent
    case changeDepartureCountry
    case about
    case terms
   
    var title: String {
        switch self {
        case .home:
            return "menu_home"
        case .filterDeal:
            return "Filter deal"
        case .phoneNotification:
            return "Phone Notification"
        case .joinAsAgent:
            return "Join As Agent"
        case .changeDepartureCountry:
            return "Change Departure Country"
        case .about:
            return "about_us"
        case .terms:
            return "terms_conditions"
        }
    }
}

protocol SideMenuListVCDelegate: AnyObject {
    func didSelect(option: MenuOption)
}

class SideMenuListVC: UIViewController {
    var delegate: SideMenuListVCDelegate?
    private var gradientLayer: CAGradientLayer?

    lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.backgroundColor = UIColor.systemBackground
        tableView.bounces = false
        return tableView
    }()
   
 
    override func loadView() {
        super.loadView()
        setupTableView()
        setImageView()
        self.view.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        self.navigationController?.isNavigationBarHidden = true
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        dismiss(animated: true)
    }
    
    private func setupTableView() {
        self.view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor).isActive = true
     //   tableView.topAnchor.constraint(equalTo: self.view.topAnchor).isActive = true
        tableView.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 250).isActive = true
        tableView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -UIScreen.main.bounds.width*0.350).isActive = true
        tableView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true
    }
    
    
//    private func setImageView(){
//        let imageView = UIView()
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        let pink = UIColor(named: "#D4376B")
//        let yellow = UIColor(named: "#DB7834")
//        // Create gradient layer
//        let gradientLayer = CAGradientLayer()
//        gradientLayer.colors = [
//            UIColor(red: 0xDB / 255.0, green: 0x78 / 255.0, blue: 0x34 / 255.0, alpha: 1.0).cgColor,
//            UIColor(red: 0xD4 / 255.0, green: 0x37 / 255.0, blue: 0x6B / 255.0, alpha: 1.0).cgColor
//        ]
//        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.0)
//        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
//        gradientLayer.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width * 0.65, height: 250)
//        imageView.layer.addSublayer(gradientLayer)
//
//        view.addSubview(imageView)
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
//            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
//            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -UIScreen.main.bounds.width * 0.35),
//            imageView.heightAnchor.constraint(equalToConstant: 250)
//        ])
//    }
    
    private func setImageView() {
        // Create the UIView
        let imageView = UIView()
        imageView.translatesAutoresizingMaskIntoConstraints = false

        // Create gradient layer
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor(red: 0xDB / 255.0, green: 0x78 / 255.0, blue: 0x34 / 255.0, alpha: 1.0).cgColor,
            UIColor(red: 0xD4 / 255.0, green: 0x37 / 255.0, blue: 0x6B / 255.0, alpha: 1.0).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
        gradientLayer.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width * 0.65, height: 250)
        imageView.layer.insertSublayer(gradientLayer, at: 0)

        // Add the UIView to the main view
        view.addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -UIScreen.main.bounds.width * 0.35),
            imageView.heightAnchor.constraint(equalToConstant: 250)
        ])

        // Create the UIImageView
        let logoImageView = UIImageView()
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.image = UIImage(named: "nazooza_logo_white")
        logoImageView.contentMode = .scaleAspectFill

        // Create the UILabel
        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = "Deals app"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 29)
        titleLabel.textColor = .white

        let subtitleLabel = UILabel()
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        subtitleLabel.text = "Connecting between thousands of agents and customers every day"
        subtitleLabel.font = UIFont.systemFont(ofSize: 15)
        subtitleLabel.textColor = .white
        subtitleLabel.numberOfLines = 0
        //subtitleLabel.textAlignment = .center

        // Add the UIImageView and UILabel to the UIView
        imageView.addSubview(logoImageView)
        imageView.addSubview(titleLabel)
        imageView.addSubview(subtitleLabel)

        // Set up constraints for UIImageView
        NSLayoutConstraint.activate([
           // logoImageView.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            logoImageView.topAnchor.constraint(equalTo: imageView.topAnchor, constant: 65),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 35),
            logoImageView.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 40)
        ])

        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 10),
       //     titleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 10)
            titleLabel.bottomAnchor.constraint(equalTo: subtitleLabel.topAnchor, constant: -10)
        ])
        // Set up constraints for UILabels
        NSLayoutConstraint.activate([
           // titleLabel.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            
           // subtitleLabel.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            subtitleLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 10),
           // subtitleLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 5),
            subtitleLabel.bottomAnchor.constraint(equalTo: imageView.bottomAnchor, constant: -20),
             //subtitleLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor, constant: 10),
            subtitleLabel.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -10),
            
            
           
        ])
    }

    
    func moveIn() {
        self.view.backgroundColor = UIColor.clear
        self.view.frame = UIScreen.main.bounds
       
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
            self.view.frame.origin = CGPoint(x: UIScreen.main.bounds.width * -1, y: 0)
       
        UIView.animate(withDuration: 0.2, animations: {
            self.view.frame = UIScreen.main.bounds
        }) { _ in
            self.view.backgroundColor = UIColor(white: 0, alpha: 0.3)
        }
    }
    // MARK: - Adding gradient layer in bg
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer?.frame = self.view.bounds
    }
}

extension SideMenuListVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let user = Auth.auth().currentUser, user.isAnonymous == false {
            return MenuOption.allCases.count
        } else {
            return MenuOption.allCases.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = MenuListCell(style: .default, reuseIdentifier: MenuListCell.identifier)
        let option = MenuOption.allCases[indexPath.row]
        cell.config(type: option)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            let option = MenuOption.allCases[indexPath.row]
            self.dismiss(animated: true) {
                self.delegate?.didSelect(option: option)
            }
    }
    
}

class MenuListCell: UITableViewCell {
    static let identifier = "MenuListCell"
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 16.0).isActive = true
        titleLabel.topAnchor.constraint(equalTo: self.topAnchor).isActive = true
        titleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor).isActive = true
        titleLabel.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func config(type: MenuOption) {
        titleLabel.text = NSLocalizedString(type.title, comment: "")
    }
    
}
