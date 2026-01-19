//
//  DetailViewController.swift
//  Tokio 6
//
//  Created by Osasu sanchez on 18/1/26.
//

import Foundation
import UIKit

class DetailViewController: UIViewController {
    @IBOutlet weak var ivImageSong: UIImageView!
    @IBOutlet weak var lbAutor: UILabel!
    
    @IBOutlet weak var lbNameAlbum: UILabel!
    @IBOutlet weak var lbNameSong: UILabel!
    @IBOutlet weak var lbGenero: UILabel!
    @IBOutlet weak var lbDuracion: UILabel!
    
    var song : Cancion?
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewConfi()
    }
    func viewConfi(){
        guard let song = song else {return print ("No hay canciones")}
    
        lbAutor.text = song.artista.nombre
        lbNameAlbum.text = song.album
        lbNameSong.text = song.nombre
        lbGenero.text = song.genero.joined(separator: ", ")
        lbDuracion.text = song.duracionFormated
        if let url = URL(string: song.imagen.absoluteString) {
//            igua que anteriro mente cpia pega adaptando
            URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
                guard let self = self else { return }
                if let data = data, let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self.ivImageSong.image = image
                    }
                } else {
                   
                    DispatchQueue.main.async {
                        self.ivImageSong.image = nil
                    }
                }
            }.resume()
        } else {
            // Invalid URL, clear or set placeholder
            ivImageSong.image = nil
        }
    }
}

