//
//  NutritionData.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct NutritionData: Identifiable {
    var id : UUID = UUID()
    var icon : String
    var type : String // "benefit" or "drawback"
    var title : String
    var description : String
    var weight : String
    var color: Color = .gray
    
}


