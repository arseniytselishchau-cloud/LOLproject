//
//  VideoViewContainer.swift
//  LOLProject
//
//  Created by Арсений Целищев on 25.08.2025.
//

import Foundation
import UIKit

class VideoViewContainer: View{
    
    private let videoView : VideoView = {
       let videoView = VideoView()
        return videoView
    }()
    
    override func setupView() {
        super.setupView()
        
        backgroundColor = .blue
        layer.cornerRadius = videoView.layer.cornerRadius
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 2
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.8
    }
    
    override func arrangeSubviews() {
        super.arrangeSubviews()
        
        addSubview(videoView)
    }
    
    override func setupConstraints() {
        //super.setupConstraints()
        
        videoView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.height.equalTo(150)
        }
    }
    
    
}
