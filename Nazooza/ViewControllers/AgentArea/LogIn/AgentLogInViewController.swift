import UIKit
import FirebaseAuth
import FirebaseAuthUI
import FirebasePhoneAuthUI
import FirebaseFirestore

class AgentLogInViewController: UIViewController, FUIAuthDelegate {

    var db = Firestore.firestore()

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextFeild: UITextField!
    @IBOutlet weak var countryCodeField: UITextField!
    @IBOutlet weak var phoneField: UITextField!
    @IBOutlet weak var buttonLogin: UIButton!
    @IBOutlet weak var loginButtonOutlet: UIButton!
    @IBOutlet weak var orLabel: UILabel!
    @IBOutlet weak var signUpButtonOutlet: UIButton!
    @IBOutlet weak var forgotPasswordButtonOutlet: UIButton!
    @IBOutlet weak var whiteBackgroundView: UIView!
    @IBOutlet weak var btnAgentLogin: ActualGradientButton!

    @IBAction func forgotPasswordClicked(_ sender: Any) {
        let emailEntered = emailTextField.text!
        if !emailEntered.isValidEmail {
            print("2124: email not valid")
            emailNotValidDialog()
            return
        }

        Auth.auth().sendPasswordReset(withEmail: emailEntered) { error in
            if error != nil {
                print("2124: \(error?.localizedDescription ?? "DEFAULT_DES")")
                self.basicDialog(titleRaw: "no_email")
            } else {
                self.basicDialog(titleRaw: "email_sent_to_reset_password")
            }
        }
    }

    private func phoneAuthLogin(_ phoneNumber: String) {
        let phoneNumber = String(format: "+%@", phoneNumber)
        PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { verificationID, error in
            guard error == nil else { return self.displayError(error) }

            guard let verificationID = verificationID else { return }
            self.presentPhoneAuthController { verificationCode in
                let credential = PhoneAuthProvider.provider().credential(
                    withVerificationID: verificationID,
                    verificationCode: verificationCode
                )
                self.signin(with: credential)
            }
        }
    }

    private func signin(with credential: PhoneAuthCredential) {
        Auth.auth().signIn(with: credential) { (authResult, error) in
            guard error == nil else { return self.displayError(error) }

            if let error = error as NSError? {
                if let code = AuthErrorCode.Code(rawValue: error.code) {
                    switch code {
                    case .operationNotAllowed:
                        self.errorLogginInDialog(fieldName: "authentication_failed")
                    case .userDisabled:
                        self.errorLogginInDialog(fieldName: "authentication_failed")
                    case .wrongPassword:
                        self.errorLogginInDialog(fieldName: "password_not_correct")
                    case .invalidEmail:
                        self.errorLogginInDialog(fieldName: "authentication_failed")
                    default:
                        self.errorLogginInDialog(fieldName: "authentication_failed")
                    }
                    print("2124: Auth error \(code)")
                } else {
                    self.errorLogginInDialog(fieldName: "authentication_failed")
                    print("2124: Unknown error code \(error.code)")
                }
            } else {
                print("2124: User signs in successfully")
                let userInfo = Auth.auth().currentUser
                readAgentDetailsFromDb(db: self.db, phone: userInfo?.phoneNumber ?? "DEFAULT_EMAIL", callback: { currentAgent in
                    print("2124: Agent number stored in pref \(currentAgent.agentNumber)")
                    UserDefaultsHelper.setData(value: currentAgent.agentNumber, key: .agentNumber)
                    DispatchQueue.main.async {
                        self.navigateToAgentScreen()
                    }
                }, noDocCallback: {
                    print("2124: Error getting agent details callback")
                    if let user = userInfo {
                        self.addNewAgent(user: user) { newagent in
                            DispatchQueue.main.async {
                                self.navigateToAgentScreen()
                            }
                        }
                    }
                })
            }
        }
    }

    private func navigateToAgentScreen() {
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        let agentHomeViewController = storyBoard.instantiateViewController(withIdentifier: "AgentHomePageViewController") as! UINavigationController
        agentHomeViewController.modalPresentationStyle = .fullScreen
        self.present(agentHomeViewController, animated: true, completion: nil)
    }

