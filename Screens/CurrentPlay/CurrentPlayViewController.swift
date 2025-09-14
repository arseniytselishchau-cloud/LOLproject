//
//  CurrentPlayViewController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation

protocol CurrentPlayViewControllerProtocol{
    
}

final class CurrentPlayViewController: ViewController{
    
    var viewModel : CurrentPlayViewModelProtocol
    
    required init?(coder: NSCoder) {
        return nil
    }
   
    init(viewModel : CurrentPlayViewModelProtocol){
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.view.backgroundColor = .blue
    }
}
