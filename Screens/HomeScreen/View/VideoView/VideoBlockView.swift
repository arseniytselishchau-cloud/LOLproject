//
//  VideoBlock.swift
//  LOLProject
//
//  Created by Арсений Целищев on 25.08.2025.
//

import Foundation
import UIKit

class VideoBlockView: View {
    
    private let video : VideoViewContainer = {
        let view = VideoViewContainer()
        
        return view
    }()
    
    private let nameLabel : UILabel = {
        let label = UILabel()
        label.text = "Gankplank"
        label.font = UIFont.boldSystemFont(ofSize: 18)
        
        return label
    }()
    
    override func setupView() {
        super.setupView()
        
    }
    
    override func arrangeSubviews() {
        super.arrangeSubviews()
        
        addSubview(nameLabel)
        addSubview(video)
    }
    
    override func setupConstraints() {
        self.snp.makeConstraints{
            $0.height.equalTo(200)
        }
        
        nameLabel.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
        }
        
        video.snp.makeConstraints{
            $0.top.equalTo(nameLabel.snp.bottom).inset(-5)
            $0.left.equalTo(nameLabel).inset(3)
            $0.right.equalToSuperview().inset(3)
            $0.height.equalTo(150)
        }
    }
}
