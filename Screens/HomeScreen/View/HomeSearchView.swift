//
//  NavBarLeftView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

class HomeSearchView : View{

    private let mainLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = "Welcome"
        label.font = UIFont.systemFont(ofSize: 20)
        
        return label
    }()
    
    private let subLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = "Have a good day!"
        label.font = UIFont.systemFont(ofSize: 15)
        return label
    }()
    
    let searchField : TextField = {
        let field = TextField(leftImage: UIImage(systemName: "magnifyingglass")!, placeholder: "Search..", cornerRadius: 10)
        field.backgroundColor = .gray.withAlphaComponent(0.1)
        field.leftImage.tintColor = .gray.withAlphaComponent(1)
        
        return field
    }()
    
    override func setupView() {
        super.setupView()

    }
    
    override func arrangeSubviews(){
        super.arrangeSubviews()
        
        self.addSubview(mainLabel)
        self.addSubview(subLabel)
        self.addSubview(searchField)
    }
    
    override func setupConstraints(){
        super.setupConstraints()
            
        mainLabel.snp.makeConstraints{
            $0.left.equalToSuperview()
            $0.top.equalToSuperview()
        }
        subLabel.snp.makeConstraints{
            $0.left.equalTo(mainLabel)
            $0.top.equalTo(mainLabel.snp.bottom).inset(-10)
        }
        
        searchField.snp.makeConstraints{
            $0.left.equalTo(subLabel)
            $0.top.equalTo(subLabel.snp.bottom).inset(-10)
            $0.right.equalToSuperview()
            $0.height.equalTo(40)
        }
    }
}
