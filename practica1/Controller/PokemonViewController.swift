//
//  ViewController.swift
//  practica1
//
//  Created by Erick :) Vazquez on 02/08/25.
//

import UIKit

class PokemonViewController: UIViewController {
    let data: PokemonDataManager = PokemonDataManager()
    var selectedRow: Int = 0
    
    @IBOutlet weak var table: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        data.fetch()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationViewController = segue.destination as! ModalViewController
        destinationViewController.pokemon = self.data.getPokemon(at: selectedRow)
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
        print("Pokemon (\(pokemon.imageId)) \(pokemon.name) Row: \(indexPath.row) Index \(indexPath)")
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
    
    @IBAction func handleClick(_ sender: Any) {
        self.performSegue(withIdentifier: "showModal", sender: self)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedRow = indexPath.row
        self.performSegue(withIdentifier: "showModal", sender: self)
    }
}
