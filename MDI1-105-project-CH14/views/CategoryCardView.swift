//
//  CategoryCardView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct CategoryCardView: View {
    
    let platform: Platform
    @Binding var selectedPlatform: Platform?
    
    private var isSelected: Bool { selectedPlatform == platform }
    
    var body: some View {
        
            VStack(spacing:10){
                Image(systemName: platform.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .padding(8)
                    .background(isSelected ? .blue : Color("BackgroundColor"))
                    .clipShape(.circle)
                    .foregroundStyle(.white)
                
                Text(platform.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.black)
            }
            .frame(width: 100, height: 100)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .onTapGesture {
                selectedPlatform = isSelected ? nil : platform
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(platform.rawValue) language")
            .accessibilityHint("Filter only the \(platform.rawValue) languagues")
        
    }
}

#Preview {
    CategoryCardView(
        platform: .web,
        selectedPlatform: .constant(.web)
    )
}
