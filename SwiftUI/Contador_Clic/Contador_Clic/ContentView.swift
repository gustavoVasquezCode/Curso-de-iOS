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
    
    // bandera que inicia en false por que no ha pulsado "Click me!"
    @State private var bandera = false
    
    var body: some View {
        VStack {
            
            // Se agrega un boton debajo del Texto
            Button("Click me!") {
                // cambio a true ya que se pulso el boton de Click me!
                bandera = true
                // por cada clic realizado, se almacena en a variable
                contadorClic += 1
            }
            //.buttonStyle(.borderedProminent)
            .buttonStyle(.glass)
            .colorScheme(.dark)
            
            Button("Reset") {
                contadorClic = 0
            }
            .buttonStyle(.glass)
            .colorInvert()
            
            // validamos si el boton no tuvo ningun clic previo
            if bandera == false {
                Text("\nNo has dado ningun clic")
                    .foregroundStyle(.red)
            } else if contadorClic >= 1 {
                // imprime el numero de veces que dio clic en el boton
                Text("\nHas dado \(contadorClic) clics")
                    .foregroundStyle(.green)
            } else {
                Text("\nContador reseteado")
                    .foregroundStyle(.yellow)
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
