//
//  ChampionPowerCircle.swift
//  LOLProject
//
//  Created by Арсений Целищев on 14.09.2025.
//

import Foundation
import UIKit

class ConeView: UIView {
    
    let powerStatsDictionary = [1,1,1,2,3]
    let iconNames = ["icons/defense","icons/crowdControlWhite","icons/mobility","icons/survival","icons/damage"]
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCones()
        addDividingCircles()
        addIcons()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupCones()
        addDividingCircles()
    }

    private func setupCones() {
        let center = CGPoint(x: bounds.midX, y: bounds.midY)
        let radius: CGFloat = bounds.width / 3
        let numberOfCones = 5
        let angleStep = CGFloat(2 * Double.pi) / CGFloat(numberOfCones)

        let rotationOffset = -CGFloat.pi / 2
        for i in 0..<numberOfCones {
            let startAngle = angleStep * CGFloat(i) + rotationOffset
            let endAngle = angleStep * CGFloat(i + 1) + rotationOffset

            let coneLayer = createConeLayer(center: center, radius: radius, startAngle: startAngle, endAngle: endAngle,color: UIColor(red: 0, green: 0, blue: 139/255, alpha: 0.5).cgColor)
            
            layer.addSublayer(coneLayer)
        }
        
        for (i,stat) in powerStatsDictionary.enumerated() {
            let startAngle = angleStep * CGFloat(i) + rotationOffset
            let endAngle = angleStep * CGFloat(i + 1) + rotationOffset
            
            let radiuschange: Float
            
            switch stat {
            case 1:
                radiuschange = 0.33
            case 2:
                radiuschange = 0.66
                
            case 3:
                radiuschange = 1
            default:
                radiuschange = 0
            }
            
            let coneLayer = createConeLayer(center: center, radius: radius*CGFloat(radiuschange), startAngle: startAngle, endAngle: endAngle,color: UIColor.systemCyan.cgColor)
            
            layer.addSublayer(coneLayer)
        }
    }

    private func createConeLayer(center: CGPoint, radius: CGFloat, startAngle: CGFloat, endAngle: CGFloat,color: CGColor) -> CAShapeLayer {
        let path = UIBezierPath()
        
        path.move(to: center)
        
        let startPoint = CGPoint(
            x: center.x + radius * cos(startAngle),
            y: center.y + radius * sin(startAngle)
        )
        let endPoint = CGPoint(
            x: center.x + radius * cos(endAngle),
            y: center.y + radius * sin(endAngle)
        )
        
        path.addLine(to: startPoint)
        path.addArc(withCenter: center, radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: true)
        path.addLine(to: center)
        
        let coneLayer = CAShapeLayer()
        coneLayer.path = path.cgPath
        coneLayer.fillColor = color
        coneLayer.strokeColor = UIColor.black.cgColor
        coneLayer.lineWidth = 5.0

        return coneLayer
    }

    private func addDividingCircles() {
        let center = CGPoint(x: bounds.midX, y: bounds.midY)
        let radius: CGFloat = bounds.width / 3

        let firstCircleRadius = radius * 2 / 3
        let firstCircleLayer = createCircleLayer(center: center, radius: firstCircleRadius)
        layer.addSublayer(firstCircleLayer)

        let secondCircleRadius = radius * 1 / 3
        let secondCircleLayer = createCircleLayer(center: center, radius: secondCircleRadius)
        layer.addSublayer(secondCircleLayer)
    }

    private func createCircleLayer(center: CGPoint, radius: CGFloat) -> CAShapeLayer {
        let path = UIBezierPath(arcCenter: center, radius: radius, startAngle: 0, endAngle: CGFloat(2 * Double.pi), clockwise: true)

        let circleLayer = CAShapeLayer()
        circleLayer.path = path.cgPath
        circleLayer.fillColor = UIColor.clear.cgColor
        circleLayer.strokeColor = UIColor.black.cgColor
        circleLayer.lineWidth = 5.0

        return circleLayer
    }
    
    private func addIcons() {
            let center = CGPoint(x: bounds.midX, y: bounds.midY)
            let radius: CGFloat = bounds.width / 3
            let numberOfIcons = iconNames.count
            let angleStep = CGFloat(2 * Double.pi) / CGFloat(numberOfIcons)
            let iconOffset: CGFloat = 20

            let rotationOffset = -CGFloat.pi / 4

            for i in 0..<numberOfIcons {
                let angle = angleStep * CGFloat(i) + rotationOffset
                
                let iconPosition = CGPoint(
                    x: center.x + (radius + iconOffset) * cos(angle),
                    y: center.y + (radius + iconOffset) * sin(angle)
                )
                
                let imageView = UIImageView()
                imageView.image = UIImage(named: iconNames[i])
                imageView.frame = CGRect(x: 0, y: 0, width: 20, height: 20)
                imageView.center = iconPosition

                addSubview(imageView)
            }
        }
}
