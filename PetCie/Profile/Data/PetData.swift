//
//  PetData.swift
//  PetCie
//
//  Created by apprenant115 on 14/12/2026.
//

import Foundation
struct PetData : Identifiable{
    var id: UUID = UUID()
    var emoji: String
    var type: String
    var name: String
    var photo: String
    var race: String
    var sex: String
    var health: String
    var identification: String
    var localisation: String
    
}

let pets: [PetData] = [
    PetData(emoji: "🐶", type: "Chien", name: "Rio", photo: "Rio", race: "Dalmatien", sex: "Mâle", health: "Adulte stérilisé. Ses vaccins sont à jour.", identification: "250269604127835", localisation: "Nantes"),
    PetData(emoji: "🐶", type: "Chien", name: "Nala", photo: "Nala", race: "Carlin", sex: "Femelle", health: "Chiot, stérilisée", identification: "250269604318260", localisation: "Annecy"),
    PetData(emoji: "🐈", type: "Chat", name: "Mochi", photo: "Mochi", race: "Bengale", sex: "Mâle", health: "Senior, infections urinaires", identification: "250269801452907", localisation: "Lyon"),
    PetData(emoji: "🐈", type: "Chat", name: "Pixel", photo: "Pixel", race: "Européen", sex: "Femelle", health: "Senior, stérilisée, infections urinaires", identification: "250268731906414", localisation: "Paris"),
    PetData(emoji: "🐦", type: "Oiseau", name: "Kiwi", photo: "Kiwi", race: "Perruche", sex: "Mâle", health: "Surpoids", identification: "FR-ELV042-2024-0187", localisation: "Bordeaux"),
    PetData(emoji: "🐇", type: "Lapin", name: "Pistache", photo: "Pistache", race: "Bélier", sex: "Femelle", health: "Bébé, oreille blessée", identification: "250269812044573", localisation: "Toulouse")
]
