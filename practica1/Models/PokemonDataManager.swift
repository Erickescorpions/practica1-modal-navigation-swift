//
//  PokemonDataManager.swift
//  practica1
//
//  Created by Erick :) Vazquez on 02/08/25.
//

class PokemonDataManager {
    private var pokemons : [Pokemon] = []
    
    let pokemonDictionary: [Int: (name: String, ability: String, move: String)] = [
        0: ("Wartortle", "Torrent", "Water Gun"),
        1: ("Bulbasaur", "Overgrow", "Vine Whip"),
        2: ("Blastoise", "Torrent", "Hydro Pump"),
        3: ("Butterfree", "Compound Eyes", "Gust"),
        4: ("Ivysaur", "Overgrow", "Razor Leaf"),
        5: ("Jigglypuff", "Cute Charm", "Sing"),
        6: ("Charmander", "Blaze", "Flamethrower"),
        7: ("Meowth", "Pickup", "Scratch"),
        8: ("Alakazam", "Synchronize", "Psychic"),
        9: ("Pidgeotto", "Keen Eye", "Gust"),
        10: ("Raichu", "Static", "Thunderbolt"),
        11: ("Rattata", "Run Away", "Tackle"),
        12: ("Vaporeon", "Water Absorb", "Surf"),
        13: ("Jynx", "Oblivious", "Ice Punch"),
        14: ("Venusaur", "Overgrow", "Solar Beam"),
        15: ("Vulpix", "Flash Fire", "Ember"),
        16: ("Slowbro", "Own Tempo", "Confusion"),
        17: ("Seel", "Thick Fat", "Aurora Beam"),
        18: ("Fearow", "Keen Eye", "Drill Peck"),
        19: ("Wigglytuff", "Cute Charm", "Double Slap"),
        20: ("Scyther", "Swarm", "Slash"),
        21: ("Golduck", "Damp", "Psychic"),
        22: ("Lapras", "Water Absorb", "Ice Beam"),
        23: ("Sandshrew", "Sand Veil", "Scratch")
    ]

    
    func fetch() {
        for (key, value) in pokemonDictionary {
            let pokemon = Pokemon(imageId: key, name: value.name, ability: value.ability, move: value.move)
            pokemons.append(pokemon)
        }
    }
    
    func getPokemon(at index : Int) -> Pokemon{
        return pokemons[index]
    }
    
    func count() -> Int {
        return pokemons.count
    }
    
    func all() -> [Pokemon] {
        return pokemons
    }
}

