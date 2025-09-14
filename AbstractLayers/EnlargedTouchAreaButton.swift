//
//  EnlargedTouchAreaButton.swift
//  LOLProject
//
//  Created by Арсений Целищев on 01.09.2025.
//

import Foundation
import UIKit

class EnlargedTouchAreaButton: UIButton {
    
    init(offset: CGFloat){
        self.offset = offset
        super.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private var offset : CGFloat
    
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        return bounds.insetBy(dx: -offset, dy: -offset).contains(point)
    }
}
