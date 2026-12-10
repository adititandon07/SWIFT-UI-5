//
//  ContentView.swift
//  Bexample2
//
//  Created by Super Charge 2 on 12/10/26.
//

import SwiftUI

struct exercise2: View {
    @State var pressed : Bool = false
    var body: some View {
        VStack(spacing : 20){
            Text("Light Switch")
                .font(.title)
                .bold()
                .offset(x: -100)
            myButton(pressed: $pressed)
        }
    }
}

struct myButton : View{
    @Binding var pressed : Bool
    var body : some View{
        VStack{
            HStack{
                Circle()
                      .fill(pressed ? .yellow : .gray)
                      .frame(width : 150)
                Spacer()
                Circle()
                      .fill(pressed ? .gray : .yellow)
                      .frame(width : 150)
            }
            Text(pressed ? "On" : "Off")
                .font(.title)
                .bold()
            Toggle("Light", isOn : $pressed)
                    .padding(.top, 20)
        }
    }
}

#Preview {
    exercise2()
}
