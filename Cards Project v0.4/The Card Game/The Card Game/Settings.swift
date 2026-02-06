
import SwiftUI

struct Settings: View{
    @State var EVIL: Bool
    @State var toMenu = false
    init (evil: Bool){
        EVIL = evil
    }
    var body: some View{
        if toMenu{
            MainMenu(evil: EVIL)
        }
        else {
            
            GeometryReader{geometry in
                
                ZStack (alignment: .bottomTrailing){
                    
                    Image("TitleScreen")
                        .colorMultiply(EVIL ? .black : .gray)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .position(x:geometry.size.width/2,y:geometry.size.height/2)
                    
                    Rectangle()
                        .fill(EVIL ? .black : .gray)
                        .ignoresSafeArea()
                        .frame(width: geometry.size.width-100, height: geometry.size.height-100)
                        .position(x:geometry.size.width/2,y:geometry.size.height/2)
                    
                    VStack {
                        Text("Settings")
                            .foregroundColor(EVIL ? .red : .white)
                        Button {
                            EVIL.toggle()
                            print("IT'S EVIL AND IT'S SCARY!!!!")
                        }
                        label:{
                            Text("EVIL MODE!!!1!!!1!!!1!!")
                                .foregroundColor(EVIL ? .red : .white)
                        }
                        .offset(y: 100)
                    }
                    .position(x:geometry.size.width/2,y:geometry.size.height/2)
                    
                    VStack{
                        Button{
                            withAnimation(.linear(duration: 1)){
                                toMenu.toggle()
                            }
                        }
                        label:{
                            Image("BackArrow")
                                .colorMultiply(EVIL ? .red : .cyan)
                                .frame(width: 100, height: 100)
                        }
                        
                    }.position(x:50,y:50)
                }
                
            }
        }
    }
}

