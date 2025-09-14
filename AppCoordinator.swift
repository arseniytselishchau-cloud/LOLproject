//
//  AppCoordinator.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

protocol AppCoordinatorProtocol: AnyObject{
    func presentCurrentPlayScreen()
    func signUpPassed()
    func presentChampionScreen()
}

final class AppCoordinator: AppCoordinatorProtocol {
    
    private let window : UIWindow?
    private let screensFactory : ScreensFactoryProtocol
    private let managerFactory : ManagerFactoryProtocol
    
    init(window: UIWindow?,screensFactory: ScreensFactoryProtocol,managerFactory: ManagerFactoryProtocol) {
        self.window = window
        self.screensFactory = screensFactory
        self.managerFactory = managerFactory
    }
    
    private(set) lazy var navigationController: UINavigationController? = {
        let tabBar = screensFactory.produceTabBar(coordinator: self, managerFactory: managerFactory)
        let navigator = UINavigationController(rootViewController: tabBar)
        navigator.isNavigationBarHidden = true
        return navigator
    }()
    
    private(set) lazy var signUpNavigationController: UINavigationController? = {
        let (signUpViewController,_) = screensFactory.produceSignUpScreen(coordinator: self, managerFactory: managerFactory)
        let navigator = UINavigationController(rootViewController: signUpViewController)
        navigator.isNavigationBarHidden = true
        return navigator
    }()
    
    func signUpPassed(){
        window?.rootViewController = navigationController
    }
    
    func presentLaunchScreen(){
        let launchController = screensFactory.produceLaunchScreen(managerFactory: managerFactory)
        navigationController?.pushViewController(launchController, animated: true)
    }
    
    func presentHomeScreen(){
        var (homeController, homeViewModel) = screensFactory.produceHomeScreen(coordinator: self, managerFactory: managerFactory)
        homeViewModel.nextScreen = { [weak self] in
            self?.presentCurrentPlayScreen()
        }
        navigationController?.present(homeController, animated: true)
    }
    
    func presentCurrentPlayScreen(){
        let (currentPlayViewController,_) = screensFactory.produceCurrentPlayScreen(coordinator: self, managerFactory: managerFactory)
        navigationController?.present(currentPlayViewController, animated: true)
    }
    
    func presentChampionScreen(){
        let (viewController, viewModel) = screensFactory.produceChampionScreen(coordinator: self, managerFactory: managerFactory)
        navigationController?.present(viewController,animated: true)
    }
    
    func pushSignUpScreen(){
        let (signUpViewController,_) = screensFactory.produceSignUpScreen(coordinator: self, managerFactory: managerFactory)
        navigationController?.pushViewController(signUpViewController, animated: true)
    }
    
    func start(){
        window?.rootViewController = signUpNavigationController
        window?.makeKeyAndVisible()
    }
}
