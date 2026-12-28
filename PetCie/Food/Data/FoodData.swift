//
//  FoodData.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct FoodData: Identifiable {
    var id: UUID = UUID()
    var name: String //ici on mettra le nom du produit
    var scoreRange: Int //le nutriscore
    //    var scoreDescription : String
    //    var scoreColor : Color
    var image: String
    var price: Double
    var isFavorite: Bool
    var animalType: String
    let nutritionBenefits : [NutritionData]
    let nutritionDrawbacks : [NutritionData]
   
    
    //si on veut avoir des propriétés calculés :
    //sinon, on garde les scoreDescription et scoreColor
    
    var scoreDescription: String {
        if scoreRange <= 25 {
            return "Mauvais"
        } else if scoreRange <= 74 {
            return "Médiocre"
        } else {
            return "Excellent"
        }
    }
    
    var scoreColor: Color {
        if scoreRange <= 25 {
            return .red
        } else if scoreRange <= 74 {
            return .orange
        } else {
            return .green
        }
    }
}


var foodLists: [FoodData] = [
    
    // food for cats
        FoodData(
            name: "Royal Canin Fussy Cat",
            scoreRange: 62,
            image: "royal canin fussy cat",
            price: 24.99,
            isFavorite: false,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent au maintien de la masse musculaire.",
                    weight: "33g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au fonctionnement du transit intestinal.",
                    weight: "3.2g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Taurine",
                    description: "Acide aminé essentiel au fonctionnement cardiaque du chat.",
                    weight: "210mg/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Glucides",
                    description: "La proportion de glucides doit être évaluée.",
                    weight: "35g/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Hill's Sterilised",
            scoreRange: 78,
            image: "hills sterilised",
            price: 22.99,
            isFavorite: true,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Contribuent au maintien des muscles.",
                    weight: "31.2g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Contrôle du poids",
                    description: "Formule destinée aux chats stérilisés.",
                    weight: "350kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Matières grasses",
                    description: "Apport énergétique à adapter aux besoins du chat.",
                    weight: "10.2g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Glucides",
                    description: "La teneur exacte dépend de la recette sélectionnée.",
                    weight: "39g/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Wild Freedom Adult",
            scoreRange: 92,
            image: "wild freedom adult",
            price: 19.99,
            isFavorite: true,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines totales",
                    description: "Apportent des acides aminés nécessaires au chat.",
                    weight: "40g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Taurine",
                    description: "Essentielle à la vision et à la santé cardiaque.",
                    weight: "200mg/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Sans céréales",
                    description: "Caractéristique de la gamme de croquettes.",
                    weight: "0g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Densité énergétique",
                    description: "Les portions doivent être adaptées à l'activité du chat.",
                    weight: "410kcal/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Smilla Renal",
            scoreRange: 76,
            image: "smilla renal",
            price: 14.99,
            isFavorite: false,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines contrôlées",
                    description: "Apport protéique adapté à la formulation rénale.",
                    weight: "24g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au bon fonctionnement digestif.",
                    weight: "3.5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Phosphore",
                    description: "Teneur contrôlée dans le cadre d'une formulation rénale.",
                    weight: "0.4g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Apport énergétique à surveiller selon les besoins du chat.",
                    weight: "19g/100g",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Usage vétérinaire",
                    description: "Ne convient pas systématiquement aux chats en bonne santé.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "IAMS Kitten",
            scoreRange: 68,
            image: "imas kitten",
            price: 12.49,
            isFavorite: false,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent au développement musculaire du chaton.",
                    weight: "35g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Énergie",
                    description: "Répond aux besoins énergétiques liés à la croissance.",
                    weight: "420kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Vitamines et minéraux",
                    description: "Participent au développement de l'organisme.",
                    weight: "unknown",
                    color: .gray
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Alimentation spécifique",
                    description: "Formule destinée aux chatons plutôt qu'aux chats adultes.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Concept for Life Maine Coon",
            scoreRange: 81,
            image: "concept for life main coon",
            price: 18.99,
            isFavorite: true,
            animalType: "Chat",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent au maintien de la masse musculaire.",
                    weight: "34g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au transit intestinal.",
                    weight: "3.5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Formulation spécifique",
                    description: "Aliment destiné aux Maine Coon adultes.",
                    weight: "unknown",
                    color: .gray
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Apport énergétique nécessitant des portions adaptées.",
                    weight: "20g/100g",
                    color: .orange
                )
            ]
        ),
        
        // dog food
        
        FoodData(
            name: "Briantos Senior",
            scoreRange: 58,
            image: "biantos.riz.pour.chien",
            price: 29.99,
            isFavorite: false,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Matières grasses modérées",
                    description: "Peuvent faciliter la maîtrise des apports énergétiques.",
                    weight: "7g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au transit digestif.",
                    weight: "5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Glucosamine et chondroïtine",
                    description: "Composants utilisés dans les formulations destinées aux articulations.",
                    weight: "50mg/100g chacune",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Apport protéique",
                    description: "À évaluer selon la masse musculaire et les besoins du chien senior.",
                    weight: "20g/100g",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Glucides",
                    description: "Présence de plusieurs céréales dans la recette.",
                    weight: "52g/100g",
                    color: .red
                )
            ]
        ),
        
        FoodData(
            name: "Concept for Life Medium Senior",
            scoreRange: 79,
            image: "concept.for.life.senior.pour.chien",
            price: 42.99,
            isFavorite: true,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Poulet frais",
                    description: "Source de protéines animales.",
                    weight: "20g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Glucosamine",
                    description: "Composant utilisé dans les formulations articulaires.",
                    weight: "40mg/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Huile de saumon",
                    description: "Source d'acides gras essentiels.",
                    weight: "0.2g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Apport énergétique",
                    description: "La ration doit être adaptée à l'activité du chien senior.",
                    weight: "370.1kcal/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Eukanuba Overweight",
            scoreRange: 72,
            image: "eukanuba.Adulte.dog",
            price: 39.99,
            isFavorite: false,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Contrôle du poids",
                    description: "Formulation destinée aux chiens ayant tendance au surpoids.",
                    weight: "310kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent au maintien de la masse musculaire.",
                    weight: "22g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Peuvent contribuer à la satiété.",
                    weight: "4.5g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Besoins spécifiques",
                    description: "À adapter aux chiens ayant réellement besoin d'un contrôle du poids.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Pro Plan Veterinary Diets Obesity",
            scoreRange: 85,
            image: "proplan.management.pour.chien",
            price: 54.99,
            isFavorite: true,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Gestion du surpoids",
                    description: "Aliment diététique destiné à la gestion du poids.",
                    weight: "290kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Contribuent à préserver les muscles pendant la perte de poids.",
                    weight: "29g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Peuvent favoriser la sensation de satiété.",
                    weight: "12g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Usage vétérinaire",
                    description: "À utiliser dans le cadre d'un programme nutritionnel adapté.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Purizon Original Chicken and Fish",
            scoreRange: 94,
            image: "purizon.sans.cereales.pour.chien",
            price: 49.99,
            isFavorite: true,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines totales",
                    description: "Présence de poulet et de poisson dans la recette.",
                    weight: "41g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Oméga-3",
                    description: "Participent notamment à la santé de la peau et du pelage.",
                    weight: "0.8g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Sans céréales",
                    description: "Caractéristique de la formulation.",
                    weight: "0g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Densité énergétique",
                    description: "Les portions doivent correspondre aux dépenses énergétiques du chien.",
                    weight: "405kcal/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Wolf of Wilderness Soft Senior",
            scoreRange: 83,
            image: "wolf.of.wilderness.poulet.sans.cereales",
            price: 44.99,
            isFavorite: false,
            animalType: "Chien",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines totales",
                    description: "Participent au maintien musculaire du chien senior.",
                    weight: "25g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Humidité",
                    description: "Texture semi-humide potentiellement plus facile à mâcher.",
                    weight: "18g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Sans céréales",
                    description: "Caractéristique de la gamme.",
                    weight: "0g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Apport énergétique",
                    description: "À contrôler selon l'âge et l'activité du chien.",
                    weight: "345kcal/100g",
                    color: .orange
                )
            ]
        ),
        
