//
//  ModalViewController.swift
//  practica1
//
//  Created by Erick :) Vazquez on 03/08/25.
//

import UIKit

class ModalViewController: UIViewController {
    
    @IBOutlet weak var pokemonCardView: UIView!
    @IBOutlet weak var pokemonImageView: UIImageView!
    @IBOutlet weak var pokemonNameLabel: UILabel!
    @IBOutlet weak var pokemonAbilityLabel: UILabel!
    @IBOutlet weak var pokemonMovementLabel: UILabel!
    
    var pokemon: Pokemon?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        pokemonCardView.layer.cornerRadius = 12
        pokemonCardView.layer.borderWidth = 10
        pokemonCardView.layer.borderColor = UIColor.systemGray6.cgColor
        
        pokemonImageView.layer.borderWidth = 4
        pokemonImageView.layer.borderColor = UIColor.systemGray6.cgColor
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
        case "fire": return UIColor.systemRed
        case "water": return UIColor.systemBlue
        case "grass": return UIColor.systemGreen
        case "electric": return UIColor.systemYellow
        case "psychic": return UIColor.systemPurple
        case "ice": return UIColor.cyan
        case "flying": return UIColor.systemTeal
        case "bug": return UIColor.systemMint
        case "poison": return UIColor.systemIndigo
        case "fairy": return UIColor.systemPink
        case "normal": return UIColor.lightGray
        case "ground": return UIColor.brown
        default: return UIColor.gray
        }
    }
}
