
//  MessageWithAuthorView.swift
//  PetCie
//
//  Created by apprenant101 on 15/12/2026


import SwiftUI

struct ChatView: View {
    var item: MessagesData
    @State private var message = ""
    @State private var messages: [String] = []
    
    var body: some View {
        
        VStack {
            ZStack {
                Rectangle()
                    .fill(.lightHover)
                    .frame(height: 100)
                
                
                Image(item.authorImage)
                    .resizable()
                    .frame(width: 90, height: 90)
                    .clipShape(Circle())
                    .padding(.trailing, 250)
                
                Text(item.author)
                    .font(.title)
                    .padding(.leading, 85)
                
            }
            
            ScrollView {
                VStack {
                    
                    
                    ForEach(messages, id: \.self) { msg in
                        HStack {
                            
                            if msg.hasPrefix("Moi :") {
                                
                                Spacer()
                                Text(msg.replacingOccurrences(of: "Moi :", with: ""))
                                    .padding()
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(20)
                                
                            } else {
                                if msg == "Bot :chiwawa" {
                                    Image("chiwawa")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 200)
                                        .cornerRadius(20)
                                    Spacer()
                                } else {
                                    Text(msg.replacingOccurrences(of: "Bot :", with: ""))
                                        .padding()
                                        .background(Color.gray.opacity(0.2))
                                        .foregroundColor(.primary)
                                        .cornerRadius(20)
                                    
                                    Spacer()
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            
            HStack {
                
                TextField("Écrire un message...", text: $message)
                    .padding()
                    .background(Color.gray.opacity(0.17))
                    .cornerRadius(30)
                
                Button {
                    
                    if !message.isEmpty {
                        
                        let texte = message
                        
                        messages.append("Moi :" + texte)
                        message = ""
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            messages.append("Bot :" + reponse(texte))
                        }
                    }
                    
                } label: {
                    
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.green)
                }
            }
            .padding()
        }
        .background(.lightHover)
    }
    
    func reponse(_ texte: String) -> String {
        
        let msg = texte.lowercased()
        
        if msg.contains("bonjour") || msg.contains("salut") {
            return "Salut ! Comment tu vas ?"
        }
        
        if msg.contains("bien") || msg.contains("cava") {
            return "Oui, ça va très bien !"
        }
        
        if msg.contains("Aime tu les chien ?") || msg.contains("ww t'aime les chien") {
            return "J'adore les chiens ! Tu en as un ?"
        }
        
        if msg.contains("Oui j'ai un chien, et toi ?") || msg.contains("ww g ett") {
            return "Oui, j'ai un petit chiwawa qui se nome jule"
        }
        
        if msg.contains("As tu une photo ?") || msg.contains("ww ta une photo en tack tack") {
            return "Oui, je peux t'en montrer une !"
        }
        
        if msg.contains("Merci") {
            return "chiwawa"
        }
        
        if msg.contains("Il est moche") || msg.contains("il est vla moche, on dirai une paralisie du sommeil") {
            return "Bah ta geule"
        }
        
        return "..."
    }
}




#Preview {
    ChatView(item: messages[0])
}
