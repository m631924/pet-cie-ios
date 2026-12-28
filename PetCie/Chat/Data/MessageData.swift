//
//  MessageData.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import Foundation

struct MessagesData: Identifiable {
    var id: UUID = UUID()
    var author : String
    var authorImage: String // l'image du user qui s'affiche sur le message
    var chat : ChatData
    var lastMessage: String //{
        //return chat.conversation.last
   // }
    var lastMessageDate: String
    var isRead: Bool

}

var messages: [MessagesData] = [

    MessagesData(
        author: "Fernando",
        authorImage: "user1",
        chat: ChatData(conversation: [
            "Salut ! Tu as quel animal ?",
            "J'ai un berger australien ! Et toi ?",
            "J'ai deux chats, ils s'appellent Luna et Milo."
        ]),
        lastMessage: "J'ai deux chats, ils s'appellent Luna et Milo.",
        lastMessageDate: "12:45",
        isRead: false
    ),

    MessagesData(
        author: "Mathis",
        authorImage: "user2",
        chat: ChatData(conversation: [
            "Coucou !",
            "J'ai vu les photos de ton chien, il est magnifique !",
            "Merci beaucoup !"
        ]),
        lastMessage: "Merci beaucoup !",
        lastMessageDate: "Hier",
        isRead: true
    ),

    MessagesData(
        author: "Sophie",
        authorImage: "user3",
        chat: ChatData(conversation: [
            "Salut, tu connais cette race de chat ?",
            "Oui, c'est un Maine Coon !",
            "Ils sont vraiment impressionnants."
        ]),
        lastMessage: "Ils sont vraiment impressionnants.",
        lastMessageDate: "Hier",
        isRead: false
    ),
    MessagesData(
            author: "Hugo",
            authorImage: "user4",
            chat: ChatData(conversation: [
                "Tu as des conseils pour éduquer un chiot ?",
                "Il faut surtout être patient et régulier !"
            ]),
            lastMessage: "Il faut surtout être patient et régulier !",
            lastMessageDate: "Lundi",
            isRead: true
        ),

        MessagesData(
            author: "Ayité",
            authorImage: "user5",
            chat: ChatData(conversation: [
                "Tu as des conseils pour éduquer un chiot ?",
                "Il faut surtout être patient et régulier !"
            ]),
            lastMessage: "waah, hugo t'est trop fort !",
            lastMessageDate: "Lundi",
            isRead: true
        ),

        MessagesData(
            author: "F-X",
            authorImage: "user6",
            chat: ChatData(conversation: [
                "Tu as des conseils pour éduquer un chiot ?",
                "Il faut surtout être patient et régulier !"
            ]),
            lastMessage: "Hugo, t'est vraiement imprésionant !",
            lastMessageDate: "Lundi",
            isRead: true
        )
    ]
