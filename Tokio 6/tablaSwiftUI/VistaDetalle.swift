//
//  VistaDetalle.swift
//  Tokio 6
//
//  Created by Osasu sanchez on 18/1/26.
//

import SwiftUI

struct VistaDetalle: View {
   
    @State var artistaCancion : Cancion?
    var body: some View {
        
        VStack(alignment: .leading) {
            ScrollView(.vertical, showsIndicators: false){
                
                
                AsyncImage(url: URL(string: artistaCancion?.imagen.absoluteString ?? URL.album1.absoluteString)){ phase in
                    switch phase {
                        
                    case.empty:
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .frame(height: 402 )
                    case .success(let image):
                        image.resizable()
                            .frame(maxWidth: .infinity)
                            .frame(height: 402)
                    case.failure:
                        Image(systemName: "photo")
                            .resizable()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .frame(maxWidth: .infinity)
                            .frame(height: 402 )
                        
                    default:
                        EmptyView()
                    }
                    
                }
                VStack(alignment: .leading){
                    VStack (alignment: .leading){
                        Text(artistaCancion?.nombre ?? "La Dificil")
                            .font(Font.largeTitle.bold())
                        
                        Text("Autor: \(artistaCancion?.artista.nombre ?? "Aki")")
                            .font(.title2)
                    }
                    
                    Divider()
                    
                    VStack(alignment: .leading){
                        Text("Album")
                            .font(Font.title.bold())
                        
                        Text(artistaCancion?.album ?? "Sin Album")
                    }
                    Divider()
                    
                    VStack(alignment: .leading){
                        
                        Text("Genero")
                            .font(Font.title.bold())
                        
                        Text(artistaCancion?.genero.joined(separator: ", ") ?? "Indefinido")
                    }
                    Divider()
                    HStack {
                        VStack(alignment: .leading){
                            Text ("Duracion")
                                .font(Font.title.bold())
                            
                            Text(artistaCancion?.duracionFormated ?? "0:00")
                        }
                    }
                }
                
                .padding(.leading, 10)
                Spacer()
                
            }
            .frame(maxWidth: .infinity)
            
            .ignoresSafeArea(edges: .all)
            
            
            Spacer()
            
            
        }
    }
}

struct celda: View {
   let  canciones: Cancion
    var body: some View {
        
        VStack{
            HStack{
                AsyncImage(url: canciones.imagen ){ phase in
                    switch phase {
        
                    case.empty:
                        ProgressView()
                            .frame(width: 170, height: 170 )
                    case .success(let image):
                        image.resizable()
                            
                            .frame(width: 170, height: 170 )
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .clipped()
                        
                    case .failure:
                        Image(systemName: "photo")
                            .resizable()
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .frame(width: 170, height: 170)
                        
                    default:
                        EmptyView()
                    }
                }
               
                VStack (alignment: .leading){
                    Text (canciones.nombre)
                        .font(.title2.bold())
                    
                    Text(canciones.artista.nombre)
                        .font(.subheadline)
                    Spacer()
                }
                .padding(.top,30)
                Spacer()
               
            }
        }
            .frame(maxWidth: .infinity)
            .frame(height: 150)
    }
    
}

#Preview {
   let ca = Cancion(
    id: "1", nombre: "La Dificil",
        genero: ["Reggeton", "Pop"],
        artista: Artista(nombre: "Bad Bunny", genero: "Reggeton"),
        album: "YHLQMDLG",
        duracion: 163,imagen: URL.album3)
    
    VistaDetalle(artistaCancion: ca)
}
#Preview ("detalle celda"){
    let ca = Cancion(
        id: "1", nombre: "La Dificil",
        genero: ["Reggeton", "Pop"],
        artista: Artista(nombre: "Bad Bunny", genero: "Reggeton"),
        album: "YHLQMDLG",
        duracion: 163,imagen: URL.album3)
    
    celda(canciones: ca)
    
}


