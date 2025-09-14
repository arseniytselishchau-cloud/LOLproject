//
//  VideoView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 25.08.2025.
//

import Foundation
import AVFoundation
import UIKit

class VideoView: UIView{
    private var player: AVPlayer!
    private var playerLayer: AVPlayerLayer!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupVideo()
        setupView()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private func setupVideo(){
        guard let path = Bundle.main.url(forResource: "gankplankGen", withExtension: "mp4") else{
            print("No video")
            return
        }
        player = AVPlayer(url: path)

        playerLayer = AVPlayerLayer(player: player)
        playerLayer?.videoGravity = .resizeAspectFill
        playerLayer?.frame = bounds
        layer.addSublayer(playerLayer)
        NotificationCenter.default.addObserver(self, selector: #selector(loopVideo), name: .AVPlayerItemDidPlayToEndTime, object: player.currentItem)
        player?.play()
    }
    
    func setupView(){
        self.backgroundColor = .black.withAlphaComponent(0.1)
        self.layer.cornerRadius = 10
        clipsToBounds = true
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer?.frame = bounds
        playerLayer?.cornerRadius = self.layer.cornerRadius
    }
    
    @objc private func loopVideo(){
        player?.seek(to: .zero)
        player?.play()
    }
    
    deinit{
        NotificationCenter.default.removeObserver(self)
    }

}
