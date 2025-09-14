//
//  NavigationController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit

class NavigationController: UINavigationController {
    
    private var tabBarConfiguration: TabBarItemConfiguration?
    
    convenience init(_ tabBarItemConfiguration: TabBarItemConfiguration?) {
        self.init()
        self.tabBarConfiguration = tabBarItemConfiguration
        
        setupTabBarItem()
        //setupNavBarAppearance()
    }
    
    func setupTabBarItem() {
        tabBarItem = UITabBarItem(title: tabBarConfiguration?.title, image: tabBarConfiguration?.image, selectedImage: tabBarConfiguration?.image)
    }
    
    func setupNavBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.shadowColor = nil
        appearance.shadowImage = UIImage()
        appearance.backgroundColor = .black
        navigationBar.standardAppearance = appearance
        navigationBar.compactAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.compactScrollEdgeAppearance = appearance
    }
}

extension NavigationController {
    
    struct TabBarItemConfiguration {
        let image: UIImage?
        let title: String?
    }
}
