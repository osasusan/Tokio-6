    //
    //  Practica1Sboard.swift
    //  Tokio 6
    //
    //  Created by Osasu sanchez on 13/1/26.
    //

import Foundation
import UIKit
class P1ViewController: UIViewController {
    let canciones2 : [Cancion] = [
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
    
    @IBOutlet weak var miTableView: UITableView!
    var totalElement = 0
    private var imageCache: [URL: UIImage] = [:]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        miTableView.dataSource = self
        miTableView.delegate = self
        totalElement = canciones2.count
        print (totalElement)
        
    }
    
    @IBAction func loadeData(_ sender: UIButton) {
        
        
        miTableView.reloadData()
        
    }
    
}

extension P1ViewController : UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return totalElement
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "celda") as? customTableViewCell else {
            
            fatalError("no tenia celda")
        }
        let song = canciones2[indexPath.row]
        let url = song.imagen
       
        cell.imageUrl?.image = nil

       // sacado de chat gpt para que las imagenes no se cargen en el hilo principal
        if let cached = imageCache[url] {
            cell.imageUrl?.image = cached
        } else {
            let currentIndexPath = indexPath
            URLSession.shared.dataTask(with: url) { [weak tableView] data, response, error in
                guard let data = data, error == nil, let image = UIImage(data: data) else { return }
              
                self.imageCache[url] = image
                DispatchQueue.main.async {
                    if let visibleCell = tableView?.cellForRow(at: currentIndexPath) as? customTableViewCell {
                        visibleCell.imageUrl?.image = image
                    }
                }
            }.resume()
        }
        cell.nameSong?.text = song.nombre
        cell.cretorSong?.text = song.artista.nombre
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "detailViewController", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "detailViewController",
           let destination = segue.destination as? DetailViewController,
           // no acabo de entender muy bien por que sin esta linea te seleciona la cancion anterior 
           let indexPath = miTableView.indexPathForSelectedRow {
            destination.song = canciones2[indexPath.row]
        }
    }
    
        
}

