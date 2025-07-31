//
//  UploadNewDealViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import INSPhotoGallery
import AlamofireImage
import FirebaseFirestore
import Firebase

class UploadNewDealViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, communicationControllerCountry, filterCommunicationController, UIImagePickerControllerDelegate, UINavigationControllerDelegate, cityUploadDealCommunication,  UITextViewDelegate {
    
    var contentArray = [ NSLocalizedString("choose_country", comment: ""),
                         NSLocalizedString("choose_city", comment: ""),
                         NSLocalizedString("type", comment: ""),
                         NSLocalizedString("price_per_person", comment: ""),
                         NSLocalizedString("currency", comment: ""),
                         NSLocalizedString("phone_number_to_display", comment: ""),
                         NSLocalizedString("expiry_date", comment: ""),
                         NSLocalizedString("", comment: ""),
                         NSLocalizedString("", comment: ""),
                         NSLocalizedString("family_composition", comment: ""),
                         NSLocalizedString("for_months", comment: ""),
                         NSLocalizedString("day_of_weak", comment: ""),
                         NSLocalizedString("kosher", comment: ""),
                         NSLocalizedString("meals", comment: ""),
                         NSLocalizedString("water_attraction", comment: ""),
                         
                         
    ]
      
    var db = Firestore.firestore()
    
    var deal = Deal()
    
    var urlPic1 = ""
    var urlPic2 = ""
    var urlPic3 = ""
    
    var filenamePic1 = ""
    var filenamePic2 = ""
    var filenamePic3 = ""
    
    var senderTagField: Int = 0
    
    var imagePicker = UIImagePickerController()
    
    @IBOutlet public var tableView : UITableView!
    
    @IBOutlet weak var uploadBarIcon: UIBarButtonItem!
    
    
    @IBAction func uploadClicked(_ sender: Any) {
        
        if !Reachability.isConnectedToNetwork(){
            print("Internet Connection Not Available!")
            noConnectionDialog(){
                return
            }
        }

        print("2124: First line: \(deal.firstLineOfDeal ?? "")")
        print("2124: Free text \(deal.freeText ?? "")")
        print("2124: Deal un-edited: \(deal)")
        print("2124: URL1: \(urlPic1)")
        print("2124: URL2: \(urlPic2)")
        print("2124: URL3: \(urlPic3)")
        
        let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
        deal.departureCountry = departureCountry
        // Flight sat
        
        let myIndexPath15 = IndexPath(row: 15, section: 0)
        
        let cellSaturdayFlight = tableView.cellForRow(at: myIndexPath15) as? SaturdayFlightsCell
        
        if cellSaturdayFlight != nil {
            
            if(cellSaturdayFlight!.saturdayFlightsSwitch.isOn){
                deal.saturdayFlights = false
                print("2124: No flights on Saturday")
            }else{
                deal.saturdayFlights = true
                print("2124: Flights on Saturday")
            }
            
            
        }else{ // switch null (not created yet
            deal.saturdayFlights = false
            print("2124: No flights on Saturday. View null")
        }
        
        // pics
        deal.picturesUrls = [urlPic1, urlPic2, urlPic3]
        deal.picturesFilenames = [filenamePic1, filenamePic2, filenamePic3]

        deal.timestamp = Timestamp.init()

        // CHECKING NO EMPTY FIELDS
        
        if (deal.country==nil) {
            print("2124: Missing country")
            showMissingFieldsDialog(fieldNameRaw: "country")
            return
        }
        
        if (deal.city==nil) {
            print("2124: Missing city")
            showMissingFieldsDialog(fieldNameRaw: "city")
            return
        }
        if(deal.city==nil){
            print("2124: Missing city")
            showMissingFieldsDialog(fieldNameRaw: "city")
            return
        }
        if(deal.type==nil){
            print("2124: Missing type")
            showMissingFieldsDialog(fieldNameRaw: "type")
            return
        }
        if(deal.priceForCouple==nil){
            print("2124: Missing price")
            showMissingFieldsDialog(fieldNameRaw: "price_per_person")
            return
        }
        if(deal.currency==nil){
            print("2124: Missing currency")
            showMissingFieldsDialog(fieldNameRaw: "currency")
            return
        }
        if(deal.phoneNumber==nil){
            print("2124: Missing phone")
            showMissingFieldsDialog(fieldNameRaw: "phone_number_to_display")
            return
        }
        if(deal.expiryTimestamp==nil){
            print("2124: Missing expiry")
            showMissingFieldsDialog(fieldNameRaw: "expiry_date")
            return
        }
        if(deal.firstLineOfDeal?.count==0){
            print("2124: Missing first line")
            showMissingFieldsDialog(fieldNameRaw: "free_text_first_line")
            return
        }
        if(deal.freeText?.count==0){
            print("2124: Missing free text")
            showMissingFieldsDialog(fieldNameRaw: "free_text")
            return
        }
        
        if(deal.months==nil){
            print("2124: momnths missing")
            showMissingFieldsDialog(fieldNameRaw: "months")
            return
        }
        
        if(!deal.dealHasPictures()){
            self.picturesRecommendedDialog(callback: { (valueEntered: Bool) -> Void in
                if(valueEntered){
                    // carry on without
                    self.finaliseUploadDeal(self.deal)
                } else{
                    return
                }
            })
        } else{
            finaliseUploadDeal(deal)
        }
    }
    
