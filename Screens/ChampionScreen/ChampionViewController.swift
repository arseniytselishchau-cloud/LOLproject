//
//  ChampionViewController.swift
//  LOLProject
//
//  Created by Арсений Целищев on 13.08.2025.
//

import Foundation
import UIKit
import RxSwift
import RxCocoa

class ChampionViewController: ViewController{
    
    init(viewModel: ChampionViewModelProtocol){
        self.viewModel = viewModel
        viewModel.setAbilityArrayData()
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    private var viewModel : ChampionViewModelProtocol
    
    private let championImage : UIImageView = {
        let image = UIImageView.init(image: UIImage(named: "champions/Gangplank"))
        
        image.contentMode = .scaleToFill
        image.layer.shadowOffset = CGSize(width: 0, height: 0)
        image.layer.shadowRadius = 2
        image.layer.shadowColor = UIColor.black.cgColor
        image.layer.shadowOpacity = 0.8
        image.layer.borderWidth = 2
        image.layer.borderColor = UIColor.black.cgColor
        
        return image
    }()
    
    private let championImageBorder : UIImageView = {
        let image = UIImageView.init(image: UIImage(named: "iconBorders/IconBorder"))
        image.tintColor = .black
        return image
    }()
    
    private let championNameLabel: UILabel = {
        let label = UILabel()
        
        label.text = "Gangplank"
        label.textColor = .white
        label.textAlignment = .center
        label.font = UIFont.boldSystemFont(ofSize: 20)
        
        return label
    }()
    
    private let backgroundImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "background/backgroundImage")
        
        return imageView
    }()
    
    private lazy var abilityInfoView: AbilityInfoView = {
        let view = AbilityInfoView()
        view.isHidden = true
        
        return view
    }()
    
    private lazy var abilityCollectionView : AbilityCollectionView = {
        let collection = AbilityCollectionView()
        
        collection.didSelectItem = { [weak self] indexPath in
            self?.viewModel.changeCurrentModel(indexPath)
            self?.abilityInfoView.isHidden = false
        }
        return collection
    }()
    
    private lazy var tapOutsideInfoViewGesture : UITapGestureRecognizer = {
        let gesture = UITapGestureRecognizer(target: self, action: #selector(handleTapOutside(_:)))
        gesture.cancelsTouchesInView = false
        
        return gesture
    }()
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = true
        scrollView.alwaysBounceVertical = true
        scrollView.alwaysBounceHorizontal = false
        
        return scrollView
    }()
    
    private let scrollViewContainer : View = {
        let container = View()
        
        return container
    }()
    
    private let championOveralInfoView : ChampionInfoView = {
        let view = ChampionInfoView()
        
        return view
    }()
    
    func arrangeSubviews(){
        view.addSubview(backgroundImageView)
        view.addSubview(scrollView)
        scrollViewContainer.addSubview(championImage)
        scrollViewContainer.addSubview(championImageBorder)
        scrollViewContainer.addSubview(championNameLabel)
        scrollViewContainer.addSubview(abilityCollectionView)
        scrollViewContainer.addSubview(championOveralInfoView)
        scrollViewContainer.addSubview(abilityInfoView)
        scrollView.addSubview(scrollViewContainer)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupView()
        arrangeSubviews()
        bind()
        setupConstraints()
    }
    
    func setupView(){
        view.addGestureRecognizer(tapOutsideInfoViewGesture)
        view.backgroundColor = .lightGray
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
    }
    
    func bind(){
        viewModel.abilitiesArray.bind(to: abilityCollectionView.rx.abilityArray).disposed(by: disposeBag)
        viewModel.currentModel.asDriver().drive(abilityInfoView.rx.currentAbilityModel).disposed(by: disposeBag)
    }

    
    func setupConstraints(){
        
        backgroundImageView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
        
        championImage.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.right.equalToSuperview()
            $0.width.equalTo(120)
            $0.height.equalTo(120)
        }
        
        championImageBorder.snp.makeConstraints{
            $0.left.equalTo(championImage.snp.left).inset(-2)
            $0.bottom.equalTo(championImage.snp.bottom).inset(-2)
            $0.size.equalTo(70)
        }
        
        championNameLabel.snp.makeConstraints{
            $0.top.equalToSuperview().inset(5)
            $0.left.equalToSuperview().inset(5)
            $0.right.equalTo(championImage.snp.left).inset(-5)
        }
        
        abilityInfoView.snp.makeConstraints{
            $0.top.equalTo(abilityCollectionView.snp.bottom).inset(-20)
            $0.left.equalToSuperview().inset(10)
            $0.right.equalToSuperview().inset(10)
            $0.bottom.equalToSuperview()
        }
        
        championOveralInfoView.snp.makeConstraints{
            $0.top.equalTo(abilityInfoView.snp.top).inset(-5)
            $0.left.equalToSuperview()
            $0.height.equalToSuperview()
            $0.width.equalToSuperview()
        }
        
        abilityCollectionView.snp.makeConstraints{
            $0.top.equalTo(championImage.snp.bottom).inset(-20)
            $0.width.equalToSuperview()
            $0.height.equalTo(60)
        }
        
        scrollView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
        
        scrollViewContainer.snp.makeConstraints{
            $0.top.equalTo(scrollView)
            $0.left.equalTo(scrollView)
            $0.right.equalTo(scrollView)
            $0.bottom.equalTo(scrollView)
            $0.width.equalTo(scrollView)
        }
    }
}

extension ChampionViewController{
    
    @objc func handleTapOutside(_ sender: UITapGestureRecognizer){
        let tapLocation = sender.location(in: view)
        if abilityInfoView.frame.contains(tapLocation){
        }else{
            abilityInfoView.isHidden = true
            abilityCollectionView.clearCellBorders()
        }
    }
}
