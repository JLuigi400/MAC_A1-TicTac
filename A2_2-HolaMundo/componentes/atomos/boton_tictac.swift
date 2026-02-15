//
//  boton_tictac.swift
//  A2_2-HolaMundo
//
//  Created by alumno on 2/13/26.
//

import SwiftUI

struct BotonTicTac: View {
    @State var opcion_mostrar = 0
    @State var nombre_jugador = ""
    
    let opciones = ["-", "X", "O"]
    
    var body: some View{
        VStack{
            
            if(opcion_mostrar == 0 ){
                Text("  -  ")
                    .padding(10)
                    .font(Font.largeTitle)
                    .background(Color.gray)
                    .cornerRadius(8)
            } else if (opcion_mostrar == 1){
                Text(" O ")
                    .padding(10)
                    .font(Font.largeTitle)
                    .background(Color.blue)
                    .cornerRadius(8)
            } else if (opcion_mostrar == 2){
                Text(" X ")
                    .padding(10)
                    .font(Font.largeTitle)
                    .background(Color.red)
                    .cornerRadius(8)
            }
        }
        .onTapGesture {
        opcion_mostrar = opcion_mostrar + 1
        opcion_mostrar = opcion_mostrar % 3
    }
    }
}

#Preview {
    BotonTicTac()
}
