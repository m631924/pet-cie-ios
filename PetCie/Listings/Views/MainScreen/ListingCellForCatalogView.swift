//
//  categoryView.swift
//  PetCie
//
//  Created by apprenant101 on 10/12/2026.
//

import SwiftUI

struct ListingCellForCatalogView: View {
    let item: ListingData
    
    var isPetsitting: Bool
    var isMissingAndFind: Bool
    
    var body: some View {
        
        // IMPORTANT ceci ressemble beaucoup a ListingCellView mais il ne sont pas la même chose ! Celui la fonctionne uniquement quand tu clique sur une CategoryName (avec le nom de la catégorie et la flèche) ceci fonctionne seulement avec Les ListingsScrolingView (les fichiers qui sont dans se dossier)
        
        NavigationLink {
            if isPetsitting == true {
                ListingDetailView(detail: item, isPetsitting: true, isMissingAndFind: false)
            } else if isMissingAndFind == true {
                ListingDetailView(detail: item, isPetsitting: false, isMissingAndFind: true)
            } else {
                ListingDetailView(detail: item, isPetsitting: false, isMissingAndFind: false)
            }
            
        } label: {
            VStack {
                HStack(spacing: 8) {
                    VStack {
                        if isMissingAndFind == false {
                            Image(item.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 185, height: 185)
                                .clipShape(.rect(cornerRadius: 12))
                        } else {
                            Image(item.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 185, height: 185)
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
                        if isPetsitting == false {
                            Text(item.title)
                                .foregroundStyle(.black)
                                .font(.subheadline)
                                .lineLimit(2)
                        } else {
                            Text(item.author)
                                .foregroundStyle(.black)
                                .font(.subheadline)
                                .lineLimit(1)
                        }
                        
                    }
                    .padding(.bottom, 16)
                    .frame(width: 185)
                    .padding(.horizontal, 8)
                    
                }
            }
            
        }
    }
}

#Preview {
    ListingCellForCatalogView(item: generatePosts[0], isPetsitting: false, isMissingAndFind: true)
}
