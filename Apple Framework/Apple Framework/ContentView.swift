//
//  ContentView.swift
//  Apple Framework
//
//  Created by Aditya Kaura on 28/05/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image("app-clip")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("App Clip")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
