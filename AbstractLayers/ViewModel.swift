//
//  ViewModel.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import RxSwift

class ViewModel{
    weak var coordinator: AppCoordinatorProtocol?
    let disposeBag = DisposeBag()
    
    init(coordinator: AppCoordinatorProtocol) {
        self.coordinator = coordinator
    }
}
