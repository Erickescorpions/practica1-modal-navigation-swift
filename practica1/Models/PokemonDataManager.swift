//
//  PokemonDataManager.swift
//  practica1
//
//  Created by Erick :) Vazquez on 02/08/25.
//

class PokemonDataManager {
    private var pokemons : [Pokemon] = []
    
    
    let pokemonDictionary: [Int: (name: String, ability: String, move: String, types: [String])] = [
        0: ("Wartortle", "Torrent", "Water Gun", ["Water"]),
        1: ("Bulbasaur", "Overgrow", "Vine Whip", ["Grass", "Poison"]),
        2: ("Blastoise", "Torrent", "Hydro Pump", ["Water"]),
        3: ("Butterfree", "Compound Eyes", "Gust", ["Bug", "Flying"]),
        4: ("Ivysaur", "Overgrow", "Razor Leaf", ["Grass", "Poison"]),
        5: ("Jigglypuff", "Cute Charm", "Sing", ["Normal", "Fairy"]),
        6: ("Charmander", "Blaze", "Flamethrower", ["Fire"]),
        7: ("Meowth", "Pickup", "Scratch", ["Normal"]),
        8: ("Alakazam", "Synchronize", "Psychic", ["Psychic"]),
        9: ("Pidgeotto", "Keen Eye", "Gust", ["Normal", "Flying"]),
        10: ("Raichu", "Static", "Thunderbolt", ["Electric"]),
        11: ("Rattata", "Run Away", "Tackle", ["Normal"]),
        12: ("Vaporeon", "Water Absorb", "Surf", ["Water"]),
        13: ("Jynx", "Oblivious", "Ice Punch", ["Ice", "Psychic"]),
        14: ("Venusaur", "Overgrow", "Solar Beam", ["Grass", "Poison"]),
        15: ("Vulpix", "Flash Fire", "Ember", ["Fire"]),
        16: ("Slowbro", "Own Tempo", "Confusion", ["Water", "Psychic"]),
        17: ("Seel", "Thick Fat", "Aurora Beam", ["Water"]),
        18: ("Fearow", "Keen Eye", "Drill Peck", ["Normal", "Flying"]),
        19: ("Wigglytuff", "Cute Charm", "Double Slap", ["Normal", "Fairy"]),
        20: ("Scyther", "Swarm", "Slash", ["Bug", "Flying"]),
        21: ("Golduck", "Damp", "Psychic", ["Water"]),
        22: ("Lapras", "Water Absorb", "Ice Beam", ["Water", "Ice"]),
        23: ("Sandshrew", "Sand Veil", "Scratch", ["Ground"])
    ]


    
    func fetch() {
        for (key, value) in pokemonDictionary {
            let pokemon = Pokemon(imageId: key, name: value.name, ability: value.ability, move: value.move, types: value.types)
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

