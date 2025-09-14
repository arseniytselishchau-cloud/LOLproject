//
//  ChampionViewModel.swift
//  LOLProject
//
//  Created by Арсений Целищев on 13.08.2025.
//

import Foundation
import UIKit
import RxRelay

protocol ChampionViewModelProtocol{
    var abilitiesArray : BehaviorRelay<[AbilityIconView]> {get set}
    var currentModel : BehaviorRelay<AbilityProtocol> {get set}
    func changeCurrentModel(_ indexPath:IndexPath)
    func setAbilityArrayData()
}

class ChampionViewModel: ViewModel,ChampionViewModelProtocol{
    
    var abilitiesArray: BehaviorRelay<[AbilityIconView]> = BehaviorRelay(value: [AbilityIconView(abilityModel: Ability())])
    var currentModel: BehaviorRelay<AbilityProtocol> = BehaviorRelay(value: Ability())
    
    init(coordinator: AppCoordinatorProtocol,managerFactory:ManagerFactoryProtocol){
        super.init(coordinator: coordinator)
    }
    let abilitiesArrayData = [
    AbilityIconView(abilityModel: Ability(name: "Trial by Fire", info: NSMutableAttributedString("INNATE: Periodically, Gangplank empowers his next basic attack to set the target on fire, dealing them [ 50 − 250 (based on level) (+ 100% bonus AD) (+ 2 per 1% critical strike chance)  bonus true damage over 2.5 seconds. ] Turrets are dealt 50% damage.If Gangplank successfully hits a target with Trial by Fire, he gains  15% − 30% (based on level) bonus movement speed for 2 seconds. Every time a Powder Keg Powder Keg explodes, the  cooldown for Trial by Fire resets and Gangplank gains its bonus movement speed.Trial by Fire cannot be applied with Parrrley Parrrley nor Powder Keg Powder Keg."), 
        image: UIImage(named: "abilityIcons/gpP")!,
        letter: "",
        videoPath: "gpP",
        additionalInfo: [("STATIC COOLDOWN:15")])),
    AbilityIconView(abilityModel: Ability(name: "Parrrly", info: NSMutableAttributedString("ACTIVE: Gangplank fires a shot at the target enemy that deals physical damage, applies An icon representing the keyword On-hit on-hit effects as a An icon representing the keyword Ranged ranged attack, and triggers An icon representing the keyword On-attack on-attack effects. Parrrley can An icon representing the keyword Critical strike critically strike for (175% ) damage.If Parrrley kills the target, Gangplank plunders An icon representing Gold gold and An icon for Gangplank's ability Silver Serpents Silver Serpents. Each enemy killed by a An icon for Gangplank's ability Powder Keg Powder Keg explosion that was originally set off by Parrrley also counts for the plunder."),
        image: UIImage(named: "abilityIcons/gpQ")!, 
        letter: "Q",
        videoPath: "gpQ",
        additionalInfo: [("COST:50 / 45 / 40 / 35 / 30 MANA"),("COOLDOWN: 4.5")])),
    AbilityIconView(abilityModel: Ability(name: "Remove Scurvy", info: NSMutableAttributedString("ACTIVE: Gangplank consumes a large quantity of citrus fruit, cleansing himself from all An icon representing the keyword Crowd control crowd control and An icon representing the keyword Heal healing himself."), image: UIImage(named: "abilityIcons/gpW")!, letter: "W",videoPath: "gpW", additionalInfo: [("COST: 60 / 70 / 80 / 90 / 100 MANA"), ("COOLDOWN: 22 / 20 / 18 / 16 / 14")])),
    AbilityIconView(abilityModel: Ability(name: "Powder Keg", info: NSMutableAttributedString("ACTIVE: Gangplank consumes a charge to place a powder keg at the target location that lasts for 25 seconds and will connect to other kegs with overlapping connection radius through a trail of black powder. The keg starts with 3 health and loses 1 every 2 / 1 / 0.5 (based on level) seconds until it is left with 1 health.Gangplank periodically stocks a Powder Keg charge, up to a maximum.Kegs can be basic attacked by enemies or Gangplank (including his An icon for Gangplank's ability Parrrley Parrrley), dealing 1 damage to it. When an enemy destroys it, it is safely defused. When Gangplank destroys it, it explodes and also triggers a chain reaction that explodes other nearby connected kegs with a 0.33 seconds-delay between explosions. The explosions also grant An icon representing the keyword Sight sight of their radiuses for 2 seconds.Enemies caught in an explosion are dealt the triggering attack's damage and An icon representing the keyword Slow slowed for 2 seconds. Against champions, the explosion also deals bonus physical damage. Each enemy can only be hit once per chain and the damage dealt ignores  40% of the target's armor.If the triggering attack was a An icon representing the keyword Critical strike critical strike, the explosions deal 5% more damage on top of the critical damage."),
        image: UIImage(named: "abilityIcons/gpE")!,
        letter: "E", videoPath: "gpE",
        additionalInfo: [("RECHARGE:17 / 16 / 15 / 14 / 13"),("MAXIMUM CHARGES: 3 / 3 / 4 / 4 / 5")])),
    AbilityIconView(abilityModel: Ability(name: "Cannon Barrage", info: NSMutableAttributedString("ACTIVE: Gangplank shoots a flare into the air, signaling his ship off-shore to fire upon the target location for 8 seconds, calling down 12 waves of cannonballs in clusters of 3 every 2 seconds, and granting An icon representing the keyword Sight sight of the area for the duration. Each wave deals magic damage to all enemies within the area and An icon representing the keyword Slow slows them by 30% for 0.5 seconds."),
        image: UIImage(named: "abilityIcons/gpR")!,
        letter: "R",
        videoPath: "gpR",
        additionalInfo: [("COST: 100 MANA"),("COOLDOWN: 160 / 140 / 120"),("TARGET RANGE: GLOBAL")]))
]
    
