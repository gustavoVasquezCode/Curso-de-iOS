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
            VStack(spacing: 15) {
                ForEach(1...50, id: \.self) {index in
                    let esPar = (index % 2 == 0)
                    Text("Elemento \(index)")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .background {
                            if index % 2 == 1 {
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(.green)
                            }
                        }
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(.black)
                        )
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
