//
//  ContentView.swift
//  image
//
//  Created by Mirac Kar on 29.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var name = ""
    @State private var age = ""
    @State private var city = ""
    
    @State private var visable = false
    
    var body: some View {
    
            TextField("Adınızı Giriniz", text: $name )
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            TextField("Yaş", text: $age )
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            TextField("Şehirinizi Giriniz", text: $city)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
        
        Button(action: {
            visable.toggle()
        }){
            Text(visable ? "Bilgileri Gizle" : "Bilgileri Göster")
                .padding()
                .background(Color.black)
                .foregroundStyle(.white)
                .cornerRadius(20)
        }
        
        VStack(){
            if visable{
                Text("Profil Fotoğrafınız")
                    .font(.title)
                    .padding()
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundStyle(.black)
                    .shadow(radius: 5)
                
                Text("Adınız: \(name)")
                    .font(.title)
                Text("Yaşınız: \(age)")
                    .font(.title)
                Text("Şehriniz: \(city)")
                    .font(.title)
            }
        }
        .background(Color.green.opacity(0.2))
        .cornerRadius(20)
        .padding()
    }
}

#Preview {
    ContentView()
}
