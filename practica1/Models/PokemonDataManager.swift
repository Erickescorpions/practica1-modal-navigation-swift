//
//  PokemonDataManager.swift
//  practica1
//
//  Created by Erick :) Vazquez on 02/08/25.
//

class PokemonDataManager {
    private var pokemons : [Pokemon] = []
    
    let pokemonDictionary: [Int: (name: String, ability: String, move: String, types: [String])] = [
        0: ("Wartortle", "Torrente", "Pistola Agua", ["Water"]),
        1: ("Bulbasaur", "Espesura", "Látigo Cepa", ["Grass", "Poison"]),
        2: ("Blastoise", "Torrente", "Hidrobomba", ["Water"]),
        3: ("Butterfree", "Ojo Compuesto", "Tornado", ["Bug", "Flying"]),
        4: ("Ivysaur", "Espesura", "Hoja Afilada", ["Grass", "Poison"]),
        5: ("Jigglypuff", "Gran Encanto", "Canto", ["Normal", "Fairy"]),
        6: ("Charmander", "Mar Llamas", "Lanzallamas", ["Fire"]),
        7: ("Meowth", "Recogida", "Arañazo", ["Normal"]),
        8: ("Alakazam", "Sincronía", "Psíquico", ["Psychic"]),
        9: ("Pidgeotto", "Vista Lince", "Tornado", ["Normal", "Flying"]),
        10: ("Raichu", "Electricidad Estática", "Rayo", ["Electric"]),
        11: ("Rattata", "Fuga", "Placaje", ["Normal"]),
        12: ("Vaporeon", "Absorbe Agua", "Surf", ["Water"]),
        13: ("Jynx", "Despiste", "Puño Hielo", ["Ice", "Psychic"]),
        14: ("Venusaur", "Espesura", "Rayo Solar", ["Grass", "Poison"]),
        15: ("Vulpix", "Absorbe Fuego", "Ascuas", ["Fire"]),
        16: ("Slowbro", "Ritmo Propio", "Confusión", ["Water", "Psychic"]),
        17: ("Seel", "Sebo", "Rayo Aurora", ["Water"]),
        18: ("Fearow", "Vista Lince", "Pico Taladro", ["Normal", "Flying"]),
        19: ("Wigglytuff", "Gran Encanto", "Doble Bofetón", ["Normal", "Fairy"]),
        20: ("Scyther", "Enjambre", "Cuchillada", ["Bug", "Flying"]),
        21: ("Golduck", "Humedad", "Psíquico", ["Water"]),
        22: ("Lapras", "Absorbe Agua", "Rayo Hielo", ["Water", "Ice"]),
        23: ("Sandshrew", "Velo Arena", "Arañazo", ["Ground"])
    ]
    
    func fetch() {
        let dictSorted = pokemonDictionary.sorted(by: {$0.key < $1.key})
        
        for (key, value) in dictSorted {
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

