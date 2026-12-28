//
//  DummyDropDownListView.swift
//  PetCie
//
//  Created by apprenant110 on 14/12/2026.
//


import SwiftUI

struct SelectorAnimalesView: View {
    // Variable de estado. Inicia en nil para mostrar el texto por defecto.
    @State private var categoriaSeleccionada: String? = nil
    
    // Lista de opciones
    let tiposDeAnimales = ["Perro", "Gato", "Ave", "Conejo"]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Formulario de Mascota")
                .font(.headline)
            
            // Lista desplegable (Picker con estilo menu)
            Picker("Categoría", selection: $categoriaSeleccionada) {
                // Opción por defecto (nil)
                Text("Elige una categoría")
                    .tag(String?.none)
                
                // Opciones de animales
                ForEach(tiposDeAnimales, id: \.self) { animal in
                    Text(animal)
                        .tag(Optional(animal))
                }
            }
            .pickerStyle(.menu) // Asegura que se vea como lista desplegable
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.gray.opacity(0.15))
            .cornerRadius(8)
            
            // Mostrar lo que el usuario ha elegido (opcional)
            if let seleccion = categoriaSeleccionada {
                Text("Has seleccionado: \(seleccion)")
                    .foregroundColor(.green)
            } else {
                Text("Aún no has elegido un animal")
                    .foregroundColor(.secondary)
            }
        }
        .padding()
    }
}

#Preview {
    SelectorAnimalesView()
}
