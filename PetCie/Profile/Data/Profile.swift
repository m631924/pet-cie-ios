//
//  Profil.swift
//  PetCie
//
//  Created by apprenant115 on 13/12/2026.
//

import Foundation

struct Customer: Identifiable{
    var id: UUID = UUID()
    var name: String
    var icon: String
}

let customers: [Customer] = [
    Customer(name: "Profil", icon: "person"),
    Customer(name:"Mes animaux", icon: "pawprint.circle"),
    Customer(name: "Mes annonces", icon: "list.clipboard"),
    Customer(name: "Réglages", icon: "gear")
]
