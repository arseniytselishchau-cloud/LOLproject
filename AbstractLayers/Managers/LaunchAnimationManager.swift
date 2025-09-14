//
//  AnimationManager.swift
//  LOLProject
//
//  Created by Арсений Целищев on 20.08.2025.
//

import Foundation
import UIKit

protocol LaunchAnimationProtocol{
    func animateLaunchIconBeating(launchIcon: UIImageView)
}

final class LaunchAnimationManager:LaunchAnimationProtocol{
    
    func animateLaunchIconBeating(launchIcon: UIImageView){
        UIView.animate(withDuration: 0.6,delay: 0,options: [.autoreverse, .repeat] ,animations: {
            launchIcon.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        })
    }
}
