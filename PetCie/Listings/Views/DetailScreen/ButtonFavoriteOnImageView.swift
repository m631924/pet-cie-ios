//
//  ButtonFavoriteOnImageView.swift
//  PetCie
//
//  Created by apprenant101 on 11/12/2026.
//

import SwiftUI

struct ButtonFavoriteOnImageView: View {
    @State var favoriteColor: Color = .gray
    @State var detail: ListingData
    
    var body: some View {
        
        // Ici j'ai ajouté le bouton dans le overlay pour cliquer sur l'étoile, quand tu clique sa le rend de couleur jaune, quand tu reclique dessus sa le met de couleur gris (petit problème au début faut cliquer 2 fois dessus pour qu'il marche je pense que c'est à cause de la data)
        
        VStack (spacing: 8) {
            Image(detail.image)
                .resizable()
//                .scaledToFill()
                .clipShape(.rect(cornerRadius: 12))
                .frame(maxWidth: .infinity)
                .frame(height: 400)
            
            // SI vous voulez copier le code du bouton favoris c'est cet section, si vousvoulez le réutiliser (attention la il est ncrémenter dans mon image donc il est dans un overlay)
                .overlay(alignment: .topTrailing){
                    Button {
                        if detail.isFavorite == true {
                            detail.isFavorite = false
                            favoriteColor = .gray
                        } else {
                            detail.isFavorite = true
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
                }
            // fin du boutton
            }
        }
    }


#Preview {
    ButtonFavoriteOnImageView(detail: generatePosts[0])
}
