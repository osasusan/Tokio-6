//
//  File.swift
//  Tokio 6
//
//  Created by Osasu sanchez on 18/1/26.
//

import Foundation

struct Artista: Codable {
  
    var nombre: String
    var genero: String
}


struct Cancion: Codable {
    let id: String
    var nombre: String
    var genero: [String]
    var artista: Artista
    var album: String
    var duracion: Int
    var imagen: URL
    
    var duracionFormated: String {
        let minutos = duracion / 60
        let segundos = duracion % 60
        
        return String(format: "%02d:%02d", minutos, segundos)
        
       
        
    }
}


