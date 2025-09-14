//
//  SignUpViewModel.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

protocol signUpViewModelProtocol {
    func checkBoxTapped() -> UIImage
    func forgotPassword()
    func signIn()
}

final class SignUpViewModel: ViewModel,signUpViewModelProtocol{
    init(coordinator: AppCoordinatorProtocol,managerFactory:ManagerFactoryProtocol){
        super.init(coordinator: coordinator)
    }
    
    var checkBoxState = false
    
    func checkBoxTapped() -> UIImage {
        checkBoxState.toggle()
        
        if checkBoxState{
            return UIImage(systemName: "checkmark.square.fill")!
        } else{
            return UIImage(systemName: "square.fill")!
        }
    }
    
    func forgotPassword(){
        print("forgot password")
    }
    
    func signIn() {
        coordinator?.signUpPassed()
    }
    
    var passwordImageState = false
    
    func hidePasswordImageChange() -> UIImage{
        passwordImageState.toggle()
        if passwordImageState {
            return UIImage(systemName: "eye.slash")!
        } else {
            return UIImage(systemName: "eye")!
        }
    }
}
