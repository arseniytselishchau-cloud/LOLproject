//
//  AbilityCollectionView.swift
//  LOLProject
//
//  Created by Арсений Целищев on 21.08.2025.
//

import Foundation
import UIKit
import RxSwift
import RxCocoa

class AbilityCollectionView : View, UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return abilityArray.count
    }
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "customCell", for: indexPath) as! AbilityCollectionViewCell
        
        cell.configure(with: abilityArray[indexPath.row])
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let cell = collectionView.cellForItem(at: indexPath) else { return }
        cell.layer.borderColor = UIColor.yellow.withAlphaComponent(0.8).cgColor
        
        didSelectItem?(indexPath)
    }
    
    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        guard let cell = collectionView.cellForItem(at: indexPath) else { return }
        cell.layer.borderColor = UIColor.black.cgColor
    }
    
    var abilityArray : Array<AbilityIconView> = [AbilityIconView(abilityModel: Ability())]
    var currentAbility : AbilityProtocol = Ability()
    
    private lazy var collectionView : UICollectionView = {
        let collection = UICollectionView(frame: .zero, collectionViewLayout: collectionViewLayout)
        collection.showsVerticalScrollIndicator = false
        collection.showsHorizontalScrollIndicator = false
        collection.isScrollEnabled = false

        
        return collection
    }()
    
    private let collectionViewLayout: UICollectionViewFlowLayout = {
        let layout = UICollectionViewFlowLayout()
        
        layout.itemSize = CGSize(width: 60, height: 60)
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        layout.scrollDirection = .vertical
        
        return layout
    }()
    
    var didSelectItem: ((_ indexPath: IndexPath) -> Void)?
    
    override func setupView() {
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(AbilityCollectionViewCell.self, forCellWithReuseIdentifier: "customCell")
    }
    
    
    override func arrangeSubviews() {
        addSubview(collectionView)
        for ability in abilityArray{
            collectionView.addSubview(ability)
        }
    }
    
    override func setupConstraints() {
        collectionView.snp.makeConstraints{
            $0.top.equalToSuperview()
            $0.left.equalToSuperview()
            $0.right.equalToSuperview()
            $0.bottom.equalToSuperview()
        }
    }
}

extension AbilityCollectionView{
    func clearCellBorders(){
        collectionView.visibleCells.forEach{ cell in
            cell.layer.borderColor = UIColor.black.cgColor
        }
    }
}