    func textViewDidChange(_ textView: UITextView) {
        let maxLength = 17
        if textView.tag == 1 {
                if textView.text.count > maxLength {
                    textView.text = String(textView.text.prefix(maxLength))
                }
            }
        
        print("2124: textViewDidChange")
               switch textView.tag {
               case 1:
                print("2124: First line editing: \(textView.text ?? "DEF")")
                   deal.firstLineOfDeal = textView.text
                  
               case 2:
                   print("2124: Deal text editing: \(textView.text ?? "DEF")")
                   deal.freeText = textView.text
                        
                   
               default:
                   print("DEFAULT ended editing: ")
               }
        
    }
    
  
    
    func finaliseUploadDeal (_ deal: Deal){
        self.finilaseDealDialog(callback: { (valueEntered: Bool) -> Void in
            if(valueEntered){
                readTotalProfitsFromDb(db: self.db, noUidCallback: {() -> Void in
                    print("2124: No uid callback")
                    uploadUsersUid (callback: { (successfulUpload: Bool) -> Void in
                        print("2124:callback uid uploaded")
                        // success
                    })
                    
                    let title =  NSLocalizedString("connection_failed", comment: "")
                    let message =  NSLocalizedString("", comment: "")
                    let retry = NSLocalizedString("retry", comment: "")
                    let cancel = NSLocalizedString("cancel", comment: "")
                    
                    let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
                    
                    alert.addAction(UIAlertAction(title: retry, style: UIAlertAction.Style.default, handler: { action in
                        self.finaliseUploadDeal(deal)
                    }))
                    alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
                    // show the alert
                    self.present(alert, animated: true, completion: nil)
                }, callback: {(arg0) -> Void in
                    let (_, deals) = arg0
                    print("Total number of deals: \(deals)")
                    let dealNumber = deals + 1
                    self.deal.dealNumber = Double(dealNumber)
                    print("2124: \(self.deal)")
                    self.deal.platform = "ios"
                    uploadNewDeal(self.db, self.deal){ () -> Void in
                        print("2124: Call back deal uploaded")
                        incrementNumberOfDeals(self.db)
                        setDateLastUpdatedDeal(self.db, agentEmail: (Auth.auth().currentUser?.phoneNumber)!, dayOfYear: Date().dayOfYear)
                        sendNotificationsToUsers(deal: self.deal)
                        
                        self.didUploadDealAlert() { action in
                            self.dismiss(animated: true)
                        }
                    }
                })
            } else {
                return
            }
        })
    }
    
