//
//  AccessibilityView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 01/12/26.
//

import SwiftUI

struct AccessibilityView: View {
    @State private var volume: Double = 0.0
    
    var body: some View {
        Text("Accessibility Practice")
            .font(.largeTitle)
            .accessibilityAddTraits(.isHeader)
        
        Text("Accessibility Practice")
            .font(.system(size: 34))
        
        // MARK: - Label
        
        Button{
          // Code
        } label: {
            Image(systemName: "heart.fill")
        }
        .accessibilityLabel("Like")
        .accessibilityHint("Added to the favorites list")
        
        // MARK: - Value
        
        Slider(
            value: $volume
        )
        .accessibilityValue("\(volume * 100, specifier: "%.0f") percent")
    }
}

#Preview {
    AccessibilityView()
}
