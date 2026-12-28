//
//  SwiftUIView.swift
//  PetCie
//
//  Created by apprenant110 on 16/12/2026.
//

import SwiftUI
import Combine


class ListingViewModel: ObservableObject {

    @Published var listings: [ListingData] = generatePosts

    func addListing(_ listing: ListingData) {
        listings.append(listing)
    }
}
