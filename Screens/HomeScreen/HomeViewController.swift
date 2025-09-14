//
//  HomeViewController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 10.08.2025.
//

import Foundation
import UIKit
import RxSwift
import RxCocoa
import SnapKit
import AVFoundation

final class HomeViewController: ViewController{
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    init(viewModel: HomeViewModelProtocol){
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.view.backgroundColor = .white
    }
    
    var viewModel : HomeViewModelProtocol
    
    private let scrollView : UIScrollView = {
        let scroll = UIScrollView()
        scroll.alwaysBounceVertical = true
        scroll.alwaysBounceHorizontal = false
        
        return scroll
    }()
    
    private let stackView : UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .fill
        
        return stack
    }()
    
    private let searchView : HomeSearchView = {
        let view = HomeSearchView()
        return view
    }()
    
    private let videoBlock: VideoBlockView = {
        let view = VideoBlockView()
        return view
    }()
    
    //MARK: -- remove gestures to ViewController subcluss
    
    private lazy var endEditingGesture: UITapGestureRecognizer = {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(didRecieveEndEditingGesture))
        gesture.cancelsTouchesInView = false
        
        return gesture
    }()
    
    private lazy var championBlockGesture: UITapGestureRecognizer = {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(moveToChampionScreen))
        gesture.cancelsTouchesInView = false
        
        return gesture
    }()
    
    func arrangeSubviews(){
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)
        stackView.addArrangedSubview(searchView)
        stackView.addArrangedSubview(videoBlock)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchView.searchField.textField.delegate = self
        
        arrangeSubviews()
        setupConstraints()
        addGestureRecognizers()
        bind()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
    }
    
    func bind(){
        
    }
    
    func addGestureRecognizers(){
        view.addGestureRecognizer(endEditingGesture)
        videoBlock.addGestureRecognizer(championBlockGesture)
    }
    
    func setupConstraints(){
        scrollView.snp.makeConstraints{
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            $0.left.equalTo(view.safeAreaLayoutGuide.snp.left).inset(10)
            $0.right.equalTo(view.safeAreaLayoutGuide.snp.right).inset(10)
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        
        stackView.snp.makeConstraints{
            $0.top.equalTo(scrollView.contentLayoutGuide.snp.top)
            $0.bottom.equalTo(scrollView.contentLayoutGuide.snp.bottom)
            $0.left.equalTo(scrollView.contentLayoutGuide.snp.left)
            $0.right.equalTo(scrollView.contentLayoutGuide.snp.right)
            $0.width.equalTo(scrollView.frameLayoutGuide.snp.width)
        }
        
        searchView.snp.makeConstraints{
            $0.height.equalTo(100)
        }
        
    }
    
    @objc private func didRecieveEndEditingGesture() {
        searchView.searchField.textField.resignFirstResponder()
    }
    
    @objc private func moveToChampionScreen(){
        viewModel.onChampionScreen()
    }
}

extension HomeViewController: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }
}
    
