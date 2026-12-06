//
//  GesturesView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 03/12/26.
//

import SwiftUI

struct GesturesView: View {
    var paragraph: String = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus. Donec nec consectetur nisl. Duis porta scelerisque eros ut egestas. Duis suscipit dignissim risus, eu cursus dolor vulputate nec. Mauris vel aliquet purus."
    
    @State private var isExpanded: Bool = false
    @State private var isLike: Bool = false
    
    var body: some View {
        VStack(spacing: 40){
            // MARK: - Exercise 1 - Tap
            Text("Tap Me")
                .onTapGesture {
                    print("Tapped")
                }
            
            // MARK: - Exercise 2 - Tap - Expand/Compress Text
            Text(paragraph)
                .lineLimit(isExpanded ? nil : 2)
            
            Text(isExpanded ? "Show Less" : "Show More")
                .italic()
                .bold()
                .foregroundStyle(.blue)
                .onTapGesture {
                    isExpanded = !isExpanded
                    print("isExpanded: \(isExpanded)")
                }
            
            // MARK: - Exercise 3 - Double Tap
            Text("Double Tap Me")
                .onTapGesture(count: 2) {
                    print("Double Tapped")
                }
            
            // Mark: - Exercise 4 - Double Tap - Like/Fav
            Image(systemName: isLike ? "heart.fill" : "heart")
                .font(.largeTitle)
                .foregroundStyle(isLike ? .red : .gray)
                .onTapGesture(count: 2) {
                    isLike.toggle()
                    print("isLiked: \(isLike)")
                }
            
            HStack(spacing:20){
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                
                VStack(alignment: .leading){
                    Text("Specialist Name")
                    Text("Specialty")
                    Text("$xxx.xx - $xxx.xx")
                }
                Spacer()
                
                VStack{
                    Image(systemName: isLike ? "heart.fill" : "heart")
                        .foregroundStyle(isLike ? .red : .gray)
                        .onTapGesture(count:2) {
                            isLike.toggle()
                        }
                }
            }
            .padding()
            .background(.cyan)
            .onTapGesture(count:2) {
                isLike.toggle()
            }
        }
        .padding(.horizontal, 30)
    }
}

#Preview {
    GesturesView()
}
