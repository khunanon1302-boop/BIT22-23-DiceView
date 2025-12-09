//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-23 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot1 = 1
    @State private var numberDot2 = 1
    @State private var numberDot3 = 1
    @State private var total = 0
    
    var body: some View {
                    
            Text("DICE GOLD")
                .bold()
                .background(.green)
                .cornerRadius(10)
                .font(.system(size: 50))
                .foregroundStyle(.yellow)
                .padding()
            HStack{
                VStack {
                    Image(systemName: "die.face.\(numberDot1).fill")
                        .font(.system(size: 100))
                        .foregroundStyle(.green)
                    Button(action: {
                        
                        withAnimation{
                            numberDot1 = Int.random(in: 1...6)
                        }
                    }, label: {
                        Text("Roll")
                            .foregroundStyle(.yellow)
                    })
                    .buttonStyle(.bordered)
                    .background(.green)
                    .cornerRadius(10)
                }
                .padding()
                .frame(width:100)
                
                VStack {
                    Image(systemName: "die.face.\(numberDot2).fill")
                        .font(.system(size: 100))
                        .foregroundStyle(.green)
                    Button(action: {
                        
                        withAnimation{
                            numberDot2 = Int.random(in: 1...6)
                        }
                    }, label: {
                        Text("Roll")
                            .foregroundStyle(.yellow)
                    })
                    .buttonStyle(.bordered)
                    .background(.green)
                    .cornerRadius(10)
                }
                .padding()
                .frame(width:100)
                
                VStack {
                    Image(systemName: "die.face.\(numberDot3).fill")
                        .font(.system(size: 100))
                        .foregroundStyle(.green)
                    
                    Button(action: {
                        
                        withAnimation{
                            numberDot3 = Int.random(in: 1...6)
                        }
                    }, label: {
                        Text("Roll")
                            .foregroundStyle(.yellow)
                    })
                    .buttonStyle(.bordered)
                    .background(.green)
                    .cornerRadius(10)
                }
                .padding()
                .frame(width:100)
                
            }
            let total = numberDot1+numberDot2+numberDot3
            Text("\(total)")
            .foregroundStyle(.green)
            .bold()
            .font(.system(size: 60))
            
            Button(action: {
                numberDot1=1
                numberDot2=1
                numberDot3=1
            }, label: {
                Text("Reset")
                    .underline()
            })

            
        }
    }


#Preview {
    ContentView()
}
