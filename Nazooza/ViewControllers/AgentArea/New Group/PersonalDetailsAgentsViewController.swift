//
//  PersonalDetailsAgentsViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth
import INSPhotoGallery
import AlamofireImage
import FirebaseStorage

class PersonalDetailsAgentsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UITextFieldDelegate {
    
    @IBOutlet var viewDeleteAccount: UIView!
    @IBOutlet var btnDeleteAccount: UIButton!
    
    var db = Firestore.firestore()
    
    var currentAgent: Agent?
    
    var hintsArray = [NSLocalizedString("company_name", comment: ""),
                      NSLocalizedString("first_name", comment: ""),
                      NSLocalizedString("family_name", comment: ""),
                      NSLocalizedString("address", comment: ""),
                      NSLocalizedString("facebook", comment: ""),
                      NSLocalizedString("instagram", comment: ""),
                      NSLocalizedString("twitter", comment: ""),
                      NSLocalizedString("cell_phone", comment: ""),
                      NSLocalizedString("landline", comment: "")
    ]
    
    //    NSLocalizedString("upload_new_deal", comment: "")
    
    
    @IBOutlet weak var mainTableView: UITableView!
    @IBOutlet weak var saveButton: UIButton!
    
    @IBAction func deleteButtonClicked(_ sender: Any) {
        showDeleteAccountAlert()
    }
    @IBAction func saveButtonClicked(_ sender: Any) {
        
        var dummyAgent = Agent()
        dummyAgent.firstName = "DUMMY"
        
        print("2124: updated agent: \(currentAgent ?? dummyAgent)")

        if(currentAgent?.firstName==nil){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        
        if(currentAgent?.lastName==nil){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        if(currentAgent?.cellPhoneNumber==nil){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        
        if(currentAgent?.firstName!.count==0){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        
        if(currentAgent?.lastName!.count==0){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        if(currentAgent?.cellPhoneNumber!.count==0){
            showMissingFieldsDialog(fieldNameRaw: "")
            return
        }
        
        
        
        print("2124 \(currentAgent ?? dummyAgent)")
        
        updateAgentDetails(db, (Auth.auth().currentUser?.phoneNumber)!, currentAgent!){ () -> Void in
            
            print("2124: Details updated")
            
            
            UserDefaultsHelper.setData(value: true, key: .agentEnteredDetails)
            
            print("2124: Agent entered details bool saved")
            
            self.navigationController?.popViewController(animated: true)
            
            self.dismiss(animated: true, completion: nil)
            
        }
        
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = NSLocalizedString("agents_personal_details", comment: "")
        
        btnDeleteAccount.setTitle(NSLocalizedString("delete_account", comment: ""), for: .normal)
        
        saveButton.layer.cornerRadius =  saveButton.frame.size.height/2
        
        saveButton.setTitle(NSLocalizedString("save", comment: ""), for: .normal)
        
        mainTableView.delegate = self
        mainTableView.dataSource = self
        
        mainTableView.allowsSelection = false
        
        self.mainTableView.separatorStyle = .none
        
        self.hideKeyboardWhenTappedAround()
        
        let phoneNumber = Auth.auth().currentUser?.phoneNumber
        readAgentDetailsFromDb(db: db, phone: phoneNumber ?? "DEFAULT_EMAIL", callback: { (currentAgent: Agent) -> Void in
            print("2124: callback agents details: \(currentAgent)")
            UserDefaultsHelper.setData(value: currentAgent.agentNumber, key: .agentNumber)
            print("2124: Save in prefs: agent number: \(currentAgent.agentNumber ?? 0)")
            
            self.currentAgent = currentAgent
            self.mainTableView.reloadData()
            
        }, noDocCallback: {() ->Void in
            print("2124: Error geting agent details callback")
            self.reloadAgentInDb()
        })
        
        
        mainTableView.tableFooterView = viewDeleteAccount
        
    }
    
    func reloadAgentInDb(){
        
        readTotalNumberOfAgentsFromDb(db, callback: { (totalAgents: Int) -> Void in
            
            print("2124: Total agents from callback: \(totalAgents)")
            
            var newAgent = Agent()
            
            let newAgentNumber = totalAgents + 1
            
            // save agent number in pref
            UserDefaultsHelper.setData(value: Double(newAgentNumber), key: .agentNumber)
            
            newAgent.email = Auth.auth().currentUser?.email
            newAgent.agentNumber = Double(newAgentNumber)
            
            newAgent.activeSubscription = false
            newAgent.address = ""
            
            newAgent.agentRating = 5
            newAgent.cellPhoneNumber = ""
            newAgent.companyName = ""
            newAgent.dateLastUploadedDeal = 0
            newAgent.facebookPage = ""
            newAgent.firstName = ""
            newAgent.instgramPage = ""
            newAgent.landlineNumber = ""
            newAgent.lastName = ""
            newAgent.logo = ""
            newAgent.numberOfDealsUploaded = 0
            newAgent.numberOfDealsUploadedToday = 0
            newAgent.numberOfInterests = 0
            newAgent.superUser = false
            newAgent.twitterPage = ""
            uploadNewAgent(self.db, newAgent){ () -> Void in
                print("2124: uploadNewAgent Callback")
                incrementTotalNumbeOfAgents(self.db)
                self.errorWithOk(){
                    self.dismiss(animated: false, completion: nil)
                }
            }
        })
    }
    
    var phoneGesture: UITapGestureRecognizer?
    
    @objc func showAlertPhoneCantChange() {
        let title =  NSLocalizedString("error", comment: "")
        let message = NSLocalizedString("alert_phone_cant_change", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        11
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 8 {
            showAlertPhoneCantChange()
        }
    }
    
    private func showDeleteAccountAlert() {
        
        let title = NSLocalizedString("delete_account_alert", comment: "")
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        alert.addAction(.init(title: NSLocalizedString("cancel", comment: ""), style: .cancel))

        alert.addAction(.init(title: NSLocalizedString("delete_account", comment: ""), style: .destructive, handler: { action in
            print("Delete the uer now.")
            try! Auth.auth().signOut()
            UserDefaultsHelper.setData(value: false, key: .agentEnteredDetails)
            
            print("2124: Log out and agents details prefs false")
            
            let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let newViewController = storyBoard.instantiateViewController(withIdentifier: "SplashScreenViewController") as! SplashScreenViewController
            newViewController.modalPresentationStyle = .fullScreen
            self.present(newViewController, animated: true, completion: nil)
        }))
        self.present(alert, animated: true)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        phoneGesture = UITapGestureRecognizer(target: self, action: #selector(showAlertPhoneCantChange));
        
        
        if (indexPath.row==0) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AgentDetailsCell", for: indexPath) as! AgentDetailsCell
            let gradientLayer = CAGradientLayer.nazoozaGradient()
            gradientLayer.frame = self.view.bounds
            cell.contentView.layer.insertSublayer(gradientLayer, at:0)
            let agentNumberString = "\(NSLocalizedString("agent_number", comment: "")) \(currentAgent?.agentNumber?.removePointZero() ?? "")"
            cell.agentNumberLabel.text = "\(agentNumberString) : \(Auth.auth().currentUser?.phoneNumber ?? "")"
            cell.redFieldsManditory.text = NSLocalizedString("red_fields_mandidary", comment: "")
            return cell
        } else if (indexPath.row==10){
            let cell = tableView.dequeueReusableCell(withIdentifier: "AgentLogoCell", for: indexPath) as! AgentLogoCell
            cell.chooseLogoButton.setTitle(NSLocalizedString("choose_logo", comment: ""), for: .normal)
            cell.chooseLogoButton.backgroundColor = .clear
            cell.chooseLogoButton.layer.cornerRadius = cell.chooseLogoButton.frame.height/2
            cell.chooseLogoButton.layer.borderWidth = 1
            cell.chooseLogoButton.layer.borderColor = UIColor.label.cgColor
            
            cell.chooseLogoButton.addTarget(self, action: #selector(chooseLogo), for: .touchUpInside)
            
            cell.logoImageView.layer.borderWidth = 0.5
            cell.logoImageView.layer.masksToBounds = false
            cell.logoImageView.layer.borderColor = UIColor.label.cgColor
            cell.logoImageView.layer.cornerRadius = cell.logoImageView.frame.height/2
            cell.logoImageView.clipsToBounds = true
            cell.loadingIndicator.transform = CGAffineTransform(scaleX: 3, y: 3)
            if(currentAgent?.logo != nil){
                let downloadURL = NSURL(string: currentAgent?.logo! ?? "DEFAULT_URL" )!
                print("2124: downloadURL \(downloadURL)")
                let placeholder = UIImage(named: "app_default-resize")
                let filter = AspectScaledToFillSizeFilter(size: cell.logoImageView.frame.size)
                cell.logoImageView.af_setImage(withURL: downloadURL as URL, placeholderImage: placeholder, filter: filter)
                cell.loadingIndicator.isHidden = true
            }
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "AgentFieldCell", for: indexPath) as! AgentFieldCell
            if(indexPath.row == 2 || indexPath.row == 3 ) {
                cell.agentsFieldTextField.attributedPlaceholder = NSAttributedString(string: hintsArray[indexPath.row-1], attributes: [NSAttributedString.Key.foregroundColor: UIColor.red])
            }else{
                cell.agentsFieldTextField.attributedPlaceholder = NSAttributedString(string: hintsArray[indexPath.row-1],
                attributes: [NSAttributedString.Key.foregroundColor: UIColor.gray])
            }
            cell.agentsFieldTextField.isEnabled = true
            cell.contentView.alpha = 1.0;
            if let phoneGesture = phoneGesture {
                cell.removeGestureRecognizer(phoneGesture)
            }
            switch indexPath.row {
            case 1:
                cell.agentsFieldTextField.text = currentAgent?.companyName
                cell.agentsFieldTextField.tag = 1
            case 2:
                cell.agentsFieldTextField.text = currentAgent?.firstName
                cell.agentsFieldTextField.tag = 2
            case 3:
                cell.agentsFieldTextField.text = currentAgent?.lastName
                cell.agentsFieldTextField.tag = 3
            case 4:
                cell.agentsFieldTextField.text = currentAgent?.address
                cell.agentsFieldTextField.tag = 4
            case 5:
                cell.agentsFieldTextField.text = currentAgent?.facebookPage
                cell.agentsFieldTextField.tag = 5
            case 6:
                cell.agentsFieldTextField.text = currentAgent?.instgramPage
                cell.agentsFieldTextField.tag = 6
            case 7:
                cell.agentsFieldTextField.text = currentAgent?.twitterPage
                cell.agentsFieldTextField.tag = 7
            case 8:
                cell.agentsFieldTextField.text = Auth.auth().currentUser?.phoneNumber
                cell.agentsFieldTextField.tag = 8
                cell.agentsFieldTextField.isEnabled = false
                if let phoneGesture = phoneGesture {
                    cell.addGestureRecognizer(phoneGesture)
                }
                cell.contentView.alpha = 0.7;
            case 9:
                cell.agentsFieldTextField.text = currentAgent?.landlineNumber
                cell.agentsFieldTextField.tag = 9
            default:
                print("2124: ")
            }
            cell.agentsFieldTextField.delegate = self
            return cell
        }
    }
    
    func textFieldDidChangeSelection(_ textField: UITextField) {
        switch textField.tag {
            
        case 1:
            print("2124: 1 ended editing")
            currentAgent?.companyName = textField.text
            print("2124: Company name now set to : \(textField.text ?? "DEFAULT")")
            print("2124: currentAgent?.companyName \(currentAgent?.companyName ?? "DEFAULT")")
            
        case 2:
            print("2124: firstName editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.firstName = textField.text
            
        case 3:
            print("2124: lastName editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.lastName = textField.text
            
        case 4:
            print("2124: address editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.address = textField.text
            
        case 5:
            print("2124: facebookPage editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.facebookPage = textField.text
            
        case 6:
            print("2124: instgramPage editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.instgramPage = textField.text
            
        case 7:
            print("2124: twitterPage editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.twitterPage = textField.text
            
        case 8:
            print("2124: cellPhoneNumber editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.cellPhoneNumber = textField.text
            
        case 9:
            print("2124: landlineNumber editing  \(textField.text ?? "DEFAULT")")
            currentAgent?.landlineNumber = textField.text
        default:
            print("DEFAULT ended editing: ")
        }
    }

    @objc
    func chooseLogo(sender:UIButton) {
        print("2124: Choose logo clicked")
        if UIImagePickerController.isSourceTypeAvailable(.savedPhotosAlbum){
            print("Button capture")
            imagePicker.delegate = self
            imagePicker.sourceType = .savedPhotosAlbum
            imagePicker.allowsEditing = false
            present(imagePicker, animated: true, completion: nil)
        }
    }
    
    lazy var imagePicker = UIImagePickerController()

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        print("2124: imagePickerController called")
        
        self.dismiss(animated: true, completion: { () -> Void in
            
        })
        
        let myIndexPath = IndexPath(row: 10, section: 0)
        
        let cell = self.mainTableView.cellForRow(at: myIndexPath) as? AgentLogoCell
        
        cell!.loadingIndicator.isHidden = false
        cell!.loadingIndicator.startAnimating()
        
        if let chosenImage = info[.originalImage] as? UIImage{
            
            let filename: String = "\(Constants.AGENTS_LOGO)\(currentAgent?.agentNumber!.removePointZero() ?? "DEFAULT").jpg"
            
            print("2124: Filename: \(filename)")
            
            uploadImage(image: chosenImage, filename: filename, folderName: Constants.AGENTS_LOGO_STORAGE_FOLDER, compressionQuality: 0.01, callback: { (url: String) -> Void in
                
                updateAgentLogoUrl(self.db, (self.currentAgent?.cellPhoneNumber)!, url) { () -> Void in
                    
                    print("2124: URL updated")
                    
                    
                    print("2124: NEW download url to load \(url)")
                    
                    self.currentAgent?.logo = url
                    
                    
                    self.mainTableView.reloadData()
                    
                }
                
                
            })
            
        }
        
        
    }
    
    
    
}
