//
//  ContentView.swift
//  Contador_Clic
//
//  Created by Gustavo Vasquez on 29/11/26.
//

import SwiftUI

struct ContentView: View {
    
    // variable inicial para incremento del boton
    @State private var contadorClic: Int = 0
    
    var body: some View {
        VStack {
            
            // Se agrega un boton debajo del Texto
            Button("Click me!") {
                // por cada clic realizado, se almacena en a variable
                contadorClic += 1
            }
            
            // validamos si el boton no tuvo ningun clic previo
            if contadorClic == 0 {
                Text("\n\nNo has dado ningun clic")
            } else {
                // imprime el numero de veces que dio clic en el boton
                Text("\n\nHas dado \(contadorClic) clics")
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
