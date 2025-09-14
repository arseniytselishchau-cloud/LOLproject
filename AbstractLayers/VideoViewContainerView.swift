//
//  AbilityVideo.swift
//  LOLProject
//
//  Created by Арсений Целищев on 13.09.2025.
//

import Foundation
import AVFoundation
import UIKit

class VideoViewContainerView: View{
    
    init(pathResource: String) {
        self.pathResource = pathResource
        super.init()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private var pathResource : String
    
    private lazy var url = Bundle.main.url(forResource: pathResource, withExtension: "mp4")
    
    private lazy var videoPlayer: AVPlayer = {
        let player = AVPlayer(url: url!)
        
        return player
    }()
    
    private lazy var videoPlayerLayer : AVPlayerLayer = {
        let playerLayer = AVPlayerLayer(player: videoPlayer)
        playerLayer.videoGravity = .resizeAspectFill
        playerLayer.frame = videoContainer.bounds
        return playerLayer
    }()
    
    private let videoContainer: View = {
       let view = View()
        view.clipsToBounds = true
        view.backgroundColor = .black.withAlphaComponent(0.1)
        view.layer.cornerRadius = 10
        return view
    }()
    
    override func setupView() {
        NotificationCenter.default.addObserver(self, selector: #selector(loopVideo), name: .AVPlayerItemDidPlayToEndTime, object: videoPlayer.currentItem)
        videoPlayer.play()
        backgroundColor = .black
        layer.cornerRadius = videoContainer.layer.cornerRadius
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 2
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.8
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        videoPlayerLayer.frame = videoContainer.bounds
        videoPlayerLayer.cornerRadius = videoContainer.layer.cornerRadius
    }
    
    @objc private func loopVideo(){
        videoPlayer.seek(to: .zero)
        videoPlayer.play()
    }
    
    override func arrangeSubviews() {
        videoContainer.layer.addSublayer(videoPlayerLayer)
        addSubview(videoContainer)
    }
    
    deinit{
        print("deinit video")
        NotificationCenter.default.removeObserver(self)
    }
    
    override func setupConstraints() {
        videoContainer.snp.makeConstraints{
            $0.edges.equalToSuperview()
        }
    }
}

extension VideoViewContainerView {
    func setNewVideoPath(path: String){
        guard let url = Bundle.main.url(forResource: path, withExtension: "mp4")else{
            print("No video")
            return
        }
        videoPlayer.replaceCurrentItem(with: AVPlayerItem(url: url))
        NotificationCenter.default.addObserver(self, selector: #selector(loopVideo), name: .AVPlayerItemDidPlayToEndTime, object: videoPlayer.currentItem)
        videoPlayer.seek(to: .zero)
    }
}
