//
//  DealTableViewCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 20/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import ImageSlideshow
import Alamofire
import AlamofireImage

class DealTableViewCell: UITableViewCell, ImageSlideshowDelegate {
    
    @IBOutlet weak var dealImageSlideshow: ImageSlideshow!
    
    @IBOutlet weak var countryLabel: UILabel!
    
    @IBOutlet weak var priceLabel: UILabel!
    
    @IBOutlet weak var firstLineLabel: UILabel!
    
//    @IBOutlet weak var firstLineBackgroundView: UIView!
    
    @IBOutlet weak var shareButton: UIButton!
    
    @IBOutlet weak var agentLogoImage: UIImageView!
    
    @IBOutlet weak var agentNameLabel: UILabel!
    
    
//    @IBOutlet weak var dealDateLabel: UILabel!
    
    @IBOutlet weak var typeLabel: UILabel!
    
    @IBOutlet weak var twoLinesOfDealLabel: UILabel!
    
    @IBOutlet weak var readMoreButton: UIButton!
    
//    @IBOutlet weak var star1: UIImageView!
//    @IBOutlet weak var star2: UIImageView!
//    @IBOutlet weak var star3: UIImageView!
//    @IBOutlet weak var star4: UIImageView!
//    @IBOutlet weak var star5: UIImageView!
    
    @IBOutlet weak var dealBackgroundView: UIView!
    
    @IBOutlet weak var stripImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        
        
        
    }
    
    
    
    func configureCell(_ currentDeal: Deal, _ currentAgent: Agent){
        
        
        
//        corner strip
        
        if #available(iOS 9.0, *) {
               if UIView.userInterfaceLayoutDirection(
                 for: countryLabel.semanticContentAttribute) == .rightToLeft {

//                print("2124: In right to left")
                   // The view is shown in right-to-left mode right now.
                stripImage.image = UIImage(named: "strip_hebrew")
                
               }
             } else {
                 // Use the previous technique
                 if UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft {
                     
                     // The app is in right-to-left mode
//                    print("2124: (Old method In right to left")
                   stripImage.image = UIImage(named: "strip_hebrew")
                     
                     
                 }
             }
        
        stripImage.isHidden = true
        

        readMoreButton.layer.cornerRadius = readMoreButton.frame.height/2
        readMoreButton.backgroundColor = UIColor.colorBrightBlue()

        readMoreButton.setTitle(NSLocalizedString("read_more", comment: ""), for: .normal)
        
        // Agent Details
        agentNameLabel.text = "\(currentAgent.companyName ?? "Default")"
        
//        firstLineBackgroundView.layer.cornerRadius = firstLineBackgroundView.frame.height/2
    
        // round corners of background, check if rtl
        dealBackgroundView.roundCorners([.topRight, .bottomRight], radius: 25.0)
        
        if #available(iOS 9.0, *) {
          if UIView.userInterfaceLayoutDirection(
            for: dealBackgroundView.semanticContentAttribute) == .rightToLeft {

            dealBackgroundView.roundCorners([.topLeft, .bottomLeft], radius: 25.0)
              // The view is shown in right-to-left mode right now.
          }
        } else {
            // Use the previous technique
            if UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft {
                // The app is in right-to-left mode
                 dealBackgroundView.roundCorners([.topLeft, .bottomLeft], radius: 25.0)
            }
        }
        // agent logo rounded:
        
        agentLogoImage.layer.borderWidth = 0.5
        agentLogoImage.layer.masksToBounds = false
        agentLogoImage.layer.borderColor = UIColor.label.cgColor
        agentLogoImage.layer.cornerRadius = agentLogoImage.frame.height/2
        agentLogoImage.clipsToBounds = true
        
        
        if(currentAgent.logo != nil){
            let downloadURL = NSURL(string: currentAgent.logo! )!
            let placeholder = UIImage(named: "app_default-resize")
            let filter = AspectScaledToFillSizeFilter(size: agentLogoImage.frame.size)
            agentLogoImage.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
        }
     
        countryLabel.text = "\(currentDeal.country!) \(currentDeal.city!)"
        
        firstLineLabel.text = currentDeal.firstLineOfDeal
        firstLineLabel.lineBreakMode = .byWordWrapping
        
        twoLinesOfDealLabel.text = currentDeal.freeText
        
        typeLabel.text = displayWordCorrectlyFromDb(currentDeal.type ?? "default")
        
        // price
        var currencyToDisplay = ""
        
        switch currentDeal.currency! {
            
        case "NIS": currencyToDisplay = NSLocalizedString("shekel_short_abv", comment: "")
        case "USD": currencyToDisplay = NSLocalizedString("dollar_short_abv", comment: "")
        case "EUR": currencyToDisplay = NSLocalizedString("euro_short_abv", comment: "")
        default: print("2124: default currency")
            
        }
        
        priceLabel.text = "\(currentDeal.priceWithoutDecimal()) \(currencyToDisplay) \(NSLocalizedString("price_person_short", comment: ""))"
        

        
        
        // Pictures
        
        if(currentDeal.dealHasPictures()){
//            print("2124: Deal has pics")
            
            var alamofireSource: [AlamofireSource] = []
            
            for url in currentDeal.picturesUrls! {
                if(!url.isEmpty){
                    alamofireSource.append(AlamofireSource(urlString: url)!)
                }else{
                    
                }
                
            }

            
            dealImageSlideshow.slideshowInterval = 0
            dealImageSlideshow.pageIndicatorPosition = .init(horizontal: .left(padding: 10), vertical: .top)
            dealImageSlideshow.contentScaleMode = UIViewContentMode.scaleAspectFill
            
            let pageControl = UIPageControl()
            pageControl.currentPageIndicatorTintColor = UIColor.colorBrightBlue()
            pageControl.pageIndicatorTintColor = UIColor.white
            
            dealImageSlideshow.pageIndicator = pageControl
            
            // optional way to show activity indicator during image load (skipping the line will show no activity indicator)
            dealImageSlideshow.activityIndicator = DefaultActivityIndicator()
            dealImageSlideshow.delegate = self
            
            // can be used with other sample sources as `afNetworkingSource`, `alamofireSource` or `sdWebImageSource` or `kingfisherSource`
            
            dealImageSlideshow.setImageInputs(alamofireSource)
            
            
            
        }else{
            
//            print("2124: Deal has no pics")
            dealImageSlideshow.contentScaleMode = .scaleAspectFit
            dealImageSlideshow.setImageInputs([BundleImageSource(imageString: "nazooza_logo")])
            
        }
        
        
      
        
        
    }
    
    //Action
     
    
    /*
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
    
    */
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    
    
    override func prepareForReuse() {
        super.prepareForReuse()
        agentLogoImage.image = nil // or place holder image
        dealImageSlideshow.contentScaleMode = UIViewContentMode.scaleAspectFill
        dealImageSlideshow.setImageInputs([])
    }
    
}
