//
//  DummyView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct DummyView: View {
    var body: some View {
        VStack{
            HStack{
                Text("Icon")
                VStack{
                    Text("Anonyme")
                    Text("Message longggggggggggggg")
                }
                
            }
        }
        .padding(20)
        .frame(maxWidth:.infinity)
       
        .background(.green)
        .clipShape(
            RoundedRectangle(cornerRadius: 20)
        )
        .padding(20)
        //.frame(maxWidth:.infinity)
    }
}

#Preview {
    DummyView()
}