// bird food
        FoodData(
            name: "Lillebro Graines d'arachide concassées",
            scoreRange: 24,
            image: "lillebro erdnuesse",
            price: 8.99,
            isFavorite: false,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Énergie",
                    description: "Source énergétique utile à certains oiseaux sauvages.",
                    weight: "570kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines végétales",
                    description: "Apportent des acides aminés.",
                    weight: "25g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Aliment naturellement riche en lipides.",
                    weight: "49g/100g",
                    color: .red
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Alimentation incomplète",
                    description: "Ne doit pas constituer l'unique alimentation d'un oiseau.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "NutriBird P15 Tropical",
            scoreRange: 88,
            image: "nutribird tropical",
            price: 15.69,
            isFavorite: true,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent à l'entretien des muscles et du plumage.",
                    weight: "15g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Calcium",
                    description: "Participe au maintien de la structure osseuse.",
                    weight: "0.9g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Vitamine D3",
                    description: "Participe au métabolisme du calcium.",
                    weight: "165IU/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au fonctionnement digestif.",
                    weight: "3.5g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Apport à évaluer selon l'espèce et l'activité du perroquet.",
                    weight: "16g/100g",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Sucre ajouté",
                    description: "Quantité de sucre ajouté à vérifier dans la composition.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Bird's Best Graines de tournesol décortiquées",
            scoreRange: 22,
            image: "birds best_",
            price: 9.99,
            isFavorite: false,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Énergie",
                    description: "Source énergétique pour les oiseaux granivores.",
                    weight: "585kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Acides gras insaturés",
                    description: "Participent à différentes fonctions de l'organisme.",
                    weight: "40g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Les graines de tournesol sont naturellement riches en lipides.",
                    weight: "51g/100g",
                    color: .red
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Alimentation incomplète",
                    description: "Ne couvre pas à elle seule tous les besoins nutritionnels.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Country's Best GOLD 4 Mix",
            scoreRange: 80,
            image: "menu nature4season",
            price: 21.99,
            isFavorite: false,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent à l'entretien de l'organisme.",
                    weight: "15g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Calcium",
                    description: "Nutriment important pour les poules pondeuses.",
                    weight: "3.5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Formulation pour la ponte",
                    description: "Alimentation destinée aux poules pondeuses.",
                    weight: "unknown",
                    color: .gray
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Espèce spécifique",
                    description: "Ne convient pas systématiquement aux perroquets ou aux oiseaux sauvages.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        FoodData(
            name: "Versele-Laga Menu Nature 4 saisons",
            scoreRange: 65,
            image: "Versele-Laga Menu Nature 4 saisons",
            price: 11.99,
            isFavorite: true,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Diversité des graines",
                    description: "Propose différentes sources alimentaires aux oiseaux sauvages.",
                    weight: "unknown",
                    color: .gray
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Énergie",
                    description: "Complète les ressources alimentaires disponibles dans la nature.",
                    weight: "390kcal/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines végétales",
                    description: "Participent à l'entretien de l'organisme.",
                    weight: "12g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Équilibre nutritionnel",
                    description: "Le mélange ne garantit pas une ration complète pour toutes les espèces.",
                    weight: "unknown",
                    color: .gray
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "La teneur dépend de la proportion des différentes graines.",
                    weight: "15g/100g",
                    color: .orange
                )
            ]
        ),
        
        FoodData(
            name: "Flocons de petits pois",
            scoreRange: 48,
            image: "flocken_4",
            price: 4.99,
            isFavorite: false,
            animalType: "Oiseau",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines végétales",
                    description: "Source complémentaire de protéines.",
                    weight: "22g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au fonctionnement digestif.",
                    weight: "6g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Glucides",
                    description: "Les petits pois contiennent naturellement de l'amidon.",
                    weight: "55g/100g",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Aliment complémentaire",
                    description: "Ne remplace pas une alimentation complète adaptée à l'espèce.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),
        
        //rabbit food
        
        FoodData(
            name: "JR Farm Chips de banane",
            scoreRange: 22,
            image: "bananenchips",
            price: 2.99,
            isFavorite: false,
            animalType: "Lapin",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au fonctionnement du transit intestinal.",
                    weight: "4.2g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Banane",
                    description: "Source naturelle de glucides et de nutriments.",
                    weight: "72g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Matières grasses",
                    description: "Teneur élevée en lipides liée notamment à la présence d'huile de coco.",
                    weight: "28.9g/100g",
                    color: .red
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Sucres naturels",
                    description: "Les sucres naturellement présents dans la banane nécessitent une consommation limitée.",
                    weight: "unknown",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Aliment complémentaire",
                    description: "Friandise occasionnelle qui ne doit pas remplacer l'alimentation quotidienne.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),

        FoodData(
            name: "Trixie Balle de foin avec citrouille et carotte",
            scoreRange: 90,
            image: "foin trixie",
            price: 6.29,
            isFavorite: false,
            animalType: "Lapin",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Foin",
                    description: "Source de fibres favorisant le transit intestinal et la mastication.",
                    weight: "90g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Carotte",
                    description: "Source naturelle de bêta-carotène.",
                    weight: "5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Citrouille",
                    description: "Apporte des fibres et des micronutriments.",
                    weight: "5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Sans céréales",
                    description: "Ne contient aucune céréale.",
                    weight: "0g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Sans sucres ajoutés",
                    description: "Ne contient pas de sucres ajoutés.",
                    weight: "0g/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Aliment complémentaire",
                    description: "Ne remplace pas le foin disponible à volonté ni une alimentation équilibrée.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        ),

        FoodData(
            name: "Vitakraft Menu Vital",
            scoreRange: 48,
            image: "vitakraft menu lapin",
            price: 19.99,
            isFavorite: false,
            animalType: "Lapin",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Participent au fonctionnement du système digestif.",
                    weight: "14g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Luzerne",
                    description: "Source végétale de fibres, de protéines et de minéraux.",
                    weight: "10.6g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Vitamine A",
                    description: "Participe au fonctionnement du système immunitaire et de la vision.",
                    weight: "1277.3IU/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Vitamine D3",
                    description: "Participe au métabolisme du calcium et à la santé osseuse.",
                    weight: "98.1IU/100g",
                    color: .green
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Céréales",
                    description: "Proportion importante de céréales pouvant entraîner un apport excessif en amidon.",
                    weight: "41.6g/100g",
                    color: .red
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Teneur en fibres modérée",
                    description: "Teneur en fibres relativement faible pour les besoins digestifs du lapin.",
                    weight: "14g/100g",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Alimentation sélective",
                    description: "Le mélange de graines et de granulés peut encourager le tri des aliments.",
                    weight: "unknown",
                    color: .orange
                )
            ]
        ),

        FoodData(
            name: "Beaphar Care+",
            scoreRange: 88,
            image: "beaphar care lapin",
            price: 25.99,
            isFavorite: false,
            animalType: "Lapin",
            nutritionBenefits: [
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Fibres",
                    description: "Teneur élevée en fibres favorisant le bon fonctionnement du transit intestinal.",
                    weight: "25g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Protéines",
                    description: "Participent au maintien de la masse musculaire.",
                    weight: "12g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Matières grasses modérées",
                    description: "Faible teneur en lipides facilitant la maîtrise des apports énergétiques.",
                    weight: "2.1g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Calcium",
                    description: "Participe au maintien de la santé osseuse et dentaire.",
                    weight: "0.51g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Oméga-3",
                    description: "Participent notamment à la santé de la peau et du pelage.",
                    weight: "0.03g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Oméga-6",
                    description: "Contribuent au maintien des fonctions de l'organisme.",
                    weight: "0.5g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Prébiotiques",
                    description: "Les MOS et FOS contribuent à l'équilibre de la flore intestinale.",
                    weight: "0.11g/100g",
                    color: .green
                ),
                NutritionData(
                    icon: "cube",
                    type: "benefit",
                    title: "Granulés homogènes",
                    description: "La composition uniforme des granulés limite le tri des aliments.",
                    weight: "unknown",
                    color: .gray
                )
            ],
            nutritionDrawbacks: [
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Présence de céréales",
                    description: "Contient notamment du maïs, de la farine de blé et de l'amidon de blé.",
                    weight: "unknown",
                    color: .orange
                ),
                NutritionData(
                    icon: "cube",
                    type: "drawback",
                    title: "Alimentation spécifique",
                    description: "Formulation destinée aux lapins âgés d'au moins 10 mois.",
                    weight: "unknown",
                    color: .gray
                )
            ]
        )
    ]





