//
//  NewListingView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//
/*
import SwiftUI

struct NewListingView2: View {
    @State var idType : String = "adopt"
    @State var adoptColor : Color = Color.light
    @State var LostFoundColor : Color = Color.light
    let buttonNames : [String] = ["Adopter", "Disparu/trouvé", "Pet sitting"]
    let listingTypes : [String] = ["adopt", "lostFound", "petSitting"]
    let indexes : [Int] = [0, 1, 2]
    
    var body: some View {
        print("1"+type)

        VStack{
            HStack {
                ForEach(indexes, id: \.self){ index in
                    //Text("wow")
                    
                    Button {
                        idType = listingTypes[index]
                        
                    } label: {
                        //Text("wow")
                        Text(buttonNames[index])
                            .foregroundStyle( Color.black )
                            .padding(16)
                            .background(Color.light)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 20)
                            )
                    }
                    
                    
                }
                print("2"+type)
                
               
                

            }
            .padding(10)
            .background(Color.lightActive)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(EdgeInsets(top: 20, leading: 8, bottom: 20, trailing: 8))
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.lightHover)
        //Spacer()
        //Text("Hello, World!")
    }
    
}

#Preview {
    NewListingView2()
}
*/
