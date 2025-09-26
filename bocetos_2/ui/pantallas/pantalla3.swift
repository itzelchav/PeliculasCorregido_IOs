//
//  pantalla3.swift
//  bocetos_2
//
//  Created by alumno on 9/22/25.
//

import SwiftUI

enum SaboresPalomitas: String, CaseIterable, Identifiable{
    case Mantequilla, Naturales, QuesoChedar, Doritos, Proteina, Caramelo
    var id: Self { self }
}

enum Peliculas_a_ver: String, CaseIterable, Identifiable{
    case TheGreatestShowman, ElExtrañoMundoDeJack, SonComoNiños, Coraline, BreakingBadElCamino, Mulan
    var id: Self { self }
}

enum Lugar_para_ver: String, CaseIterable, Identifiable{
    case Sala, Cine, PaginaPirata
    var id: Self { self }
}

enum Comida_para_acompañar: String, CaseIterable, Identifiable{
    case Palomitas, Nachos, Chocolates, Hotdogs, Nieve
    var id: Self { self }
}

struct pantalla3: View {
    /*@State var valor_slider = 50.0
    @State private var selectedColor: Color = .red
    @State private var cantidad: Int = 1
    @State private var saborSeleccionado: Int = 1*/
    
    @State var quiere_peliculas: Bool = false
    @State var quiere_lugar: Bool = false
    @State var quiere_comida: Bool = false
    @State var sabor_Palomitas: SaboresPalomitas = .Mantequilla
    @State var peliculas: Peliculas_a_ver = .TheGreatestShowman
    @State var lugar: Lugar_para_ver = .Sala
    @State var comida: Comida_para_acompañar = .Palomitas
    
    var body: some View {
      
        ScrollView(){
 
            VStack {
                Text("Formulario de: En efecto, es cine🚬")
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 10).stroke(Color.red, lineWidth: 3))
                
                
                
                HStack{
                    Spacer()
                    Text("Quieres ver una pelicula?")
                    Spacer()
       
                    CajaSeleccionada(checado: $quiere_peliculas, tamaño: 30)
                    
                   
                    Spacer()
                    
                    
                }
                Spacer()
                
                HStack{
                    if(quiere_peliculas == true){

                        Text("Cual pelicula?")

                        Picker(selection: $peliculas, label: Text("Peliculas a elegir")) {
                            Text("The Greatest Showman").tag(Peliculas_a_ver.TheGreatestShowman)
                            Text("El extraño mundo de Jack").tag(Peliculas_a_ver.ElExtrañoMundoDeJack)
                            Text("Son como niños").tag(Peliculas_a_ver.SonComoNiños)
                            Text("Coraline").tag(Peliculas_a_ver.Coraline)
                            Text("Breaking Bad: El Camino").tag(Peliculas_a_ver.BreakingBadElCamino)
                            Text("Mulan").tag(Peliculas_a_ver.Mulan)
                        }

                    }
                }
                HStack{
                    Spacer()
                    Text("Donde la vas a ver?")
                    
                    Spacer()
                    CajaSeleccionada(checado: $quiere_lugar, tamaño: 30)
                    Spacer()
                    if(quiere_lugar == true){
                        Picker(selection: $lugar, label: Text("Lugar a elegir")) {
                            Text("Sala").tag(Lugar_para_ver.Sala)
                            Text("Cine").tag(Lugar_para_ver.Cine)
                            Text("Pagina pirata").tag(Lugar_para_ver.PaginaPirata)

                        }
 
                    }
                    
                }
                
                HStack{
                    Spacer()
                    Text("Con que la vas a acompañar?")
                    Spacer()
                    CajaSeleccionada(checado: $quiere_comida, tamaño: 30)
                    Spacer()
                    if(quiere_comida == true){
                        Picker(selection: $comida, label: Text("Comida a elegir")) {
                            Text("Palomitas").tag(Comida_para_acompañar.Palomitas)
                            Text("Nachos").tag(Comida_para_acompañar.Nachos)
                            Text("Chocolates").tag(Comida_para_acompañar.Chocolates)
                            Text("Hotdogs").tag(Comida_para_acompañar.Hotdogs)
                            Text("Nieve").tag(Comida_para_acompañar.Nieve)
                        }
 
                    }
                    
                }
                Spacer()
                Spacer()

                AsyncImage(url: URL(string: "https://i.kym-cdn.com/photos/images/newsfeed/002/759/198/26d.jpg")) { image in
                    image
                        .resizable()
                        .frame(width: 350, height: 450)
                } placeholder: {
                    ProgressView()
                }
                
               
                
            }
        }
    }
}


#Preview {
    pantalla3()
        .environment(ControladorBasico())
}
