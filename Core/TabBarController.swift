//
//  TabBarController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 15.08.2025.
//

import Foundation
import UIKit

final class TabBarController: UITabBarController{
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        setupTabBarAppearance()
        setupTabBar()
    }
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        
        setupTabBarAppearance()
        setupTabBar()
    }
    
    func setupTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.backgroundColor = .black
        appearance.shadowImage = UIImage()
        appearance.shadowColor = nil
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        
    }
    
    func setupTabBar() {
        tabBar.tintColor = .white
        tabBar.unselectedItemTintColor = .white
        tabBar.backgroundColor = .black
        tabBar.overrideUserInterfaceStyle = .light
    }
}