    private func presentPhoneAuthController(saveHandler: @escaping (String) -> Void) {
        let phoneAuthController = UIAlertController(
            title: "Please enter OTP",
            message: nil,
            preferredStyle: .alert
        )
        phoneAuthController.addTextField { textfield in
            textfield.placeholder = "Enter verification code."
            textfield.textContentType = .oneTimeCode
        }

        let onContinue: (UIAlertAction) -> Void = { _ in
            let text = phoneAuthController.textFields!.first!.text!
            saveHandler(text)
        }

        phoneAuthController.addAction(UIAlertAction(title: "Continue", style: .default, handler: onContinue))
        phoneAuthController.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(phoneAuthController, animated: true, completion: nil)
    }

    @IBAction func loginAction(_ sender: Any) {
        func showAlert(title: String) {
            let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Okay", style: .default))
            self.present(alert, animated: true)
        }

        let countryCode = countryCodeField.text ?? ""
        if countryCode.isEmpty {
            showAlert(title: NSLocalizedString("missing_country_code", comment: ""))
            return
        }

        let phoneNumber = phoneField.text ?? ""
        if phoneNumber.isEmpty {
            showAlert(title: NSLocalizedString("missing_phone_number", comment: ""))
            return
        }

        let phone = "+\(countryCode)\(phoneNumber)"
        buttonLogin.isEnabled = false
        phoneAuthLogin(phone)
    }

    @IBAction func agentLoginAction(_ sender: Any) {
        guard let authUI = FUIAuth.defaultAuthUI() else { return }
        authUI.delegate = self

        let providers: [FUIAuthProvider] = [FUIPhoneAuth(authUI: authUI)]
        authUI.providers = providers

        let authViewController = authUI.authViewController()
        self.present(authViewController, animated: true)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("2124: View Will Appear AgentLogInViewController")
        print("2124: User's phone \(Auth.auth().currentUser?.phoneNumber ?? "none")")
        if Reachability.isConnectedToNetwork() {
            print("2124: Internet Connection Available!")
        } else {
            print("2124: Internet Connection not Available!")
            let alert = UIAlertController(title: NSLocalizedString("no_connection", comment: ""), message: nil, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: NSLocalizedString("back_to_deals", comment: ""), style: .default, handler: { _ in
                self.tabBarController?.selectedIndex = 0
            }))
            self.present(alert, animated: true)
        }

        if Auth.auth().currentUser?.phoneNumber == nil {
            print("2124: User is anonymous")
        } else {
            print("2124: Agent is signed in")
            navigateToAgentScreen()
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        btnAgentLogin.setTitle(NSLocalizedString("sign_in", comment: ""), for: .normal)
        setUpViews()
        self.hideKeyboardWhenTappedAround()
    }

    func setUpViews() {
        emailTextField.placeholder = NSLocalizedString("email", comment: "")
        passwordTextFeild.placeholder = NSLocalizedString("password", comment: "")
        orLabel.text = NSLocalizedString("or", comment: "")
        loginButtonOutlet.setTitle(NSLocalizedString("sign_in", comment: ""), for: .normal)
        signUpButtonOutlet.setTitle(NSLocalizedString("create_account", comment: ""), for: .normal)
        forgotPasswordButtonOutlet.setTitle(NSLocalizedString("forgot_password", comment: ""), for: .normal)
        loginButtonOutlet.layer.cornerRadius = loginButtonOutlet.frame.height / 2
        signUpButtonOutlet.layer.cornerRadius = signUpButtonOutlet.frame.height / 2
        whiteBackgroundView.layer.cornerRadius = 10
    }
}

extension UIViewController {
    public func displayError(_ error: Error?, from function: StaticString = #function) {
        guard let error = error else { return }
        print("ⓧ Error in \(function): \(error.localizedDescription)")
        let message = "\(error.localizedDescription)\n\n Ocurred in \(function)"
        let errorAlertController = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        errorAlertController.addAction(UIAlertAction(title: "OK", style: .default))
        present(errorAlertController, animated: true, completion: nil)
    }
    
    
    
    
}

