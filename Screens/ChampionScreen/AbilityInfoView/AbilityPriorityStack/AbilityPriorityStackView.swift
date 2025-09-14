//
//  AbilityPriorityStackView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 17.08.2025.
//

import Foundation
import UIKit

class AbilityPriorityStackView: View {
    
    init(abilitiesArray: Array<AbilityIconView>){
        self.abilitiesArray = abilitiesArray
        super.init()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private var abilitiesArray : Array<AbilityIconView>
    
    private let abilityStack : UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.spacing = 2
        stack.layer.borderColor = UIColor.black.cgColor
        stack.layer.borderWidth = 2
        stack.alignment = .fill
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.backgroundColor = .black
        
        return stack
    }()
    
    override func setupView(){
        
    }
    
    override func arrangeSubviews(){
        addSubview(abilityStack)
        for abilityIconView in abilitiesArray {
            abilityStack.addArrangedSubview(abilityIconView)
        }
    }
    
    override func setupConstraints(){
        abilityStack.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.bottom.equalToSuperview()
            $0.right.equalToSuperview()
        }
    }
}
