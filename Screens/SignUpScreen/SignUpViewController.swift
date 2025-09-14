//
//  ViewController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import UIKit

class SignUpViewController: ViewController {
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    init(signUpViewModel: SignUpViewModel) {
        self.signUpViewModel = signUpViewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    var signUpViewModel : SignUpViewModel
    
    private let poroIcon = UIImageView.init(image: UIImage(named: "icons/poro"))
    
    private let mainText : UILabel = {
        let label = UILabel()
        label.text = "Poro check"
        label.textColor = .white
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 50)
        
        return label
    }()
    
    private let subText : UILabel = {
        let label = UILabel()
        label.text = "version 1.0"
        label.textColor = .white
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20)
        
        return label
    }()
    
    private let mailText : UILabel = {
        let label = UILabel()
        label.text = "Email"
        label.textColor = .white
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 12)
        
        return label
    }()
    
    private let mailField: TextField = {
        return TextField(leftImage: UIImage(systemName: "envelope")!, placeholder: "Mail", cornerRadius: 10)
    }()
    
    private let passwordText : UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.textColor = .white
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 12)
        
        return label
    }()
    
    private let passwordField: TextField = {
        let field =  TextField(leftImage: UIImage(systemName: "lock")!, placeholder: "Password", cornerRadius: 10)
        
        return field
    }()
    
    private let hidePasswordButton: EnlargedTouchAreaButton = {
        let button = EnlargedTouchAreaButton(offset: 20)
        button.setImage(UIImage(systemName: "eye"), for: .normal)
        button.tintColor = .lightGray
        return button
    }()
    
    private let rememberCheckBoxButton : EnlargedTouchAreaButton = {
        let button = EnlargedTouchAreaButton(offset: 20)
        button.setImage(UIImage(systemName: "square.fill"), for: .normal)
        button.tintColor = .white
        
        return button
    }()
    
    private let rememberMeText : UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .white
        label.text = "Remember me"
        return label
    }()
    
    private let forgotPasswordButton : UIButton = {
        let button = UIButton()
        button.setTitle("Forgot password?", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        return button
    }()
    
    private let signInButton: UIButton = {
        let button = UIButton()
        button.setTitle("Sign in", for: .normal)
        button.titleLabel?.textAlignment = .center
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 15)
        button.backgroundColor = .white
        button.layer.cornerRadius = 15
        return button
    }()
    
    private lazy var endEditingGesture: UITapGestureRecognizer = {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(didRecieveEndEditingGesture))
        gesture.cancelsTouchesInView = false
        
        return gesture
    }()

    
    func arrangeSubviews(){
        view.addSubview(mainText)
        view.addSubview(poroIcon)
        view.addSubview(subText)
        view.addSubview(mailText)
        view.addSubview(mailField)
        view.addSubview(passwordText)
        view.addSubview(passwordField)
        passwordField.addSubview(hidePasswordButton)
        view.addSubview(rememberCheckBoxButton)
        view.addSubview(rememberMeText)
        view.addSubview(forgotPasswordButton)
        view.addSubview(signInButton)
        
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        passwordField.textField.delegate = self
        mailField.textField.delegate = self
        
        view.addGestureRecognizer(endEditingGesture)
        arrangeSubviews()
        bind()
        setupConstraints()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    func bind(){
        rememberCheckBoxButton.rx.tap.asDriver().drive(onNext: { [weak self] _ in
            let image = self?.signUpViewModel.checkBoxTapped()
            self?.rememberCheckBoxButton.setImage(image, for: .normal)
        }).disposed(by: disposeBag)
        
        forgotPasswordButton.rx.tap.asDriver().drive(onNext: { [weak self] _ in
            self?.signUpViewModel.forgotPassword()
        }).disposed(by: disposeBag)
        
        signInButton.rx.tap.asDriver().drive(onNext: { [weak self] _ in
            self?.signUpViewModel.signIn()
        }).disposed(by: disposeBag)
        
        hidePasswordButton.rx.tap.asDriver().drive(onNext: { [weak self] _ in
            self?.passwordField.textField.isSecureTextEntry.toggle()
            self?.hidePasswordButton.setImage(self?.signUpViewModel.hidePasswordImageChange(), for: .normal)
        }).disposed(by: disposeBag)
    }
    
    func setupConstraints(){
        poroIcon.snp.makeConstraints{
            $0.centerX.equalToSuperview()
            $0.centerY.equalTo(view.safeAreaLayoutGuide.snp.top).inset(20)
            $0.size.equalTo(125)
        }
        mainText.snp.makeConstraints{
            $0.centerX.equalTo(poroIcon)
            $0.top.equalTo(poroIcon.snp.bottom).inset(-10)
        }
        
        subText.snp.makeConstraints{
            $0.centerX.equalTo(mainText)
            $0.top.equalTo(mainText.snp.bottom).inset(-10)
        }
        
        mailText.snp.makeConstraints{
            $0.left.equalToSuperview().inset(30)
            $0.top.equalTo(subText.snp.bottom).inset(-20)
        }
        
        mailField.snp.makeConstraints{
            $0.left.equalToSuperview().inset(30)
            $0.top.equalTo(mailText.snp.bottom).inset(-10)
            $0.right.equalToSuperview().inset(30)
            $0.height.equalTo(40)
        }
        
        passwordText.snp.makeConstraints{
            $0.left.equalToSuperview().inset(30)
            $0.top.equalTo(mailField.snp.bottom).inset(-20)
        }
        
        passwordField.snp.makeConstraints{
            $0.left.equalToSuperview().inset(30)
            $0.top.equalTo(passwordText.snp.bottom).inset(-10)
            $0.right.equalToSuperview().inset(30)
            $0.height.equalTo(40)
        }
        
        hidePasswordButton.snp.makeConstraints{
            $0.top.equalToSuperview().inset(5)
            $0.bottom.equalToSuperview().inset(5)
            $0.right.equalToSuperview().inset(5)
            $0.width.equalTo(25)
        }
        
        rememberCheckBoxButton.snp.makeConstraints{
            $0.top.equalTo(passwordField.snp.bottom).inset(-20)
            $0.height.equalTo(20)
            $0.width.equalTo(20)
            $0.left.equalTo(passwordField)
        }
        
        rememberMeText.snp.makeConstraints{
            $0.top.equalTo(rememberCheckBoxButton)
            $0.left.equalTo(rememberCheckBoxButton.snp.right).inset(-10)
        }
        
        forgotPasswordButton.snp.makeConstraints{
            $0.centerY.equalTo(rememberMeText)
            $0.right.equalTo(passwordField)
        }
        
        signInButton.snp.makeConstraints{
            $0.top.equalTo(rememberCheckBoxButton.snp.bottom).inset(-20)
            $0.left.equalTo(passwordField)
            $0.right.equalTo(passwordField)
            $0.height.equalTo(50)
        }

    }

    @objc private func didRecieveEndEditingGesture() {
        passwordField.textField.resignFirstResponder()
        mailField.textField.resignFirstResponder()
    }

}

extension SignUpViewController: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }
    
}
