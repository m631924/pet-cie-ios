//
//  FoodRawView.swift
//  PetCie
//
//  Created by apprenant115 on 16/12/2026.
//

import SwiftUI

struct FoodRawView: View {
    var food: FoodData
    
    var body: some View {
        HStack(spacing: 12) {
            Image(food.image)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .background(.white, in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(food.name)
                    .font(.headline)
                    .foregroundStyle(.darkGreen)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(food.animalType)
                    .font(.caption)
                    .foregroundStyle(.gray)

                HStack(spacing: 6) {
                    Circle()
                        .fill(food.scoreColor)
                        .frame(width: 10, height: 10)
                    Text("\(food.scoreRange)/100")
                        .font(.caption)
                        .bold()
                        .foregroundStyle(.darkGreen)
                }
            }

            Spacer()

            Text("\(food.price, specifier: "%.2f") €")
                .font(.subheadline)
                .bold()
                .foregroundStyle(.darkGreen)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    FoodRawView(food: foodLists[0])
}
