//
//  AbilityIconView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 21.08.2025.
//

import Foundation
import UIKit

class AbilityIconView : View{
    
    init(abilityModel: AbilityProtocol){
        self.abilityModel = abilityModel
        super.init()
        setupViewComponents()
    }
    
    private var abilityModel: AbilityProtocol
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private let abilityLetterLabel : UILabel = {
        let label = UILabel()
        
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 20)
        label.layer.borderColor = UIColor.black.cgColor
        label.layer.borderWidth = 1
        label.backgroundColor = .black
        
        return label
    }()
    
    private let abilityImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleToFill
        return imageView
    }()
    
    override func setupView() {
        
    }
    
    private func setupViewComponents(){
        abilityLetterLabel.text = abilityModel.letter
        abilityImageView.image = abilityModel.image
    }
    
    override func arrangeSubviews() {
        addSubview(abilityImageView)
        abilityImageView.addSubview(abilityLetterLabel)
    }
    
    override func setupConstraints() {
        abilityImageView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
        
        abilityLetterLabel.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
        }
    }
}

extension AbilityIconView{
    func returnAbilityModel() -> AbilityProtocol{
        return abilityModel
    }
}
