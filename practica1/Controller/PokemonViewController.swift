//
//  ViewController.swift
//  practica1
//
//  Created by Erick :) Vazquez on 02/08/25.
//

import UIKit

class PokemonViewController: UIViewController {
    let data: PokemonDataManager = PokemonDataManager()
    @IBOutlet weak var table: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        data.fetch()
    }
}

extension PokemonViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PokemonCell", for: indexPath)
        as! PokemonCell
        
        let pokemon = data.getPokemon(at: indexPath.row)
        
        // vemos si es par o impar
        let isOdd = indexPath.row % 2 == 0
        
        cell.pokemonLabel.text = pokemon.name
        cell.pokemonImage.image = UIImage(named: "\(pokemon.imageId)")
        cell.backgroundColor = isOdd ? .systemBackground : .systemGray6
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}
