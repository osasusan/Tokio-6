    //
    //  ContentView.swift
    //  Tokio 6
    //
    //  Created by Osasu sanchez on 13/1/26.
    //

import SwiftUI
import UIKit

struct ContentView: View {
    var body: some View {
        NavigationStack{
            List{
                NavigationLink("Practica Storyboard"){ storyboardView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea(.all)}
                
                
                NavigationLink("Practica SwiftUI"){ SwiftUIViewP2()}
            }
            
        }
        
    }
}


#Preview {
    ContentView()
}

struct storyboardView:UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        let sBoard = UIStoryboard(name: "Practica1", bundle: nil)
        let controller = sBoard.instantiateViewController(withIdentifier: "Practica1View")
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        
    }
    
}

