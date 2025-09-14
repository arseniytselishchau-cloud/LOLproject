//
//  AbilityInfoView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 17.08.2025.
//

import Foundation
import UIKit

class AbilityInfoView: View {
    
    var currentAbilityModel: AbilityProtocol = Ability() {
        didSet {
            abilityImageView.image = currentAbilityModel.image
            abilityInfoLabel.attributedText = currentAbilityModel.info
            abilityNameLabel.text = currentAbilityModel.name
            abilityVideo.setNewVideoPath(path: currentAbilityModel.videoPath)
            
            //MARK: -- change way of building/changing stack
            
            while let firstSubview = additionalAbilityInfoStack.arrangedSubviews.first {
                additionalAbilityInfoStack.removeArrangedSubview(firstSubview)
                firstSubview.removeFromSuperview()
            }
            for additionalInfo in currentAbilityModel.additionalInfo {
                let label = UILabel()
                label.textColor = .black
                label.font = UIFont.systemFont(ofSize: 13, weight: UIFont.Weight.black)
                label.text = additionalInfo
                label.numberOfLines = 0
                additionalAbilityInfoStack.addArrangedSubview(label)
            }
        }
    }
    
    var abilityNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 20)
        label.textAlignment = .center
        
        return label
    }()
    
    var abilityImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.layer.borderWidth = 2
        imageView.layer.borderColor = UIColor.black.cgColor
        
        return imageView
    }()
    
    var abilityInfoLabel: UILabel = {
        let label = UILabel()
        
        label.numberOfLines = 0
        label.lineBreakMode = .byClipping
        
        return label
    }()
    
    private let gradientView : GradientAbilityInfoView = {
        let view = GradientAbilityInfoView()
        
        return view
    }()
    
    private let backgroundView : UIView = {
        let view = UIView()
        
        view.backgroundColor = .lightGray
        view.layer.borderColor = UIColor.black.cgColor
        view.layer.borderWidth = 2
        view.layer.cornerRadius = 15
        
        return view
    }()
    
    private let abilityVideo: VideoViewContainerView = {
        let videoView = VideoViewContainerView(pathResource: "gankplankGen")
        
        return videoView
    }()
    
    private let additionalAbilityInfoStack : UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fillEqually
        
        return stack
    }()
    
    override func setupView() {
        abilityImageView.image = currentAbilityModel.image
        abilityInfoLabel.attributedText = currentAbilityModel.info
        abilityNameLabel.text = currentAbilityModel.name
    }
    
    override func arrangeSubviews() {
        addSubview(gradientView)
        addSubview(backgroundView)
        backgroundView.addSubview(abilityImageView)
        backgroundView.addSubview(additionalAbilityInfoStack)
        backgroundView.addSubview(abilityInfoLabel)
        backgroundView.addSubview(abilityNameLabel)
        backgroundView.addSubview(abilityVideo)
    }
    
    override func setupConstraints() {
        
        gradientView.snp.makeConstraints{
            $0.edges.equalToSuperview()
        }
        
        backgroundView.snp.makeConstraints{
            $0.top.equalTo(gradientView).inset(3)
            $0.left.equalTo(gradientView).inset(3)
            $0.right.equalTo(gradientView).inset(3)
            $0.bottom.equalTo(gradientView).inset(3)
        }
        
        abilityImageView.snp.makeConstraints{
            $0.top.equalToSuperview().inset(10)
            $0.right.equalToSuperview().inset(10)
            $0.size.equalTo(80)
        }
        
        abilityNameLabel.snp.makeConstraints{
            $0.top.equalTo(abilityImageView.snp.top)
            $0.left.equalToSuperview().inset(10)
            $0.right.equalTo(abilityImageView.snp.left).inset(-20)
        }
        
        additionalAbilityInfoStack.snp.makeConstraints{
            $0.top.equalTo(abilityNameLabel.snp.bottom).inset(-5)
            $0.left.equalToSuperview().inset(5)
            $0.right.equalTo(abilityImageView.snp.left).inset(-5)
            $0.bottom.equalTo(abilityInfoLabel.snp.top).inset(-5)
        }
        
        
        abilityInfoLabel.snp.makeConstraints{
            $0.top.equalTo(abilityImageView.snp.bottom).inset(-10)
            $0.left.equalToSuperview().inset(10)
            $0.right.equalToSuperview().inset(10)
        }
        
        abilityVideo.snp.makeConstraints{
            $0.top.equalTo(abilityInfoLabel.snp.bottom).inset(-10)
            $0.left.equalToSuperview().inset(10)
            $0.right.equalToSuperview().inset(10)
            $0.height.equalTo(240)
            $0.bottom.equalToSuperview().inset(10)
        }
    }
}

