//
//  ContentView.swift
//  Card Games
//
//  Created by bloon boy on 11/5/25.
//

import SwiftUI

struct StartScreen: View {
    @State var changeAmount = 2.0
    @State var showMainMenu = false
    @State var EVIL:Bool
    
    init (evil: Bool){
        EVIL = evil
    }
    var body: some View {
        GeometryReader{geometry in
            VStack{
                if showMainMenu{
                    MainMenu(evil: EVIL)
                }
                else{
                    ZStack (alignment: .bottomTrailing){
                        Rectangle()
                            .fill(EVIL ?  Color(red: 25/255,green: 25/255,blue: 25/255) : .white)
                            .ignoresSafeArea()
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .position(x: geometry.size.width/2, y: geometry.size.height*0.5)
                        
                        Image("TitleScreen")
                            .resizable()
                            
                        VStack{
                            Button{
                                print("switching to Main menu")
                                withAnimation(.linear(duration: 0.5)){
                                    changeAmount = -1
                                }
                                withAnimation(.linear(duration: 0.5).delay(1)){
                                    showMainMenu.toggle()
                                    changeAmount = 2
                                }
                            }
                            label:{
                                Text("Press to Start")
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                                    .background(.cyan)
                                    .foregroundColor(.white)
                                    .frame(width: 200, height: 50)
                                
                            }
                            
                            .buttonStyle(.plain)
                            
                            Text("Made by Jerry and Samuel")
                                .font(.caption)
                                .foregroundColor(.black)
                                .offset(y: 50)
                            
                        }
                        .position(x:geometry.size.width/2,y:geometry.size.height/2)
                        
                        Rectangle()
                            .fill(EVIL ? Color(red: 200/255, green: 0/255, blue: 0/255) : Color(red: 18/255,green: 37/255,blue: 112/255))
                            .ignoresSafeArea()
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .position(x: geometry.size.width/2, y: -1*geometry.size.height*0.5*changeAmount)
                            
                        
                    }
                    .onAppear{
                            print("game loaded")
                    }
                    .position(x:geometry.size.width/2,y:geometry.size.height/2)
                }
                
            }
        }
    }
}



