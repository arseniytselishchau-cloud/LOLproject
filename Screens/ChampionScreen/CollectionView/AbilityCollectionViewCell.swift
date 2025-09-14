//
//  AbilityIconView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 21.08.2025.
//

import Foundation
import UIKit

class AbilityCollectionViewCell: CollectionViewCell{
    
    private let containerView: View = {
        let view = View()
        
        return view
    }()
    
    override func setupView() {
        clipsToBounds = true
        layer.borderColor = UIColor.black.cgColor
        layer.borderWidth = 2
    }
    
    override func arrangeSubviews() {
        addSubview(containerView)
    }
    
    override func setupConstraints() {
        containerView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
    }
}

extension AbilityCollectionViewCell{
    func configure(with view: View){
        containerView.subviews.forEach{$0.removeFromSuperview()}
        containerView.addSubview(view)
        
        view.snp.makeConstraints{
            $0.top.equalTo(containerView)
            $0.left.equalTo(containerView)
            $0.right.equalTo(containerView)
            $0.bottom.equalTo(containerView)
        }
    }
}
