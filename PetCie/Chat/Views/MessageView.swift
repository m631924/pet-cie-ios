//
//  testMessage.swift
//  PetCie
//
//  Created by apprenant103 on 10/12/2026.
//

import SwiftUI

struct MessageView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                //            VStack{
                //                Text("Message")
                //                    .font(.largeTitle)
                //                    .padding(50)
                //
                //            }
                
                VStack{
                    ForEach(messages) { message in
//                        VStack{
//                            
//                            Text(message.author)
//                            Text(message.authorImage)
//                            Text(message.lastMessage)
//                        }
//                        .padding()
//                        
                        messageRowView(message: message)
                        //messageRowView(namePerson: message.author, messagePerson: message.lastMessage, photoProfile: message.authorImage)
                    }
                   
                    
                }
                
                
                
                
            }
            .navigationTitle("Messages")
            .background(.lightHover)
        }
//        .frame(maxWidth: .infinity,
//               maxHeight: .infinity)
        
    }
        
}

#Preview {
    MessageView()
}
