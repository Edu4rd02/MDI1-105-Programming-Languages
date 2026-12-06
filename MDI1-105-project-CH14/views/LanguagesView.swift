//
//  LanguagesView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 05/12/26.
//

import SwiftUI

struct LanguagesView: View {
    
    @State private var selectedPlatform: Platform? = nil
    @State private var searchText: String = ""
    
    private var filteredLanguages: [ProgrammingLanguage] {
        var result = ProgrammingLanguage.mocks
        
        if let selectedPlatform {
            result = result.filter{ $0.platforms.contains(selectedPlatform) }
        }
        
        if (searchText != ""){
            result = result.filter{ $0.name.localizedCaseInsensitiveContains(searchText) }
        }
        
        return result
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 35){
                
                // Mark: -Title & Search Box
                VStack(spacing: 20){
                    Text("Learn about\nprogramming languages!")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                    
                    TextField("Swift...", text: $searchText)
                        .padding(10)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                        .padding(.horizontal, 80)
                }
                
                // Mark: -Categories & Top Specialist
                VStack(spacing:20){
                    // Categories
                    VStack(spacing:20){
                        HStack{
                            Text("Categories")
                                .font(.title2)
                                .bold()
                            Spacer()
                            NavigationLink(destination: CategoriesView()){
                                Text("See all")
                                    .font(.callout)
                                    .bold()
                                    .foregroundStyle(Color("BackgroundColor"))
                            }
                        }
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack(spacing:20){
                                ForEach(Platform.allCases, id:\.self) { platform in
                                    CategoryCardView(
                                        platform: platform,
                                        selectedPlatform: $selectedPlatform
                                    )
                                }
                            }
                        }
                    }
                    
                    // Top Specialist
                    VStack(alignment: .leading,spacing:20){
                        Text("Top languages")
                            .font(.title2.bold())
                        
                        ScrollView(.vertical, showsIndicators: false){
                            VStack(spacing: 20){
                                ForEach(filteredLanguages){ language in
                                    LanguageCardView(language: language)
                                }
                            }
                        }
                    }
                    
                }
                .padding(30)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color("SurfaceColor"))
                
            } // Vstack - Main
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("BackgroundColor"))
            
        } // NavigationStack
    } // Body
} // LanguagesView

#Preview {
    LanguagesView()
}
