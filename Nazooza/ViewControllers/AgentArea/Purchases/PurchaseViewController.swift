//
//  PurchaseViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 24/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import SwiftyStoreKit
import FirebaseFirestore
import FirebaseAuth

protocol SuccessfulSubscriptionDelegate {
    func successfulSubscription();
}

class PurchaseViewController: UIViewController {

    let PRODUCT_ID = "nazooza_full_monthly_subscription"
    
    let SHARED_SECRET = "tO?DO"

    @IBOutlet weak var signUpLabel: UILabel!
    
    @IBOutlet weak var priceLabel: UILabel!
    
    @IBOutlet weak var restoreButton: UIBarButtonItem!
    
    @IBOutlet weak var detailsLabel: UILabel!

    
    @IBOutlet weak var smallDetails: UITextView!
    
    @IBOutlet weak var signUpButtonOutlet: ActualGradientButton!
    
    @IBAction func signUpClicked(_ sender: Any) {
        print("2124: Subscribed tapped")
        subscribeUser(){ successfullySubscribed in
            self.updateUserAsSubscribed()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpViews()
        retreiveProducts()
    }
    
    func setUpViews(){
        restoreButton.title = NSLocalizedString("restore", comment: "")
        signUpButtonOutlet.setTitle(NSLocalizedString("join", comment: ""), for: .normal)
        detailsLabel.text = NSLocalizedString("agent_subscription_details", comment: "")
        signUpLabel.text = NSLocalizedString("join_as_agent", comment: "")
        priceLabel.text = NSLocalizedString("price", comment: "")
    }
    
    @IBAction func restoreItemClicked(){
        print("2124: Restore clicked")
        checkSubscription()
    }
        // Can use for restore as well
    func checkSubscription(){
        print("2124: Fetch receipt (check subscription tapped")
        checkWithAppleIfValidSubsciption(){validSubscription in
            print("2124: Callback for check subscription: Valid: \(validSubscription)")
            if(validSubscription){
                print("2124: User has valid subscription")
                self.updateUserAsSubscribed()
            }else{
                print("2124: User has no valid subscription")
                self.updateUserAsNotSubscribed()
            }
        }
    }
    
    func updateUserAsSubscribed(){
        // TODO update user as subscribed
        print("2124: updateUserAsSubscribed called")
        let db = Firestore.firestore()
        updateAgentSubscriptionInDb(db, (Auth.auth().currentUser?.phoneNumber)!, activeSubscription: true)
        dismiss(animated: true, completion: nil)
    }
        
    func updateUserAsNotSubscribed() {
        // TODO update user as NOT subscribed
        print("2124: updateUserAsNOTSubscribed called")
        let db = Firestore.firestore()
        updateAgentSubscriptionInDb(db, (Auth.auth().currentUser?.phoneNumber)!, activeSubscription: false)
    }
    
    func retreiveProducts(){
        self.LoadingStart()
        print("2124: Retrieve Products")
        SwiftyStoreKit.retrieveProductsInfo([PRODUCT_ID]) { result in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [unowned self] in
                self.LoadingStop()
            }
            if let product = result.retrievedProducts.first {
                let priceString = product.localizedPrice!
                print("2124: Product: \(product.localizedDescription), price: \(priceString)")
                var textToDisplay = "A purchase of \(priceString) will be applied to your iTunes account at confirmation of purchase, and subscription automatically renews monthly, unless canceled within 24-hours before the end of the current period. Account will be charged for renewal within 24 hours prior to the end of the current period. You can cancel anytime with your iTunes account settings.\nPrivacy policy, Terms and conditions"
                self.smallDetails.text = textToDisplay
                self.setupSmallDetails(textToDisplay)
                self.priceLabel.text = "\(priceString) \(NSLocalizedString("per_month", comment: ""))"
            }
            else if let invalidProductId = result.invalidProductIDs.first {
                print("2124: Invalid product identifier: \(invalidProductId)")
            }
            else {
                print("2124: Error: \(result.error)")
            }
        }
    }

    private func setupSmallDetails(_ textToDisplay: String) {
        let range = (textToDisplay as NSString).range(of: "Privacy policy, Terms and conditions")
        let attr = NSMutableAttributedString(attributedString: smallDetails.attributedText ?? NSAttributedString())
        attr.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor.orange, range: range )
        self.smallDetails.attributedText = attr
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.textTapped(recognizer:)))
        tap.delegate = self
        smallDetails.isUserInteractionEnabled = true
        smallDetails.addGestureRecognizer(tap)
    }
    
    func restorePurchases(){
        //        This section shows how to restore completed transactions with the restorePurchases method instead. When successful, the method returns all non-consumable purchases, as well as all auto-renewable subscription purchases, regardless of whether they are expired or not.
            
            SwiftyStoreKit.restorePurchases(atomically: true) { results in
                if results.restoreFailedPurchases.count > 0 {
                    print("2124: Restore Failed: \(results.restoreFailedPurchases)")
                }
                else if results.restoredPurchases.count > 0 {
                    print("2124: Restore Success: Purchases count: \(results.restoredPurchases.count)")
                    print("2124: Restore Success: Purchases count: \(results.restoredPurchases.last)")
                    print("2124: Restore Success: \(results.restoredPurchases)")
                }
                else {
                    print("2124: Nothing to Restore")
                }
            }
    }
    
  
}

extension PurchaseViewController: UIGestureRecognizerDelegate {
    @objc func textTapped(recognizer:UITapGestureRecognizer) {
        let textView: UITextView = recognizer.view as! UITextView
        
        // Location of the tap in text-container coordinates
        let layoutManager = textView.layoutManager
        var location:CGPoint = recognizer.location(in: textView)
        
        location.x -= textView.textContainerInset.left
        location.y -= textView.textContainerInset.top
        
        let characterIndex = layoutManager.characterIndex(for: location, in: textView.textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
        
        let targetRange = (textView.attributedText.string as NSString).range(of: "Privacy policy, Terms and conditions")
        
        let lowerIndex = targetRange.location
        let upperIndex = targetRange.location + targetRange.length
       
        if lowerIndex <= characterIndex && characterIndex <= upperIndex  {
            print("Exist")
            let vc = TermsAndConditionVC()
            self.navigationController?.present(vc, animated: true)
        } else {
            print("Not Exist")
        }
    }
}

import WebKit

class WebViewController: UIViewController {
    var url: URL
    var webView = WKWebView()
    
    init(url: URL) {
        self.url = url
        super.init(nibName: nil, bundle: nil)
        self.view.backgroundColor = .systemBackground
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setupWebView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
//        let button = UIBarButtonItem(barButtonSystemItem: .close, target: self, action: #selector(dismissVC(_:)))
//        self.navigationItem.rightBarButtonItem = button
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        dismiss(animated: true)
    }
    
//    @objc func dismissVC(_ sender: Any) {
//        self.dismiss(animated: true)
//    }
    
    func setupWebView() {
        self.view.addSubview(webView)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 50).isActive = true
        webView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor).isActive = true
        webView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor).isActive = true
        webView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
}

class TermsAndConditionVC: UIViewController {
    var webView = WKWebView()
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setupWebView()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        dismiss(animated: true)
    }
    
    func setupWebView() {
        self.view.addSubview(webView)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 50).isActive = true
        webView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor).isActive = true
        webView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor).isActive = true
        webView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true

        if let url = Bundle.main.url(forResource: "Terms&Condition", withExtension: "docx") {
            let request = URLRequest(url: url)
            webView.load(request)
        } else {
            print("Url not found")
        }
    }

}



