    //
    //  SwiftUIViewP2.swift
    //  Tokio 6
    //
    //  Created by Osasu sanchez on 13/1/26.
    //

import SwiftUI

struct SwiftUIViewP2: View {
    
    let canciones : [Cancion] = [
        Cancion(
            id: "1",
            nombre: "La dificil",
            genero: ["Reggeton", "Electropop"],
            artista: Artista(nombre: "Bad Bunny", genero: "Reggeton"),
            album: "YHLQMDLG",
            duracion: 163,
            imagen: URL.album3),
        Cancion(
            id: "2",
            nombre: "I Just Might",
            genero: ["Pop", "R&B"],
            artista: Artista(nombre: "Bruno Mars", genero: "Pop"),
            album: "The Romantic",
            duracion: 213,
            imagen: URL.album1),
        Cancion(
            id: "3",
            nombre: "I'm Still Standing",
            genero: ["Pop"],
            artista:Artista(nombre: "Elton John", genero: "Pop"),
            album:"Too Low for Zero",
            duracion: 183,
            imagen: URL.album2),
        Cancion(
            id: "4",
            nombre: "Lisboa Não Sejas Francesa",
            genero: ["Marcha Popular"] ,
            artista: Artista(nombre: "Amélia rodrigez",genero: "Fado"),
            album: "Amalia Rodrigues (Best of Fado)",
            duracion: 173,
            imagen: URL.album4),
        Cancion(
            id: "5",
            nombre: "Wonderful",
            genero: ["Hip-Hop/Rap"] ,
            artista: Artista(nombre: "Jo Rule",genero: "Hip-Hop/Rap"),
            album: "R.U.L.E.",
            duracion: 271,
            imagen: URL.album5)
    ]
    var body: some View {
        
        List{
            ForEach(canciones,id:\.id) { songs in
                
                NavigationLink{
                    VistaDetalle(artistaCancion: songs)
                }label: {
                    celda(canciones: songs)
                        .padding(.top, 10)
                }
                
            }
        }
        
            
        
    }
}


#Preview {
    SwiftUIViewP2()
}
