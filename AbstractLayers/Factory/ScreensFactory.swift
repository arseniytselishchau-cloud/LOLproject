//
//  ScreensFactory.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

protocol ScreensFactoryProtocol{
    func produceHomeScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController,HomeViewModelProtocol)
    func produceCurrentPlayScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController, CurrentPlayViewModelProtocol)
    func produceSignUpScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController,signUpViewModelProtocol)
    func produceLaunchScreen(managerFactory: ManagerFactoryProtocol) -> (ViewController)
    func produceChampionScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController,ChampionViewModelProtocol)
    func produceTabBar(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (TabBarController)
}

final class ScreensFactory:ScreensFactoryProtocol{

    func produceLaunchScreen(managerFactory: ManagerFactoryProtocol) -> (ViewController) {
        return LaunchViewController(animationManager: managerFactory.launchAnimationManager)
    }
    
    func produceTabBar(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> TabBarController{
        let tabBar = TabBarController()
        tabBar.viewControllers = [
            produceTabBarHomeScreen(coordinator: coordinator, managerFactory: managerFactory),
            produceTabBarCurrentPlayScreen(coordinator: coordinator, managerFactory: managerFactory)
        ]
        return tabBar
    }
    
    func produceSignUpScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController, signUpViewModelProtocol) {
        let signUpViewModel = SignUpViewModel(coordinator: coordinator, managerFactory: managerFactory)
        let signUpViewController = SignUpViewController(signUpViewModel: signUpViewModel)
        return (signUpViewController, signUpViewModel)
    }
    
    func produceHomeScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController, HomeViewModelProtocol){
        let homeViewModel = HomeViewModel(coordinator: coordinator, managerFactory: managerFactory)
        let homeController = HomeViewController(viewModel: homeViewModel)
        return (homeController, homeViewModel)
    }
    
    func produceCurrentPlayScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController, CurrentPlayViewModelProtocol){
        let viewModel = CurrentPlayViewModel(coordinator: coordinator)
        let viewController = CurrentPlayViewController(viewModel: viewModel)
        return (viewController,viewModel)
    }
    
    func produceChampionScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> (ViewController, ChampionViewModelProtocol) {
        let viewModel = ChampionViewModel(coordinator: coordinator,managerFactory: managerFactory)
        let viewController = ChampionViewController(viewModel: viewModel)
        return (viewController,viewModel)
    }
}


private extension ScreensFactory{
    private func produceTabBarHomeScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> NavigationController{
        let navigationController = NavigationController(.init(image: UIImage(systemName: "square.and.arrow.up"), title: "home"))
        let homeViewModel = HomeViewModel(coordinator: coordinator, managerFactory: managerFactory)
        let homeController = HomeViewController(viewModel: homeViewModel)
        navigationController.pushViewController(homeController, animated: false)
        
        return navigationController
    }
    
    private func produceTabBarCurrentPlayScreen(coordinator: AppCoordinatorProtocol, managerFactory: ManagerFactoryProtocol) -> NavigationController{
        let navigationController = NavigationController(.init(image: UIImage(systemName: "square.and.arrow.up"), title: "current"))
        let currentViewModel = CurrentPlayViewModel(coordinator: coordinator)
        let currentController = CurrentPlayViewController(viewModel: currentViewModel)
        navigationController.pushViewController(currentController, animated: false)
        
        return navigationController
    }
}
