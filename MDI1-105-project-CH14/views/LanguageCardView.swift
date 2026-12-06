//
//  LanguageCardView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct LanguageCardView: View {
    
    let language: ProgrammingLanguage
    
    @State private var isLike: Bool = false
    @State private var isExpanded: Bool = false
    
    private var platformsText: String {
        language.platforms.map(\.rawValue).joined(separator: ", ")
    }
    
    var body: some View {
        HStack(alignment: .center) {
            
            Image(language.image)
                .resizable()
                .scaledToFit()
                .frame(width: 45, height: 45)
                .clipShape(.circle)
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(language.name)
                    .font(.callout.bold())
                    .foregroundStyle(Color("BackgroundColor"))
                
                Text(platformsText)
                    .font(.footnote)
                
                Text("$\(language.minSalary, specifier: "%.0f") - $\(language.maxSalary, specifier: "%.0f")")
                    .font(.footnote.bold())
                
                Text(language.description)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(isExpanded ? nil : 1)
                
                Text(isExpanded ? "Show less" : "Read more")
                    .font(.caption)
                    .foregroundStyle(Color("BackgroundColor"))
                    .onTapGesture {
                        isExpanded.toggle()
                    }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(language.name), used for \(platformsText)")
            .accessibilityValue(
                "Rating \(language.rating, specifier: "%.1f") out of 5. Salary from \(language.minSalary, specifier: "%.0f") to \(language.maxSalary, specifier: "%.0f") dollars"
            )
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 8) {
                Image(systemName: isLike ? "heart.fill" : "heart")
                    .foregroundStyle(isLike ? .red : .gray)
                    .onTapGesture {
                        isLike.toggle()
                    }
                    .accessibilityLabel(isLike ? "Remove from favorites" : "Add to favorites")
                    .accessibilityAddTraits(.isButton)
                
                HStack(spacing: 8) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", language.rating))
                }
                .accessibilityHidden(true)
                
                NavigationLink(destination: ProgrammingLanguageView()) {
                    Text("Details")
                        .font(.callout.bold())
                        .padding(.horizontal)
                        .padding(.vertical, 7)
                        .background(Color("BackgroundColor"))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Details about \(language.name)")
                .accessibilityHint("Opens the details screen")
            }
        }
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    NavigationStack {
        LanguageCardView(language: ProgrammingLanguage.mocks[0])
            .padding()
            .background(Color.gray.opacity(0.2))
    }
}
