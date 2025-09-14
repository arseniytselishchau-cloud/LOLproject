//
//  ChampionInfoView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 14.09.2025.
//

import Foundation
import UIKit

class ChampionInfoView: View{
    
    private let stackContainer: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        stack.distribution = .fillProportionally
        stack.spacing = 10
        stack.backgroundColor = .red
        
        return stack
    }()
    
    private let roleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let releaseDataLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let classLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let legacyClassLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let resourceLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let rangeTypeLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    private let adaptiveTypeLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.text = "Top"
        
        return label
    }()
    
    //MARK: -- Delete or full remake
    let coneCircleView = ConeView(frame: CGRect(origin: CGPoint(x: 0, y: 0), size: CGSize(width: 200, height: 200)))
    
    override func setupView() {
        coneCircleView.center = self.center
        coneCircleView.frame.origin = CGPoint(x: 200, y: 0)
    }
    
    override func arrangeSubviews() {
        //addSubview(stackContainer)
        addSubview(coneCircleView)
        stackContainer.addArrangedSubview(roleLabel)
        stackContainer.addArrangedSubview(releaseDataLabel)
        stackContainer.addArrangedSubview(classLabel)
        stackContainer.addArrangedSubview(legacyClassLabel)
        stackContainer.addArrangedSubview(resourceLabel)
        stackContainer.addArrangedSubview(rangeTypeLabel)
        stackContainer.addArrangedSubview(adaptiveTypeLabel)
    }
    
    override func setupConstraints() {
        
//        stackContainer.snp.makeConstraints{
//            $0.top.equalToSuperview()
//            $0.left.equalToSuperview()
//            $0.bottom.equalToSuperview()
//        }
        
        
    }
}
