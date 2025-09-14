//
//  GradientAbilityInfoView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 17.08.2025.
//

import Foundation

import UIKit

class GradientAbilityInfoView: View {

    let animatedView = UIView()
    let gradientLayer = CAGradientLayer()
    
    override func setupView() {
        
        addSubview(animatedView)
        gradientLayer.colors = [UIColor.red.cgColor,UIColor.blue.withAlphaComponent(0.5).cgColor,UIColor.white.cgColor,UIColor.black.cgColor]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        animatedView.layer.addSublayer(gradientLayer)
        animatedView.layer.cornerRadius = 15
        gradientLayer.cornerRadius = 15
        let animationPoint = CABasicAnimation(keyPath: "startPoint")
        animationPoint.fromValue = CGPoint(x: 0, y: 0)
        animationPoint.toValue = CGPoint(x: 1, y: 1)
        animationPoint.duration = 4
        animationPoint.fillMode = .forwards
        animationPoint.isRemovedOnCompletion = false
        animationPoint.autoreverses = true
        animationPoint.repeatCount = Float.infinity

        gradientLayer.add(animationPoint, forKey: "colorAnimation")
    }
    
    override func arrangeSubviews() {
    
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = animatedView.bounds
        animatedView.layer.cornerRadius = 15
        gradientLayer.cornerRadius = 15
    }
    
    override func setupConstraints() {
        animatedView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
    }

}
