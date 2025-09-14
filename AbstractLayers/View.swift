//
//  View.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

class View: UIView {
    
    init() {
        super.init(frame: .zero)
        
        setupView()
        arrangeSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        setupView()
        arrangeSubviews()
        setupConstraints()
    }
    
    func setupView() {
        backgroundColor = .clear
    }
    
    func arrangeSubviews() {  }
    
    func setupConstraints() {  }
    
}
