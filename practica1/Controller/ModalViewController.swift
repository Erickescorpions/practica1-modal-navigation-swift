//
//  ModalViewController.swift
//  practica1
//
//  Created by Erick :) Vazquez on 03/08/25.
//

import UIKit

class ModalViewController: UIViewController {

    var pokemon: Pokemon?
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let pokemon = pokemon {
            print("Pokemon \(pokemon.name)")
        }
        
    }
}
