//
//  LaunchViewController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit
import os
import SnapKit

final class LaunchViewController:ViewController{
    
    var animationManager : LaunchAnimationProtocol
    private let launchIcon = UIImageView.init(image: UIImage(named: "icons/heartIcon"))
    
    init(animationManager: LaunchAnimationProtocol){
        self.animationManager = animationManager
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        nil
    }
    
    private var launchText : UITextField = {
        let text = UITextField()
        text.textColor = .white
        text.text = "Example Text"
        text.font = .boldSystemFont(ofSize: 35)
        return text
    }()
    
    private func arrangeSubviews(){
        view.addSubview(launchText)
        view.addSubview(launchIcon)
    }
    
    private func setupConstraints(){
        launchIcon.snp.makeConstraints{
            $0.center.equalToSuperview()
            $0.size.equalTo(125)
        }
        
        launchText.snp.makeConstraints{
            $0.centerX.equalToSuperview()
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(40)
        }
    }
    
    func animate(){
        animationManager.animateLaunchIconBeating(launchIcon: launchIcon)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        arrangeSubviews()
        setupConstraints()
        animate()
    }
}
