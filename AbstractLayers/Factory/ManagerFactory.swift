//
//  ManagerFactory.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
protocol ManagerFactoryProtocol{
    var launchAnimationManager : LaunchAnimationProtocol {get}
}

final class ManagerFactory: ManagerFactoryProtocol{
    
    var launchAnimationManager: LaunchAnimationProtocol = LaunchAnimationManager()
    
}
