//
//  Ability.swift
//  LOLProject
//
//  Created by Арсений Целищев on 12.08.2025.
//

import Foundation
import UIKit

protocol AbilityProtocol{
    var name: String { get }
    var info: NSMutableAttributedString { get }
    var image: UIImage { get }
    var letter: String { get }
    var additionalInfo: Array<String> {get}
    var videoPath: String { get }
}

struct Ability : AbilityProtocol{
    let name: String
    let info: NSMutableAttributedString
    let image: UIImage
    let letter: String
    let videoPath: String
    var additionalInfo: Array<String>
    
    init(name: String = "", info: NSMutableAttributedString = NSMutableAttributedString(string: ""), image: UIImage = UIImage(named: "abilityIcons/gpQ")!, letter: String = "", videoPath: String = "gpQ", additionalInfo: Array<String> = [("")]) {
        self.name = name
        self.info = info
        self.image = image
        self.letter = letter
        self.videoPath = videoPath
        self.additionalInfo = additionalInfo
    }
}
