//
//  UserData.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import Foundation

struct UserData: Identifiable {
    var id: UUID = UUID()
    var adressIcon: String = "house" //même icône partout, on peut déjà la déclarer
//    var petIcon: String //de SF Symbols
    var userIcon: String //de SF Symbols
    var userName: String
    var userPhoto: String
    var street: String
    var postalCode: String
//    var petName: String
//    var petType: String
    var city: String
    var email: String
}
    
    var userDetails: [UserData] = [

        UserData(
//            petIcon: "cat.fill",
            userIcon: "person.crop.circle",
            userName: "Emma Laurent",
            userPhoto: "Emma Laurent",
            street: "12 rue des Lilas",
            postalCode: "69008",
//            petName: "Mochi",
//            petType: "Chat",
            city: "Lyon",
            email: "emma.laurent@example.com"
        ),

        UserData(
//            petIcon: "dog.fill",
            userIcon: "person.crop.circle",
            userName: "Thomas Bernard",
            userPhoto: "Thomas Bernard",
            street: "5 allée des Tilleuls",
            postalCode: "44000",
//            petName: "Mochi",
//            petType: "Chat",
            city: "Nantes",
            email: "thomas_bernard@example.com"
        ),

        UserData(
//            petIcon: "bird.fill",
            userIcon: "person.crop.circle",
            userName: "Julie Moreau",
            userPhoto: "Julie Moreau",
            street: "27 rue des Vignes",
            postalCode: "33000",
//            petName: "Kiwi",
//            petType: "Oiseau",
            city: "Bordeaux",
            email: "juliemoreau@example.com"
        ),

        UserData(
//            petIcon: "cat.fill",
            userIcon: "person.crop.circle",
            userName: "Alexandre Petit",
            userPhoto: "Alexandre Petit",
            street: "9 rue des Écoles",
            postalCode: "75005",
//            petName: "Pixel",
//            petType: "Chat",
            city: "Paris",
            email: "alex.petit@exemple.com"
        ),

        UserData(
//            petIcon: "dog.fill",
            userIcon: "person.crop.circle",
            userName: "Camille Dubois",
            userPhoto: "Camille Dubois",
            street: "2 avenue du Lac",
            postalCode: "74000",
//            petName: "Nala",
//            petType: "Chien",
            city: "Annecy",
            email: "dubois.camille@exemple.com"
        ),

        UserData(
//            petIcon: "hare.fill",
            userIcon: "person.crop.circle",
            userName: "Nicolas Robert",
            userPhoto: "Nicolas Robert",
            street: "16 rue des Violettes",
            postalCode: "31000",
//            petName: "Pistache",
//            petType: "Lapin",
            city: "Toulouse",
            email: "nicolecoco@exemple.com"
        ),
        
        // PARTI DU FLOKY MATHIS -------------------
        UserData(
            userIcon: "",
            userName: "Alfred",
            userPhoto: "alfred",
            street: "100 Chemin du Gabugy",
            postalCode: "69120",
            city: "Lyon",
            email: "alfredixnator@exemple.com"
        ),
        UserData(
                    userIcon: "",
                    userName: "Refuge des Coteaux",
                    userPhoto: "refugeDesCoteaux",
                    street: "42 Route de Narbonne",
                    postalCode: "31400",
                    city: "Toulouse",
                    email: "contact@refugedescoteaux.exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Julien Moreau",
                    userPhoto: "julienMoreau",
                    street: "15 Rue Crébillon",
                    postalCode: "44000",
                    city: "Nantes",
                    email: "julien.moreau@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Association Pattes Douces",
                    userPhoto: "associationPattesDouces",
                    street: "88 Cours de l'Intendance",
                    postalCode: "33000",
                    city: "Bordeaux",
                    email: "asso@pattesdouces.exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Marc Lefèvre",
                    userPhoto: "marcLefevre",
                    street: "24 Boulevard des Belges",
                    postalCode: "69006",
                    city: "Lyon",
                    email: "marc.lefevre@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Sophie Bernard",
                    userPhoto: "sophieBernard",
                    street: "12 Rue des Faures",
                    postalCode: "33000",
                    city: "Bordeaux",
                    email: "sophie.bernard@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Élodie Petit",
                    userPhoto: "elodiePetit",
                    street: "34 Rue Nationale",
                    postalCode: "59000",
                    city: "Lille",
                    email: "elodie.petit@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Lucas Girard",
                    userPhoto: "lucasGirard",
                    street: "72 Rue de Rivoli",
                    postalCode: "75001",
                    city: "Paris",
                    email: "lucas.girard@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Inès Roux",
                    userPhoto: "inesRoux",
                    street: "19 Avenue Jean Médecin",
                    postalCode: "06000",
                    city: "Nice",
                    email: "ines.roux@exemple.com"
                ),
                UserData(
                    userIcon: "",
                    userName: "Thomas Garnier",
                    userPhoto: "thomasGarnier",
                    street: "5 Place Kléber",
                    postalCode: "67000",
                    city: "Strasbourg",
                    email: "thomas.garnier@exemple.com"
                )
        
    ,UserData(
        userIcon: "person.crop.circle",
        userName: "Fernando García",
        userPhoto: "user1",
        street: "8 rue Paul Bert",
        postalCode: "69003",
        city: "Lyon",
        email: "fernando.garcia@example.com"
    ),
    UserData(
        userIcon: "person.crop.circle",
        userName: "Mathis Lefort",
        userPhoto: "user2",
        street: "21 rue Anatole France",
        postalCode: "69100",
        city: "Villeurbanne",
        email: "mathis.lefort@example.com"
    ),
    UserData(
        userIcon: "person.crop.circle",
        userName: "Sophie Bernard",
        userPhoto: "user3",
        street: "12 Rue des Faures",
        postalCode: "33000",
        city: "Bordeaux",
        email: "sophie.bernard@exemple.com"
    ),
    UserData(
        userIcon: "person.crop.circle",
        userName: "Hugo Martin",
        userPhoto: "user4",
        street: "14 rue de la République",
        postalCode: "44000",
        city: "Nantes",
        email: "hugo.martin@example.com"
    ),
    UserData(
        userIcon: "person.crop.circle",
        userName: "Ayité Koffi",
        userPhoto: "user5",
        street: "6 avenue Jean Jaurès",
        postalCode: "69007",
        city: "Lyon",
        email: "ayite.koffi@example.com"
    ),
    UserData(
        userIcon: "person.crop.circle",
        userName: "François-Xavier Morel",
        userPhoto: "user6",
        street: "32 rue du Faubourg National",
        postalCode: "67000",
        city: "Strasbourg",
        email: "fx.morel@example.com"
    )
     
     
    ]
