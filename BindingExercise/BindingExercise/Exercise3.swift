//
//  Excercise3.swift
//  BindingExercise
//
//  Created by Super Charge 2 on 12/10/26.
//

import SwiftUI

struct Excercise3: View
{
    var body: some View
    {
        
        ZStack
        {
            Rectangle()
                .fill(.white)
                .frame(width: 300, height: 300)
                .shadow(radius: 20)
            
            
            Text("Counter")
                .font(.title)
                .offset(x:-90,y:-115)
            
            
            VStack
            {
                HStack()
                {
                    Text("4")
                        .font(.system(size: 100))
                    
                    Spacer()
                        .frame(width:50)
                    
                    
                    Text("20")
                        .font(.system(size: 100))
                        .foregroundStyle(.red)
                    
                    
                }
                
                HStack()
                {
                    Text("normal")
                        
                    
                        Spacer()
                        .frame(width:50)
                    
                    
                    Text("red at maximum")
                        
                    
                    
                }
                
                
                HStack()
                {
                   Text("Count (0 to 20)")
                    
                    
                    Spacer()
                        .frame(width:50)
                    
                 
                        
                    
                    
                }
                
                
                
                
                
            }
            
            
            
        }
        
        

        
    }
}

#Preview {
    Excercise3()
}
