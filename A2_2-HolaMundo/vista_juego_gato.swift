//
//  vista_juego_gato.swift
//  A2_2-HolaMundo
//
//  Created by alumno on 2/13/26.
//


import SwiftUI

struct VistaJuegoGato: View {
    @State var nombre_jugador = ""
    @State var valor_slider = 0.0
    
    var body: some View {
        
        VStack{
            
            Spacer()
            
            VStack{
                TextField("Ingrese su nombre", text: $nombre_jugador)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(20)
            }
            
            Slider(value: $valor_slider, in: 0...100, step: 1)
            
            ScrollView{
                LazyVStack{
                }
            }
            
            Image("test")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 250)
            
            DatePicker(selection:
                        /*@START_MENU_TOKEN@*/.constant(Date())/*@END_MENU_TOKEN@*/,
                       label: { /*@START_MENU_TOKEN@*/Text("Date")/*@END_MENU_TOKEN@*/ })
            .padding(20)
            
            Color("Color")
            
            HStack{
                Toggle(isOn: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Is On@*/.constant(true)/*@END_MENU_TOKEN@*/) {
                    /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Label@*/Text("Label")/*@END_MENU_TOKEN@*/
                }
            }
            
            Spacer()
            
            VStack{
                Text("Juego del Gato")
                
                HStack{
                    BotonTicTac()
                    BotonTicTac()
                    BotonTicTac()
                }
                HStack{
                    BotonTicTac()
                    BotonTicTac()
                    BotonTicTac()
                }
                HStack{
                    BotonTicTac()
                    BotonTicTac()
                    BotonTicTac()
                }
            }
            
        }
        
    }
}

#Preview {
    VistaJuegoGato()
}
