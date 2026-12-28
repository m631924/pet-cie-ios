//
//  FoodView.swift
//  PetCie
//
//  Created by apprenant115 on 10/12/2026.
//

import SwiftUI

struct FoodView: View {
    @State var food: FoodData = foodLists[0]
    @State var favoriteColor: Color = .gray
    
    var body: some View {
        
        ScrollView{
            
            VStack(spacing: 0){
                ZStack(alignment: .topTrailing){
                    VStack(alignment: .center, spacing: 10){
                        Image(food.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 190, height: 190)
                            .padding(.top, 50)
                            .padding(.bottom, 15)
                            .frame(maxWidth: .infinity)
                        Text(food.name)
                            .font(.title2)
                            .foregroundStyle(.darkGreen)
                            .bold()
                        Text("\(food.scoreRange)/100")
                            .font(.title3)
                            .foregroundStyle(.darkGreen)
                            .bold()
                            .multilineTextAlignment(.center)
                        HStack(alignment: .center){
                            Text(food.scoreDescription)
                                .font(.headline)
                                .foregroundStyle(.darkGreen)
                            Circle()
                                .fill(food.scoreColor)
                                .frame(width: 15, height: 15)
                        }
                        .frame(maxWidth: .infinity)
                        
                        Text("\(food.price, specifier: "%.2f") €")
                            .font(.headline)
                            .foregroundStyle(.darkGreen)
                    }
                    Button {
                        if food.isFavorite == true {
                            food.isFavorite = false
                            favoriteColor = .gray
                        } else {
                            food.isFavorite = true
                            favoriteColor = .yellow
                        }
                        
                    } label: {
                        Image(systemName: "star.fill")
                            .foregroundStyle(favoriteColor)
                            .font(.title)
                            .padding(4)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .padding(12)
                        
                    }
                    Divider()
                }
                
                Spacer()
                
                
                
                VStack(alignment: .leading, spacing: 10){
                    
                    Text("Bénéfices Nutritionnels")
                        .font(.title3)
                        .foregroundStyle(.darkGreen)
                        .bold()
                        .padding()
                    ForEach(food.nutritionBenefits) {nutrition in
                        HStack (alignment: .center, spacing: 12){
                            Image(systemName: "cube")
                                .font(.title2)
                                .foregroundStyle(.darkGreen)
                                .frame(width: 20)
                            //                                .padding()
                            VStack(alignment: .leading){
                                Text(nutrition.title)
                                    .font(.headline)
                                    .foregroundStyle(.darkGreen)
                                    .frame(width: 100, alignment: .leading)
                                Text(nutrition.description)
                                    .font(.callout)
                                    .foregroundStyle(.darkGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            Text(nutrition.weight)
                                .font(.callout)
                                .foregroundStyle(.darkGreen)
                            Circle()
                                .fill(nutrition.color)
                                .frame(width: 10, height: 10)
                                .padding(.horizontal, 8)
                        }
                        
                        Divider()
                        
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 8)
                        Spacer()
                    }
                }
                
                .padding(12)
                .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
                .padding(.horizontal, 6)
                .frame(maxWidth: .infinity)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 10){
                    
                    Text("Désavantages Nutritionnels")
                        .font(.title2)
                        .foregroundStyle(.darkGreen)
                        .bold()
                        .padding()
                    ForEach(food.nutritionDrawbacks) {nutrition in
                        HStack (alignment: .center, spacing: 12){
                            Image(systemName: "cube")
                                .font(.title)
                                .foregroundStyle(.darkGreen)
                                .frame(width: 20)
                            VStack(alignment: .leading){
                                Text(nutrition.title)
                                    .font(.headline)
                                    .foregroundStyle(.darkGreen)
                                    .frame(width: 100, alignment: .leading)
                                Text(nutrition.description)
                                    .font(.callout)
                                    .foregroundStyle(.darkGreen)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            Text(nutrition.weight)
                                .font(.callout)
                                .foregroundStyle(.darkGreen)
                            Circle()
                                .fill(nutrition.color)
                                .frame(width: 10, height: 10)
                                .padding(.horizontal, 8)
                        }
                        
                        Divider()
                        
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 8)
                        Spacer()
                    }
                }
                
                .padding(12)
                .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .shadow(color: .black.opacity(0.05), radius: 6, y: 3)
                .padding(.horizontal, 6)
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 20)
        .scrollContentBackground(.hidden)
        .background(.lightHover)
        
    }
    
}
#Preview {
    FoodView(food: foodLists[0])
}
