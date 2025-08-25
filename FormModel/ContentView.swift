//
//  ContentView.swift
//  FormModel
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

// MARK: - Model
@Observable
class FormModel {
    var username: String = ""
}

// MARK: - View
struct FormView: View {
    @State private var form = FormModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Easy Form")
                .font(.title)
                .bold()
            
            TextField("Enter username", text: $form.username)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("Submit") {
                print("username: \(form.username)")
            }
            .buttonStyle(.borderedProminent)
            .disabled(form.username.isEmpty)
        }
        .padding()
    }
}

#Preview {
    FormView()
}
