//
//  ContentView.swift
//  ScrollApp
//
//  Created by Gustavo Vasquez on 06/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(1...30, id: \.self) {index in
                    let esPar = (index % 2 == 0)
                    Text("Elemento \(index)")
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
