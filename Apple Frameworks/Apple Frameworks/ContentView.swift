//
//  ContentView.swift
//  Apple Frameworks
//
//  Created by Aditya Kaura on 27/05/26.
//

import SwiftUI

struct FrameworkGridView: View {
    
    let columns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        NavigationView {
            
            ScrollView {
                
                LazyVGrid(columns: columns, spacing: 20) {
                    
                    ForEach(MockData.frameworks) { framework in
                        
                        FrameworkTitleView(framework: framework)
                    }
                }
                
                
                .padding()
            }
            .navigationTitle("🍎 Frameworks")
        }
    }
}
struct FrameworkTitleView: View {

    let framework: Framework

    var body: some View {

        VStack {

            Image(framework.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)

            Text(framework.name)
                .font(.title2)
                .fontWeight(.semibold)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
        }
    }
}

struct FrameworkGridView_Previews: PreviewProvider {

    static var previews: some View {
        FrameworkGridView()
    }
}
