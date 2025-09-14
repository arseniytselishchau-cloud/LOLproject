//
//  TextField.swift
//  LOLProject
//
//  Created by Арсений Целищев on 15.08.2025.
//

import Foundation
import UIKit

class TextField : UIView{
    
    init(leftImage: UIImage, placeholder: String, cornerRadius: Int) {
        leftImageSet = leftImage
        self.placeholder = placeholder
        self.cornerRadius = cornerRadius
        
        super.init(frame: .zero)
        setupView()
        arrangeSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    var leftImageSet : UIImage
    var placeholder : String
    var cornerRadius : Int
    
    let textField : UITextField = {
        let field = UITextField()
        return field
    }()
    
    let leftImage : UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "square")
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    func setupView(){
        self.backgroundColor = .white
        self.layer.cornerRadius = CGFloat(cornerRadius)
        leftImage.image = leftImageSet
        textField.placeholder = placeholder
    }
    
    func arrangeSubviews(){
        self.addSubview(textField)
        self.addSubview(leftImage)
    }
    
    func setupConstraints(){
        
        leftImage.snp.makeConstraints{
            $0.left.equalToSuperview().inset(10)
            $0.width.equalTo(25)
            $0.height.equalTo(25)
            $0.centerY.equalToSuperview()
        }
        
        textField.snp.makeConstraints{
            $0.top.equalTo(leftImage)
            $0.left.equalTo(leftImage.snp.right).inset(-10)
            $0.right.equalTo(self.safeAreaLayoutGuide.snp.right).inset(33)
            $0.bottom.equalTo(leftImage)
        }
    }

}


