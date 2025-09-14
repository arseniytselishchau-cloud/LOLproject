//
//  HomeViewModel.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation

protocol HomeViewModelProtocol {
    func getSummoner()
    func onCurrentPlayScreen()
    func onChampionScreen()
    var nextScreen : (() -> Void)? {get set}
}

final class HomeViewModel: ViewModel, HomeViewModelProtocol{
    var nextScreen: (() -> Void)?
    
    
    init(coordinator: AppCoordinatorProtocol,managerFactory:ManagerFactoryProtocol){
        super.init(coordinator: coordinator)
    }
    
    func getSummoner() {
        
    }
    
    func onCurrentPlayScreen(){
        coordinator?.presentCurrentPlayScreen()
    }
    
    func onChampionScreen(){
        coordinator?.presentChampionScreen()
    }
}
