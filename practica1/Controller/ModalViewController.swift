//
//  ModalViewController.swift
//  practica1
//
//  Created by Erick :) Vazquez on 03/08/25.
//

import UIKit

class ModalViewController: UIViewController {
    
    @IBOutlet weak var pokemonCardView: UIView!
    @IBOutlet weak var background: UIView!
    @IBOutlet weak var pokemonImageView: UIImageView!
    @IBOutlet weak var pokemonNameLabel: UILabel!
    @IBOutlet weak var pokemonAbilityLabel: UILabel!
    @IBOutlet weak var pokemonMovementLabel: UILabel!
    
    var pokemon: Pokemon?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        background.layer.cornerRadius = 12
        background.backgroundColor = UIColor.white
        
        pokemonCardView.layer.cornerRadius = 12
        pokemonCardView.layer.borderWidth = 10
        pokemonCardView.layer.borderColor = UIColor.silver.cgColor
        
        pokemonImageView.layer.borderWidth = 4
        pokemonImageView.layer.borderColor = UIColor.silver.cgColor
    }
    
    @IBAction func handleClick(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let pokemon = pokemon {
            print("Pokemon \(pokemon.name)")
            pokemonNameLabel.text = pokemon.name
            pokemonImageView.image = UIImage(named: String(describing: pokemon.imageId))
            pokemonAbilityLabel.text = pokemon.ability
            pokemonMovementLabel.text = pokemon.move
            
            if let first = pokemon.types.first {
                pokemonCardView.backgroundColor = colorForType(first).withAlphaComponent(0.3)
            }
        }
    }
    
    private func colorForType(_ type: String) -> UIColor {
        switch type.lowercased() {
        case "fire": return UIColor.redFire
        case "water": return UIColor.blueWater
        case "grass": return UIColor.greenGrass
        case "electric": return UIColor.electric
        case "psychic": return UIColor.psychic
        case "ice": return UIColor.ice
        case "flying": return UIColor.flying
        case "bug": return UIColor.bug
        case "poison": return UIColor.poison
        case "fairy": return UIColor.fairy
        case "normal": return UIColor.normal
        case "ground": return UIColor.ground
        default: return UIColor.normal
        }
    }
}
