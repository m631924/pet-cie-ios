//
//  NewListingView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct NewListingView: View {
    
    
    //@EnvironmentObject var listingVM: //ListingViewModel
    @State var listingType : String = "Adoption"  // adopt, lostFound, petSitting
    @State var newListing : ListingData = draftListings[0]

    var body: some View {

        VStack{
            ListingTypeSelectorView(listingType: $listingType)
            
            Text("Créer une nouvelle annonce")
                .foregroundStyle(Color.normalActive)
                .fontWeight(.bold)
                .font(.title2)
            
            ListingFormView(newListing: $newListing, listingType: $listingType)
    
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.lightHover)
        
    }
}

#Preview {
    NewListingView()
}
