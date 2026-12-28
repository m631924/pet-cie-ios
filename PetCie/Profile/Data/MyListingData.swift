//
//  MyListingData.swift
//  PetCie
//
//  Created by apprenant115 on 14/12/2026.
//

import Foundation

struct MyListingData: Identifiable {
    var id: UUID = UUID()
    var title: String
    var description : String = ""
    var animalType: String 
    var category: String = "Adopter"
    var price: Double
    var photo: String
    var city: String
    var date: String
    var isPaused: Bool = false
    var isDeleted: Bool = false
}
let mesAnnonces: [MyListingData] = [
    MyListingData(title: "Chatons bengal LOF à vendre", description: "Deux chatons Bengal de 4 mois, vaccinés et identifiés. Très joueurs et sociables, habitués aux enfants.",animalType: "Chat", category: "Adopter", price: 850, photo: "Cinq chatons Bengal", city: "Lyon", date: "12 décembre 2025"),
    MyListingData(title: "Garde de chat à domicile",description: "Je cherche une personne pour garder mes 2 chats à mon domicile. Très joueurs et sociables, ils ont besoin de compagnie. Aucun soin vétérinaire ne sera nécessaire pendant mon absence. Merci de joindre à votre réponse des recommandations de vos autres clients.",animalType: "Chat", category: "Pet-sitting", price: 15, photo: "Emma Laurent", city: "Lyon", date: "10 juillet 2026"),
    MyListingData(title: "Chiots LOOF à vendre",description: "Trois chiots carlins noirs de 4 mois, vaccinés et pucés. Ils cherchent une famille calme et aimante.",animalType: "Chien", category: "Adopter", price: 2000, photo: "Trois chiots carlins", city: "Lyon", date: "8 décembre 2026", isPaused: true),
    MyListingData(title: "Je propose mes services de pet-sitting",description: "Je suis Emma, passionée par les animaux depuis mon enfance. Je vous propose mes service de garde d'animaux à votre domicile. J'ai moi-même plusiers chats et chiens, car je suis éléveuse depuis 10 ans.",animalType: "Chien", category: "Pet-sitting", price: 15, photo: "Emma Laurent", city: "Lyon", date: "3 octobre 2026"),
    MyListingData(title: "Lapin nain à vendre",description: "Lapin nain de 2 ans, très doux, propre et habitué à être manipulé. Donné avec sa cage.",animalType: "Lapin", category: "Adopter", price: 340, photo: "Lapin nain", city: "Lyon", date: "28 novembre 2026")
    
]