    func changeCurrentModel(_ indexPath:IndexPath){
        currentModel.accept(abilitiesArray.value[indexPath.row].returnAbilityModel())
    }
    
    func setAbilityArrayData(){
        abilitiesArray.accept(abilitiesArrayData)
        currentModel.accept(abilitiesArrayData[0].returnAbilityModel())
        let replacements = [
            ("An icon for Gangplank's ability Parrrley","abilityIcons/gpQ"),
            ("Parrrley Parrrley","abilityIcons/gpQ"),
            ("An icon for Gangplank's ability Powder Keg","abilityIcons/gpE"),
            ("Powder Keg Powder Keg","abilityIcons/gpE"),
            ("An icon representing the keyword On-hit on-hit","icons/onHitEffect"),
            ("An icon representing the keyword Ranged ranged attack","icons/rangedIcon"),
            ("An icon representing the keyword On-attack","icons/onAttack"),
            ("An icon representing the keyword Critical strike","icons/criticalStrike"),
            ("An icon representing Gold","icons/gold"),
            ("An icon for Gangplank's ability Silver Serpents","icons/silverSerpents"),
            ("An icon representing the keyword Crowd control","icons/crowdControl"),
            ("An icon representing the keyword Heal","icons/heal"),
            ("An icon representing the keyword Sight","icons/sight"),
            ("An icon representing the keyword Slow","icons/slow")
        ]
        for data in abilitiesArrayData{
            replaceTextWithIcon(originalText: data.returnAbilityModel().info, replacements: replacements)
        }
    }
    
    private func replaceTextWithIcon(originalText: NSMutableAttributedString, replacements: [(pharase: String, iconName: String)]){
        let attributedString = originalText

        for replacement in replacements {
            let targetPhrase = replacement.pharase
            let iconName = replacement.iconName

            var searchRange = attributedString.string.startIndex..<attributedString.string.endIndex

            while let range = attributedString.string.range(of: targetPhrase, options: [], range: searchRange) {
                let nsRange = NSRange(range, in: attributedString.string)

                let attachment = NSTextAttachment()
                attachment.image = UIImage(named: iconName)
                attachment.bounds = CGRect(x: 0, y: -3, width: 20, height: 20)

                let iconString = NSAttributedString(attachment: attachment)

                attributedString.replaceCharacters(in: nsRange, with: iconString)

                if let nextStartIndex = range.upperBound.samePosition(in: attributedString.string) {
                    searchRange = nextStartIndex..<attributedString.string.endIndex
                } else {
                    break
                }
            }
        }

    }
}
