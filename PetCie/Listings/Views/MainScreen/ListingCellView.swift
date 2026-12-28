//
//  categoryView.swift
//  PetCie
//
//  Created by apprenant101 on 10/12/2026.
//

import SwiftUI

struct ListingCellView: View {
    let item: ListingData
    var isPetsitting: Bool
    var isMissingAndFind: Bool
    
   
    
    var body: some View {
        
        NavigationLink {
            if isPetsitting == true {
                ListingDetailView(detail: item, isPetsitting: true, isMissingAndFind: false)
            } else if isMissingAndFind == true {
                ListingDetailView(detail: item, isPetsitting: false, isMissingAndFind: true)
            } else {
                ListingDetailView(detail: item, isPetsitting: false, isMissingAndFind: false)
            }
            
        } label: {
            HStack {
                VStack (alignment: .leading){
                    if isMissingAndFind == false {
                        Image(item.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 220, height: 220)
                            .clipShape(.rect(cornerRadius: 12))
                    } else {
                        Image(item.image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 220, height: 220)
                            .clipShape(.rect(cornerRadius: 12))
                            .overlay(alignment: .topTrailing){
                                if item.isMissing {
                                    //trouver
                                    HStack {
                                        Text("Trouvé")
                                            .foregroundStyle(.green)
                                            .font(.footnote)
                                    }
                                    .padding(4)
                                    .background(.light)
                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    .padding(6)
                                    
                                } else {
                                    //disparu
                                    HStack {
                                        Text("Disparu")
                                            .foregroundStyle(.darkGreen)
                                            .font(.footnote)
                                    }
                                    .padding(4)
                                    .background(.red)
                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    .padding(6)
                                }
                            }
                        }
                    
                    if isPetsitting == true {
                        Text(item.author)
                            .foregroundStyle(.black)
                            .font(.subheadline)
                            .lineLimit(1)
                            
                    } else {
                        Text(item.title)
                            .foregroundStyle(.black)
                            .font(.subheadline)
                            .lineLimit(1)
                    }
                        
                        
                }
                .frame(width: 220)
                .padding(.leading, 8)
                Spacer()
            }
        }
    }
}

#Preview {
    ListingCellView(item: generatePosts[0], isPetsitting: false, isMissingAndFind: true)
}
