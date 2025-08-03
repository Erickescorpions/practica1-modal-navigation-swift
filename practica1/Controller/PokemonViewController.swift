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
        return UITableViewCell()
    }
}
