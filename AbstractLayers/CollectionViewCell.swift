//
//  CollectionViewCell.swift
//  LOLProject
//
//  Created by Арсений Целищев on 11.09.2025.
//

import Foundation
import UIKit

class CollectionViewCell: UICollectionViewCell {
    
    class var cellReuseIdentifier: String {
        String(describing: self)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        setupView()
        arrangeSubviews()
        setupConstraints()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupView()
        arrangeSubviews()
        setupConstraints()
    }

    func setupView() {
        backgroundColor = .clear
        contentView.isUserInteractionEnabled = true
    }
        
    func arrangeSubviews() {  }
    
    func setupConstraints() {  }
}
