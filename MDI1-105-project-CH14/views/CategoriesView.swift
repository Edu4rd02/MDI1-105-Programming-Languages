//
//  CategoriesView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct CategoriesView: View {
    var body: some View {
        VStack(spacing: 8){
            Image(systemName: "progress.indicator")
                .font(.largeTitle)
            
            Text("Categories View")
                .font(.largeTitle.bold())
            
            
            Text("Under Construction...")
                .font(.title3)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("BackgroundColor"))
    }
}

#Preview {
    CategoriesView()
}
