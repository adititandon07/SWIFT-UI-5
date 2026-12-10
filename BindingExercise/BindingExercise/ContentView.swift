//
//  ContentView.swift
//  BindingExercise
//
//  Created by Super Charge 2 on 12/10/26.
//



import SwiftUI

struct ContentView: View
{
    @State var firstName = ""
    @State var lastName = ""

    var body: some View
    {
        ZStack
        {
            Rectangle()
                
                .frame(width: 350, height: 350)
                .foregroundStyle(.gray)
                

            NameForm(firstName: $firstName, lastName: $lastName)
                .padding()
                .frame(width: 350, height: 350)
        }
    }
}

struct NameForm: View
{
    @Binding var firstName: String
    @Binding var lastName: String

    var body: some View
    {
        VStack
        {
            TextField("Enter first name", text: $firstName)
                .textFieldStyle(.roundedBorder)

            TextField("Enter last name", text: $lastName)
                .textFieldStyle(.roundedBorder)

            if !firstName.isEmpty && !lastName.isEmpty
            {
                Text("Welcome, \(firstName) \(lastName)!")
            }
        }
    }
}

#Preview
{
    ContentView()
}

