//
//  ListingData.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import Foundation

struct ListingData: Identifiable {
    var id: UUID = UUID()
    var author: String
    var category: String
    var image: String = ""
    var imageData: Data? = nil
    var title: String
    var description: String
    
    // Infos Pet-sitter (optionnelles)
    var age: Int = 18
    var personality: String = ""
    var experience: String = ""
    
    // Infos Animal à adopter (optionnelles)
    var agePet: String = ""
    var healthPet: String = ""
    var personalityPet: String = ""
    
    var date: String
    var city: String
    var price: Double = 0.0
    var isFavorite: Bool = false
    var petType: String
    
    var isMissing: Bool {
        let missingDescription = description
        return missingDescription.localizedStandardContains("trouvé")
            || missingDescription.localizedStandardContains("trouvée")
            || missingDescription.localizedStandardContains("trouver")
    }
}

var generatePosts: [ListingData] = [
    // --- ADOPTION (4 annonces) ---
    ListingData(
        author: "Alfred",
        category: "Adoption",
        image: "AA1",
        title: "Chat européen tigré",
        description: "Cette jeune chatte de 8 mois est vaccinée, identifiée et stérilisée. Elle adore les siestes au soleil et s'entend bien avec les autres chats.",
        agePet: "8 mois",
        healthPet: "Vaccinée, identifiée, stérilisée",
        date: "Il y a 2 jours",
        city: "Lyon",
        price: 150.0,
        isFavorite: false,
        petType: "Chat"
    ),
    ListingData(
        author: "Refuge des Coteaux",
        category: "Adoption",
        image: "AA2",
        title: "Labrador croisé",
        description: "Âgé de 2 ans, ce mâle cherche une maison avec jardin ou de grandes balades quotidiennes. Propre et habitué à la laisse.",
        agePet: "2 ans",
        healthPet: "Vacciné et pucé",
        personalityPet: "Dynamique, propre et sociable",
        date: "Il y a 4 jours",
        city: "Toulouse",
        price: 220.0,
        isFavorite: false,
        petType: "Chien"
    ),
    ListingData(
        author: "Julien Moreau",
        category: "Adoption",
        image: "AA3",
        title: "Lapins béliers nains",
        description: "Ce duo d'un an est inséparable et très doux avec les enfants calmes. Fournis avec leur clapier d'intérieur.",
        agePet: "1 an",
        healthPet: "Bonne santé, vaccinés",
        personalityPet: "Très doux et fusionnels",
        date: "Il y a 5 jours",
        city: "Nantes",
        price: 80.0,
        isFavorite: false,
        petType: "Lapin"
    ),
    ListingData(
        author: "Association Pattes Douces",
        category: "Adoption",
        image: "AA4",
        title: "Setter anglais",
        description: "Cette femelle de 5 ans est douce, affectueuse et préfère un foyer sans jeunes enfants ni autres chiens dominants.",
        agePet: "5 ans",
        healthPet: "Suivi vétérinaire à jour",
        personalityPet: "Douce, calme et affectueuse",
        date: "Il y a 8 jours",
        city: "Bordeaux",
        price: 190.0,
        isFavorite: false,
        petType: "Chien"
    ),
    
    // --- Disparu & Retrouvé (3 annonces) ---
    ListingData(
        author: "Marc Lefèvre",
        category: "Disparu & Retrouvé",
        image: "AD1",
        title: "Chat noir et blanc",
        description: "Alfred s'est échappé hier soir près du parc de la Tête d'Or. Il a 4 ans, il porte un collier bleu sans médaille et est un peu craintif.",
        date: "Il y a 7 jours",
        city: "Lyon",
        isFavorite: false,
        petType: "Chat"
    ),
    ListingData(
        author: "Sophie Bernard",
        category: "Disparu & Retrouvé",
        image: "AD2",
        title: "Petit chien terrier marron",
        description: "Trouvé ce matin dans le quartier Saint-Michel. Très gentil, porte un harnais rouge. En attente de son propriétaire.",
        date: "Il y a 8 jours",
        city: "Bordeaux",
        isFavorite: false,
        petType: "Chien"
    ),
    ListingData(
        author: "Élodie Petit",
        category: "Disparu & Retrouvé",
        image: "AD3",
        title: "Perruche ondulée verte et jaune",
        description: "S'est envolée par la fenêtre ouverte cet après-midi. Répond à son prénom « Kiwi » et aime se poser sur l'épaule.",
        date: "Il y a 12 jours",
        city: "Lille",
        isFavorite: false,
        petType: "Oiseau"
    ),
    
    // --- PETSITTING (3 annonces) ---
    ListingData(
        author: "Lucas Girard",
        category: "Pet-sitting",
        image: "AP1",
        title: "Garde de chats à domicile",
        description: "Habitué aux chats depuis plus de 6 ans (y compris craintifs ou sous traitement médical), je passe chez vous 1h par jour pour respecter leurs repères : repas, eau fraîche, litière impeccable, jeux et câlins selon leur rythme. Nouvelles et photos envoyées après chaque visite.",
        age: 27,
        experience: "6 ans d'expérience (chats craintifs et soins médicaux)",
        date: "Il y a 1 jour",
        city: "Paris",
        price: 18.0,
        isFavorite: false,
        petType: "Chat"
    ),
    ListingData(
        author: "Inès Roux",
        category: "Pet-sitting",
        image: "AP2",
        title: "Garde de chien à la journée",
        description: "Passionnée et expérimentée avec les chiens de toutes tailles, je propose de longues balades en forêt ou une garde à la journée dans ma maison avec jardin entièrement clôturé. Aucun autre animal sur place sans votre accord, respect strict de ses habitudes et photos tout au long de la journée.",
        age: 31,
        experience: "8 ans d'expérience avec chiens de toutes tailles",
        date: "Il y a 2 jours",
        city: "Nice",
        price: 25.0,
        isFavorite: false,
        petType: "Chien"
    ),
    ListingData(
        author: "Thomas Garnier",
        category: "Pet-sitting",
        image: "AP3",
        title: "Petsitting pour NAC",
        description: "Propriétaire de lapins et habitué aux soins délicats des NAC (Nouveau animaux de compagnie), j'accueille vos compagnons dans une pièce calme et sécurisée (ou me déplace chez vous). Nettoyage quotidien, légumes frais adaptés à leur régime, sorties surveillées et nouvelles régulières pour partir l'esprit tranquille.",
        age: 36,
        experience: "4 ans d'expérience avec lapins, rongeurs et oiseaux",
        date: "Il y a 3 jours",
        city: "Strasbourg",
        price: 15.0,
        isFavorite: false,
        petType: "Lapin"
    )
]
