//
//  DealViewCellViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 24/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import INSPhotoGallery
import AlamofireImage
import FirebaseFirestore

class DealViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    
    var currentAgent: Agent!
    var currentDeal: Deal!
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var countryCityLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var firstLineLabel: UILabel!
    @IBOutlet weak var agentImageLogo: UIImageView!
    @IBOutlet weak var agentNameLabel: UILabel!
    @IBOutlet weak var star1: UIImageView!
    @IBOutlet weak var star2: UIImageView!
    @IBOutlet weak var star3: UIImageView!
    @IBOutlet weak var star4: UIImageView!
    @IBOutlet weak var star5: UIImageView!
    @IBOutlet weak var totalDealsInterestLabel: UILabel!
    @IBOutlet weak var dealDateLabel: UILabel!
    @IBOutlet weak var pictureCollectionView: UICollectionView!
    @IBOutlet weak var freeTextLabel: UILabel!
    @IBOutlet weak var monthsLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var callButton: UIButton!
    @IBOutlet weak var subView: UIView!
    @IBOutlet weak var numberOfInterestThisDealLabel: UILabel!
    @IBOutlet weak var cornerStrip: UIImageView!
    
    @IBOutlet weak var dealNumberLabel: UILabel!
    
    @IBOutlet weak var picturesCollectionViewHeight: NSLayoutConstraint!
    
    @IBOutlet weak var bubblesCollectionView: UICollectionView!
    
    @IBOutlet weak var bubblesCollectionViewHeight: NSLayoutConstraint!
    
    var bubblesListToDisplay: [String] = []
    
    lazy var photos: [INSPhotoViewable] = {
        
        var arrayOfPhotos: [INSPhotoViewable] = []
        
        for url in currentDeal.picturesUrls! {
            if(!url.isEmpty){
                arrayOfPhotos.append(INSPhoto(imageURL: URL(string: url ), thumbnailImageURL: URL(string: url)))
            } else {
                
            }
        }
        
        return arrayOfPhotos
    }()
    
    
    @IBAction func whatsAppPressed(_ sender: Any) {
        
        let phoneNumber = "\(currentDeal.phoneNumber ?? "0")"
        
        print("2124: Whas app pressed: Phone: \(phoneNumber)")
        
        let text = NSLocalizedString("whatsapp_more_info", comment: "")
        let urlWhats = "whatsapp://send?phone=\(phoneNumber)&text=\(text)"
        if let urlString = urlWhats.addingPercentEncoding(withAllowedCharacters: CharacterSet.urlQueryAllowed){
            if let whatsappURL = URL(string: urlString) {
                if UIApplication.shared.canOpenURL(whatsappURL){
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(whatsappURL, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(whatsappURL)
                    }
                }
                else {
                    print("Install Whatsapp")
                }
            }
        }
        
        
        
    }
    
    
    
    @IBAction func shareDeal(_ sender: Any) {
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
    
//    @objc func dealTextToShare(sender:UIButton) {
//        print("Share button Clicked")
//        let positionInDealsList = sender.tag-1
//        let currentDeal = dealsArrayToDisplay[positionInDealsList]
//        let dealTextToShare = """
//\(currentDeal.country ?? "")
//\(currentDeal.freeText ?? "")
//        
//Nazooza
//        
//For secret deals and holiday on your phone,Download the Nazooza app
//        
//To download on iPhone:
//\(Constants.IOS_URL)
//        
//To download on Android:
//\(Constants.ANDROID_URL)
//"""
//    }

    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("2124: Current deal number: \(currentDeal!.dealNumber!)")
        
        print("2124: Current agent name: \(currentAgent!.companyName ?? "Default")")
        
        pictureCollectionView.delegate = self
        pictureCollectionView.dataSource = self
        
        bubblesCollectionView.delegate = self
        bubblesCollectionView.dataSource = self
        
        setUpViews()
        
        setUpBubbles()
        
        setUpStrip()
        
        // Do any additional setup after loading the view.
    }
    
    func setUpStrip(){
        
        print("2124: Langugage code: \(Locale.current.languageCode)")
        
        if #available(iOS 9.0, *) {
            if UIView.userInterfaceLayoutDirection(
                for: scrollView.semanticContentAttribute) == .rightToLeft {
                
                //                print("2124: In right to left")
                // The view is shown in right-to-left mode right now.
                cornerStrip.image = UIImage(named: "strip_hebrew")
                
            }
        } else {
            // Use the previous technique
            if UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft {
                
                // The app is in right-to-left mode
                //                    print("2124: (Old method In right to left")
                cornerStrip.image = UIImage(named: "strip_hebrew")
                
                
            }
        }
        
        // Hide strip
        cornerStrip.isHidden = true
    }
    
    func setUpBubbles(){
        
        var bubblesListDb: [String] = []
        
        
        bubblesListDb.append(contentsOf: currentDeal.meals ?? [])
        bubblesListDb.append(contentsOf: currentDeal.composition ?? [])
        bubblesListDb.append(contentsOf: currentDeal.dayOfWeek ?? [])
        bubblesListDb.append(contentsOf: currentDeal.waterAttraction ?? [])
        bubblesListDb.append(contentsOf: currentDeal.kosher ?? [])
        
        bubblesListDb.forEach { item in
            
            bubblesListToDisplay.append(displayWordCorrectlyFromDb(item))
        }
        
        bubblesListToDisplay.forEach{item in
            print("2124: Bubble item: \(item)")
        }
        
        
        //        print("2124: Content size bubbles: \(bubblesCollectionView.contentSize.height)")
        //        bubblesCollectionViewHeight.constant = bubblesCollectionView.contentSize.height
        
        bubblesCollectionView.reloadData()
        
        bubblesCollectionView.layoutIfNeeded()
        
        
        //        self.view.setNeedsLayout()
    }
    
    func viewDidAppear(){
        
        //                scrollView.updateContentView()
        
        //        let contentRect: CGRect = subView.subviews.reduce(into: .zero) { rect, view in
        //            rect = rect.union(view.frame)
        //        }
        //        subView.contentSize = contentRect.size
        
    }
    
    
    func setUpViews(){
        
        countryCityLabel.text = currentDeal.country! + " " + currentDeal.city!
        
        typeLabel.text = displayWordCorrectlyFromDb(currentDeal.type ?? "default")
        
        firstLineLabel.text = currentDeal?.firstLineOfDeal
        
        agentNameLabel.text = "\(currentAgent.companyName ?? "Default")"
        
        // agent logo rounded:
        
        agentImageLogo.layer.borderWidth = 0.5
        agentImageLogo.layer.masksToBounds = false
        agentImageLogo.layer.borderColor = UIColor.label.cgColor
        agentImageLogo.layer.cornerRadius = agentImageLogo.frame.height/2
        agentImageLogo.clipsToBounds = true
        
        
        if(currentAgent.logo != nil){
            
            let downloadURL = NSURL(string: currentAgent.logo! )!
            
            let placeholder = UIImage(named: "app_default-resize")
            let filter = AspectScaledToFillSizeFilter(size: agentImageLogo.frame.size)
            agentImageLogo.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
            
            //            agentLogoImage.af_setImage(withURL: downloadURL as URL)
            
        }
        
        
        
        setUpStarsView(currentAgent.agentRating ?? 4)
        
        dealNumberLabel.text = "\(NSLocalizedString("deal", comment: "")): \(currentDeal.dealNumber!.removePointZero())"
        
        //DATE
        let aDate = currentDeal.timestamp?.dateValue()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MMM-yyyy HH:mm"
        let formattedTimeZoneStr = formatter.string(from: aDate!)
        dealDateLabel.text = formattedTimeZoneStr
        
        //        let numberDealsUploaded = currentAgent.numberOfDealsUploaded
        
        
        let totalDealsInterest = "\(NSLocalizedString("total_deals", comment: "")): \(currentAgent.numberOfDealsUploaded!) \(NSLocalizedString("total_interests", comment: "")): \(currentAgent.numberOfInterests ?? 0) "
        
        totalDealsInterestLabel.text = totalDealsInterest
        
        
        freeTextLabel.text = currentDeal.freeText
        
        // hide collection view if no photos
        if(!currentDeal.dealHasPictures()){
            
            self.picturesCollectionViewHeight.constant = 0
            
            
        }
        
        let monthsString = getMonthsStringFromBoolArray(currentDeal.months!)
        
        let forMonthsString = NSLocalizedString("for_months", comment: "")
        
        monthsLabel.text = "\(forMonthsString) \(monthsString)"
        
        var currencyToDisplay = ""
        
        switch currentDeal.currency! {
            
        case "NIS": currencyToDisplay = NSLocalizedString("shekel_short_abv", comment: "")
        case "USD": currencyToDisplay = NSLocalizedString("dollar_short_abv", comment: "")
        case "EUR": currencyToDisplay = NSLocalizedString("euro_short_abv", comment: "")
        default: print("2124: default currency")
            
        }
        
        priceLabel.text = "\(NSLocalizedString("price_person_starts_from", comment: "")) \(Int(currentDeal.priceForCouple!)) \(currencyToDisplay)"
        callButton.setTitle(currentDeal.phoneNumber, for: .normal)
        numberOfInterestThisDealLabel.text = "\(NSLocalizedString("total_interests", comment: ""))\n (\(currentDeal.numberOfPhoneCalls ?? 0))"
        
        // Align text of button to start:
        if #available(iOS 9.0, *) {
            if UIView.userInterfaceLayoutDirection(
                for: scrollView.semanticContentAttribute) == .rightToLeft {
                
                callButton.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.left
                callButton.titleEdgeInsets = UIEdgeInsets(top: 0, left: 50, bottom: 0, right: 0)
                
            }else{
                callButton.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.right
                callButton.titleEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 50)
            }
            
        } else {
            // Use the previous technique
            if UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft {
                callButton.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.left
                callButton.titleEdgeInsets = UIEdgeInsets(top: 0, left: 50, bottom: 0, right: 0)
             }else{
                callButton.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.right
                callButton.titleEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 50)
            }
        }
        
        
        
        
    }
    //    price_person_starts_from
    
    
    
    
    func setUpStarsView(_ rating: Int){
        
        switch rating {
        case 0:
            star1.tintColor = UIColor.gray
            star2.tintColor = UIColor.gray
            star3.tintColor = UIColor.gray
            star4.tintColor = UIColor.gray
            star5.tintColor = UIColor.gray
        case 1:
            star1.tintColor = UIColor.systemOrange
            star2.tintColor = UIColor.gray
            star3.tintColor = UIColor.gray
            star4.tintColor = UIColor.gray
            star5.tintColor = UIColor.gray
        case 2:
            star1.tintColor = UIColor.systemOrange
            star2.tintColor = UIColor.systemOrange
            star3.tintColor = UIColor.gray
            star4.tintColor = UIColor.gray
            star5.tintColor = UIColor.gray
        case 3:
            star1.tintColor = UIColor.systemOrange
            star2.tintColor = UIColor.systemOrange
            star3.tintColor = UIColor.systemOrange
            star4.tintColor = UIColor.gray
            star5.tintColor = UIColor.gray
        case 4:
            star1.tintColor = UIColor.systemOrange
            star2.tintColor = UIColor.systemOrange
            star3.tintColor = UIColor.systemOrange
            star4.tintColor = UIColor.systemOrange
            star5.tintColor = UIColor.gray
        case 5:
            star1.tintColor = UIColor.systemOrange
            star2.tintColor = UIColor.systemOrange
            star3.tintColor = UIColor.systemOrange
            star4.tintColor = UIColor.systemOrange
            star5.tintColor = UIColor.systemOrange
        default:
            print("No rating")
        }
        
        
        
        
        
    }
    
    
    @IBAction func callButtonPressed(_ sender: Any) {
        
        print("2124: Call pressed: \(currentDeal.phoneNumber!)")
        
        let db = Firestore.firestore()
        
        incrementCurrentDealsInterests(db, currentDeal)
        
        addToTotalProfits(db, currentDeal.priceForCouple!)
        
        incrementAgentsTotalInterests(db, currentAgent.email ?? "default")
        let phoneNumberVariable = currentDeal.phoneNumber!
        
        let formattedNumber = phoneNumberVariable.components(separatedBy: NSCharacterSet.decimalDigits.inverted).joined(separator: "")
        
        if let url = NSURL(string: ("tel:" + (formattedNumber))) {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url as URL, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url as URL)
            }
        }
    }
    
    
  
    
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if(collectionView == pictureCollectionView){
            print("2124: Photos count \(photos.count) ")
            return photos.count
        }else if (collectionView == bubblesCollectionView){
            print("2124: Bubbles count \(bubblesListToDisplay.count) ")
            return bubblesListToDisplay.count
        } else{
            print("2124: Return zero! \(bubblesListToDisplay.count) ")
            return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if(collectionView == pictureCollectionView) {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DealPictureCollectionViewCell", for: indexPath) as! DealPictureCollectionViewCell
            cell.populateWithPhoto(photos[(indexPath as NSIndexPath).row])
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BubbleCollectionViewCell", for: indexPath) as! BubbleCollectionViewCell
            cell.bubbleLabel.text = bubblesListToDisplay[indexPath.row]
            cell.contentBubbleView.layer.cornerRadius = 20
            cell.contentBubbleView.backgroundColor = UIColor.colorBrightBlue()
            print("2124: Bubble collection view cellForItemAt")
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if(collectionView == pictureCollectionView){
            let cell = collectionView.cellForItem(at: indexPath) as! DealPictureCollectionViewCell
            let currentPhoto = photos[(indexPath as NSIndexPath).row]
            let galleryPreview = INSPhotosViewController(photos: photos, initialPhoto: currentPhoto, referenceView: cell)
            galleryPreview.referenceViewForPhotoWhenDismissingHandler = { [weak self] photo in
                if let index = self?.photos.firstIndex(where: {$0 === photo}) {
                    let indexPath = IndexPath(item: index, section: 0)
                    return collectionView.cellForItem(at: indexPath) as? DealPictureCollectionViewCell
                }
                return nil
            }
            present(galleryPreview, animated: true, completion: nil)
        }
    }
}