    private func didUploadDealAlert(handler: @escaping(UIAlertAction) -> ()) {
        let title =  NSLocalizedString("deal_saved_success", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let cancel = NSLocalizedString("Okay", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: handler))
        self.present(alert, animated: true, completion: nil)
        self.tabBarController?.present(alert, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.hideKeyboardWhenTappedAround()
        // stop swipe to go back
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        deal.picturesUrls?.append("")
        deal.picturesUrls?.append("")
        deal.picturesUrls?.append("")
        
        tableView.dataSource = self
        tableView.delegate = self
        
        // Agent NUmber
        
        let agentNumber = UserDefaultsHelper.getData(type: Double.self, forKey: .agentNumber)
        print("2124: Agent number: \(agentNumber)")
        deal.agentNumber = agentNumber
        
        if let phone = Auth.auth().currentUser?.phoneNumber {
            deal.phoneNumber = phone
        }

        self.tableView.separatorStyle = UITableViewCell.SeparatorStyle.none
        self.title = NSLocalizedString("upload_new_deal", comment: "")
        uploadBarIcon.title = NSLocalizedString("upload", comment: "")
        let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
        print("2124: departureCountry \(departureCountry)")
        
        // Do any additional setup after loading the view.
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 19
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        switch indexPath.row {
        case 0:
            return basicLabelCell(title: contentArray[0], indexPath: indexPath, red: true)
        case 1:
            return basicLabelCell(title: contentArray[1], indexPath: indexPath, red: true)
        case 2:
            return basicLabelCell(title: contentArray[2], indexPath: indexPath, red: true)
        case 3:
            return basicLabelCell(title: contentArray[3], indexPath: indexPath, red: true)
        case 4:
            return basicLabelCell(title: contentArray[4], indexPath: indexPath, red: true)
        case 5:
            return basicLabelCell(title: self.deal.phoneNumber ?? contentArray[5], indexPath: indexPath, red: true)
        case 6:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextViewDealCell", for: indexPath) as! TextViewDealCell
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            cell.textFieldOutlet.text = contentArray[6]
            //Formate Date
            datePicker.datePickerMode = .date
            datePicker.preferredDatePickerStyle = .wheels
            datePicker.date.addTimeInterval(86400)
            //ToolBar
            let toolbar = UIToolbar();
            toolbar.sizeToFit()
            let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
            let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
            let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));
            
            toolbar.setItems([doneButton,spaceButton,cancelButton], animated: false)
            cell.textFieldOutlet.inputAccessoryView = toolbar
            cell.textFieldOutlet.inputView = datePicker
            
            cell.textFieldOutlet.layer.cornerRadius = 10
            cell.textFieldOutlet.layer.masksToBounds = true
            cell.textFieldOutlet.layer.borderWidth = 1
            cell.textFieldOutlet.layer.borderColor = UIColor.label.cgColor
            return cell
            
        case 7:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextViewDealCellWithTitle", for: indexPath) as! TextViewDealCellWithTitle
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            cell.titleLabel.text = NSLocalizedString("free_text_first_line_details", comment: "")
            cell.textViewOutlet.layer.cornerRadius = 10
            cell.textViewOutlet.layer.masksToBounds = true
            cell.textViewOutlet.layer.borderWidth = 1
            cell.textViewOutlet.layer.borderColor = UIColor.label.cgColor
            cell.textViewOutlet.delegate = self
            cell.textViewOutlet.tag = 1
            return cell
        case 8:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextViewDealCellWithTitle", for: indexPath) as! TextViewDealCellWithTitle
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            cell.titleLabel.text = NSLocalizedString("details_of_the_deal_explanation", comment: "")
            cell.textViewOutlet.tag = 2
            cell.textViewOutlet.delegate = self
            cell.textViewOutlet.layer.cornerRadius = 10
            cell.textViewOutlet.layer.masksToBounds = true
            cell.textViewOutlet.layer.borderWidth = 1
            cell.textViewOutlet.layer.borderColor = UIColor.label.cgColor
            return cell
        case 9:
            return basicLabelCell(title: contentArray[9], indexPath: indexPath, red: false)
        case 10:
            return basicLabelCell(title: contentArray[10], indexPath: indexPath, red: true)
        case 11:
            return basicLabelCell(title: contentArray[11], indexPath: indexPath, red: false)
        case 12:
            return basicLabelCell(title: contentArray[12], indexPath: indexPath, red: false)
        case 13:
            return basicLabelCell(title: contentArray[13], indexPath: indexPath, red: false)
        case 14:
            return basicLabelCell(title: contentArray[14], indexPath: indexPath, red: false)
        case 15:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SaturdayFlightsCell", for: indexPath) as! SaturdayFlightsCell
            cell.selectionStyle = UITableViewCell.SelectionStyle.none
            cell.saturadayFlightsLabel.text = NSLocalizedString("no_saturday_flights", comment: "")
            cell.saturdayFlightsSwitch.addTarget(self, action: #selector(switchChanged), for: UIControl.Event.valueChanged)
            print("2124: Saturday flights recall: \(deal.saturdayFlights)")
            if(deal.saturdayFlights ?? true){
                cell.saturdayFlightsSwitch.isOn = false
            }else{
                cell.saturdayFlightsSwitch.isOn = true
            }
            return cell
        case 16:
            // pic 1
            let cell = setUpUploadPhotoCell(buttonTitle: "choose_picture_1", indexPath: indexPath)
            if(urlPic1 != "") {
                let downloadURL = NSURL(string: urlPic1 )!
                print("2124: downloadUrl1: \(urlPic1)")
                let placeholder = UIImage(named: "app_default-resize")
                let filter = AspectScaledToFillSizeFilter(size: cell.dealPhotoImageView.frame.size)
                cell.dealPhotoImageView.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
                
                cell.loadingIndicator.isHidden = true
            }else{
                print("2124: url1 empty")
                cell.loadingIndicator.isHidden = false
                cell.dealPhotoImageView.image = nil
            }
            return cell
        case 17:
            
            let cell = setUpUploadPhotoCell(buttonTitle: "choose_picture_2", indexPath: indexPath)
            
            if(urlPic2 != ""){
                
                print("2124: downloadUrl2: \(urlPic2)")
                
                let downloadURL = NSURL(string: urlPic2 )!
                let placeholder = UIImage(named: "app_default-resize")
                let filter = AspectScaledToFillSizeFilter(size: cell.dealPhotoImageView.frame.size)
                cell.dealPhotoImageView.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
                
                cell.loadingIndicator.isHidden = true
            }else{
                print("2124: url2 empty")
                cell.loadingIndicator.isHidden = false
                  cell.dealPhotoImageView.image = nil
                
            }
                                    
            return cell
            
        case 18:
            
            print("2124: Setting up 18")
            
            let cell = setUpUploadPhotoCell(buttonTitle: "choose_picture_3", indexPath: indexPath)
            
            if(urlPic3 != ""){
                
                print("2124: downloadUrl3: \(urlPic3)")
                let downloadURL = NSURL(string: urlPic3 )!
                let placeholder = UIImage(named: "app_default-resize")
                let filter = AspectScaledToFillSizeFilter(size: cell.dealPhotoImageView.frame.size)
                cell.dealPhotoImageView.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
                cell.loadingIndicator.isHidden = true
                
            }else{
                print("2124: url3 empty")
                cell.loadingIndicator.isHidden = false
                  cell.dealPhotoImageView.image = nil
            }
            
            return cell
                        
        default:
            print("2124: Some other character")
        }
                
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "DealFieldCellLabel", for: indexPath) as! DealFieldCellLabel
        return cell
    }
    
    @objc func switchChanged(mySwitch: UISwitch) {
        if(mySwitch.isOn){
            print("2124: Switch turned on")
            deal.saturdayFlights = false
        }else{
            print("2124: Switch turned off")
            deal.saturdayFlights = true
        }
    }
    
    @objc func uploadPictureClicked(sender: UIButton) {
        let buttonTag = sender.tag
        print("2124: Upload picture clicked: Tag: \(buttonTag)")

        // Tag 16 is pic 1
        // tag 17 is pic 2
        // tag 18 is pic 3
        
        if(buttonTag == 17){
            print("2124: \(urlPic1)")
            if(urlPic1.count==0){
                print("2124: No pic 1 yet")
                self.basicDialog(titleRaw: "first_pic_first")
                return
            }
        }
        
        if (buttonTag == 18) {
               if(urlPic2.count==0) {
                   print("2124: No pic2 yet")
                   self.basicDialog(titleRaw: "first_pic_first")
                   return
               }
           }

        if UIImagePickerController.isSourceTypeAvailable(.savedPhotosAlbum){
            print("Button capture")
            imagePicker.delegate = self
            imagePicker.sourceType = .savedPhotosAlbum
            imagePicker.allowsEditing = false
            self.senderTagField = sender.tag
            present(imagePicker, animated: true, completion: nil)
        }
    }

    func setUpUploadPhotoCell(buttonTitle: String, indexPath: IndexPath)->UploadPictureOfDealTableViewCell{
        let cell = tableView.dequeueReusableCell(withIdentifier: "UploadPictureOfDealTableViewCell", for: indexPath) as! UploadPictureOfDealTableViewCell
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        cell.choosePictureButton.setTitle(NSLocalizedString(buttonTitle, comment: ""), for: .normal)
        cell.choosePictureButton.titleLabel?.numberOfLines = 0
        cell.choosePictureButton.titleLabel?.lineBreakMode = .byWordWrapping
        cell.choosePictureButton.sizeToFit()
        cell.choosePictureButton.tag = indexPath.row
        cell.choosePictureButton.addTarget(self, action: #selector(uploadPictureClicked), for: .touchUpInside)
        return cell
    }
    
    @objc func donedatePicker(){
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        print("2124: \(formatter.string(from: datePicker.date))")
        
        contentArray[6] = formatter.string(from: datePicker.date)
        
        tableView.reloadData()
        
//        let timeStamp = Firebase.Timestamp.init(date: datePicker.date)
        
        //2124 2021
        let timeStamp = Timestamp.init(date: datePicker.date)
        
        deal.expiryTimestamp = timeStamp
        
        
        self.view.endEditing(true)
    }
    
    @objc func cancelDatePicker(){
        self.view.endEditing(true)
    }
    
    func basicLabelCell(title: String, indexPath: IndexPath, red: Bool)-> DealFieldCellLabel {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "DealFieldCellLabel", for: indexPath) as! DealFieldCellLabel
        
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        
        cell.titleLabel.text = title
        
        cell.configureCell()
        
        if(red){
            cell.makeWritingRed()
        }else{
            cell.makeWritingGrey()
        }
        
        cell.titleLabel.tag = indexPath.row
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(UploadNewDealViewController.tapFunction))
        cell.titleLabel.isUserInteractionEnabled = true
        cell.titleLabel.addGestureRecognizer(tap)
        
        
        return cell
    }
    
    
    @objc
    func tapFunction(sender:UITapGestureRecognizer) {
        
        let tappedLabel = sender.view as! UILabel
        print("2124: Label tapped. Tag: \(tappedLabel.tag)")
        var selectedVal = [String]()
        
        switch tappedLabel.tag {
        case 0:
            print("2124: Country Clicked")
            DispatchQueue.main.async {
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                let chooseCountryVC = storyBoard.instantiateViewController(withIdentifier: "ChooseCountryViewController") as! ChooseCountryViewController
                chooseCountryVC.filterViewController = true
                chooseCountryVC.delegate = self
                self.present(chooseCountryVC, animated:true, completion:nil)
            }
        case 1:
            print("2124: City clicked")
            DispatchQueue.main.async {
                if(self.deal.country == nil){
                    print("2124: No country selected")
                }else{
                    let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                    let chooseCityVC = storyBoard.instantiateViewController(withIdentifier: "ChooseCityViewController") as! ChooseCityViewController
                    chooseCityVC.uploadDealViewController = true
                        chooseCityVC.country = self.deal.country!
                    print("2124: Country already selected: \(self.deal.country)")
                    chooseCityVC.uploadDealDelegate = self
                    self.present(chooseCityVC, animated:true, completion:nil)
                }
            }
        case 2:
            
            print("2124: Type Clicked")
            // type
            
            if let type = self.deal.type {
                selectedVal = [type]
            }
            
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getTypeTitle(),itemsArry: getTypeRawArray(), selectedList: selectedVal)
            
            
        case 3:
            print("2124: Price clicked")
            choosePriceDialog(title: "price_per_person", callback: { (priceEntered: String) -> Void in
                print("2124: Price returned \(priceEntered)")
                
                //                let myIndexPath = IndexPath(row: 3, section: 0)
                
                //                let cell = self.tableView.cellForRow(at: myIndexPath) as? DealFieldCellLabel
                
                self.contentArray[3] = priceEntered
                self.tableView.reloadData()
                
                //                if cell != nil {
                //                    cell?.titleLabel.text = priceEntered
                //                }
                
                self.deal.priceForCouple = Double(priceEntered)
                
                
            })
            
        case 4:

            let alert = UIAlertController(title: NSLocalizedString("currency", comment: ""), message: "", preferredStyle: UIAlertController.Style.alert)
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("shekel", comment: ""), style: UIAlertAction.Style.destructive, handler: { action in
                self.contentArray[4] = "NIS"
                self.tableView.reloadData()
                self.deal.currency = "NIS"
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("dollar", comment: ""), style: UIAlertAction.Style.destructive, handler: { action in
                self.contentArray[4] = "USD"
                self.tableView.reloadData()
                self.deal.currency = "USD"
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("euro", comment: ""), style: UIAlertAction.Style.destructive, handler: { action in
                self.contentArray[4] = "EUR"
                self.tableView.reloadData()
                self.deal.currency = "EUR"
            }))
            // show the alert
            self.present(alert, animated: true, completion: nil)
            
//        case 5:
//            return
//            textEditDialogNumberInput(title: "phone_number_to_display", hint: "phone_number_to_display",  callback: { (phoneNumberEntered: String) -> Void in
//                print("2124: Phone number returned \(phoneNumberEntered)")
//                if (phoneNumberEntered.count>12) {
//                    print("2124: Phone number too long")
//                    self.basicDialog(titleRaw: "phone_too_long")
//                } else {
//                    self.contentArray[5] = phoneNumberEntered
//                    self.tableView.reloadData()
//                    self.deal.phoneNumber = phoneNumberEntered
//                }
//            })
        case 9:
            print("2124: family_composition Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getCompositionTitle(),itemsArry: getCompositionRawArray())
        case 10:
            print("2124: for_months Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getMonthsTitle(),itemsArry:getMonthsRaw())
        case 11:
            print("2124: day_of_weak Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getDayOfWeekTitle(),itemsArry:getDayOfWeekRawArray())
        case 12:
            print("2124: kosher Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getKosherTitle(), itemsArry:getKosherRawArray())
        case 13:
            print("2124: meals Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getMealsTitle(), itemsArry:getMealsRawArray())
        case 14:
            print("2124: water_attraction Clicked")
            openMultipleSelecter(indexPath: tappedLabel.tag,title: getWaterTitle(), itemsArry:getWaterRawArray())
        default:
            print("Some other character")
        }
    }
    
    var datePicker = UIDatePicker()
    
    func openMultipleSelecter(indexPath: Int, title: String, itemsArry: [String], selectedList: [String]? = nil) {
        DispatchQueue.main.async {
            print("2124: \(indexPath) clicked")
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            
            let multipleSelectionVC = storyBoard.instantiateViewController(withIdentifier: "MultipleSelectionViewController") as! MultipleSelectionViewController
            
            multipleSelectionVC.items = itemsArry
            
            multipleSelectionVC.selectedItems = selectedList ?? []
            
            multipleSelectionVC.barTitle = title
            
            multipleSelectionVC.delegate = self
            
            multipleSelectionVC.index = indexPath
            
            
            self.present(multipleSelectionVC, animated:true, completion:nil)
            
        }
        
        
    }
    
    func backToFilterFromMultipleSelectionViewController(_ items: [String], _ index: Int) {
        
        print("2124: \(items) INDEX: \(index)")
        
//        if(items.count==0) {
//            print("2124: Nothing returned")
//            return
//        }
        
        switch index {
        case 2:
            if items.isEmpty {
                deal.type = items.isEmpty ? nil : items[0]
                contentArray[2] = NSLocalizedString("type", comment: "")
                tableView.reloadData()
            } else {
                contentArray[2] = NSLocalizedString(items[0], comment: "")
                deal.type = items[0]
                tableView.reloadData()
            }
        case 9:
            // composition
            if(items.count != 0){
                setUpCell(index: index, items: items)
                deal.composition = items
            } else{
                contentArray[9] = NSLocalizedString("family_composition", comment: "")
                deal.composition = nil
                self.tableView.reloadData()
            }
            
            
        case 10:
            // Months
            if(items.count != 0){
                setUpCell(index: index, items: items)
                
                let monthsBoolArray = getMonthsBoolArrayFromStringArray(monthsStringArray: items)
                deal.months = monthsBoolArray
            } else{
                contentArray[10] = NSLocalizedString("for_months", comment: "")
                deal.months = nil
                self.tableView.reloadData()
            }
            
            
            
            
        case 11:
            // Day of week
            if(items.count != 0){
                setUpCell(index: index, items: items)
                deal.dayOfWeek = items
            } else{
                contentArray[11] = NSLocalizedString("day_of_weak", comment: "")
                deal.dayOfWeek = nil
                self.tableView.reloadData()
            }
            
            
        case 12:
            // Kosher
            if(items.count != 0){
                setUpCell(index: index, items: items)
                deal.kosher = items
            } else{
                contentArray[12] = NSLocalizedString("kosher", comment: "")
                deal.kosher = nil
                self.tableView.reloadData()
            }
            
            
        case 13:
            // Meals
            
            if(items.count != 0){
                setUpCell(index: index, items: items)
                deal.meals = items
            } else{
                contentArray[13] = NSLocalizedString("meals", comment: "")
                deal.meals = nil
                self.tableView.reloadData()
            }
            
        case 14:
            // water
            if(items.count != 0){
                setUpCell(index: index, items: items)
                deal.waterAttraction = items
            } else{
                contentArray[14] = NSLocalizedString("water_attraction", comment: "")
                deal.waterAttraction = nil
                self.tableView.reloadData()
            }
        default:
            print("2124: Defualt switch" )
        }
    }
    
    
    func setUpCell(index: Int, items: [String]){
        
        var stringToDisplay = ""
        
        for item in items{
            
            stringToDisplay = stringToDisplay + NSLocalizedString(item, comment: "") + " "
            
        }
        
        contentArray[index] = stringToDisplay
        tableView.reloadData()
        
    }
    
    
    func backToFilterFromChooseCountry(_ country: String) {
        print("2124: Country chosen: \(country)")
        
        contentArray[0] = country
        
        if country != nil {
            contentArray[1] = "Choose city"
        }
        
        tableView.reloadData()
        
        deal.country = country
        
        if(country == "ישראל" || country == "Israel"){
            
            deal.country = "ישראל"
            
            
            let alert = UIAlertController(title: NSLocalizedString("choose_area", comment: ""), message: NSLocalizedString("", comment: ""), preferredStyle: UIAlertController.Style.alert)
            
            
            alert.addAction(UIAlertAction(title:NSLocalizedString("north", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
                print("2124: North clicked")
                
                self.deal.area = DatabaseConstants.DB_FILTER_NORTH
                
                // upload UI
                self.contentArray[0] = country + " " + NSLocalizedString("north", comment: "")
                self.tableView.reloadData()
                
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("south", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
                
                print("2124: South clicked")
                self.deal.area = DatabaseConstants.DB_FILTER_SOUTH
                // upload UI
                self.contentArray[0] = country + " " + NSLocalizedString("south", comment: "")
                self.tableView.reloadData()
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("center", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
                print("2124: Center clicked")
                self.deal.area = DatabaseConstants.DB_FILTER_CENTER
                // upload UI
                self.contentArray[0] = country + " " + NSLocalizedString("center", comment: "")
                self.tableView.reloadData()
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("cancel", comment: ""), style: UIAlertAction.Style.destructive, handler: { action in
                
                print("2124: Cancel clicked")
                
            }))
            
            print("2124: Trying to display israel area alert")
            
            // show the alert
            
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.present(alert, animated: true, completion: nil)
            }
            
            
            
        }
        
        // For Israel
        
    }
    
    func backToUploadDealFromChooseCity(_ city: String) {
        print("2124: city chosen: \(city)")
        
        contentArray[1] = city
        
        tableView.reloadData()
        
        deal.city = city
    }
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        print("2124: imagePickerController called")
        
        self.dismiss(animated: true, completion: { () -> Void in
            
        })
        
        print("2124: senderTagField \(self.senderTagField)")
        
        let myIndexPath = IndexPath(row: self.senderTagField, section: 0)
        
        let cell = self.tableView.cellForRow(at: myIndexPath) as? UploadPictureOfDealTableViewCell
        
        cell!.loadingIndicator.isHidden = false
        cell!.loadingIndicator.startAnimating()
        
        switch self.senderTagField {
        case 16:
            print("2124: 1st pic selected")
        case 17:
            print("2124: 2nd pic selected")
        case 18:
            print("2124: 3rd pic selected")
        default:
            print("2124: DEFAULT")
        }
        
        
        
        if let chosenImage = info[.originalImage] as? UIImage{
            
            let systemTime = NSDate().timeIntervalSince1970 * 1000
            
            print("2124: systemTime: \(systemTime)")
            
            let filename: String = "\(systemTime).jpg"
            
            print("2124: Filename: \(filename)")
            
            uploadImage(image: chosenImage, filename: filename, folderName: Constants.DEALS_PICTURES_STORAGE_FOLDER, compressionQuality: 0.3 ,callback: { (url: String) -> Void in
                
                print("2124: Image Url \(url)")
                
                switch self.senderTagField {
                case 16:
                    self.urlPic1 = url
                    self.filenamePic1 = filename
                    print("2124: 1st pic url: \(url)")
                case 17:
                    self.urlPic2 = url
                    self.filenamePic2 = filename
                    print("2124: 2nd pic url: \(url)")
                case 18:
                    self.urlPic3 = url
                    self.filenamePic3 = filename
                    print("2124: 2nd pic url: \(url)")
                default:
                    print("2124: DEFAULT")
                }
                
                self.tableView.reloadData()
                
            })
            
        }
        
        
    }
    
    
    
    
}
