import SwiftUI

struct MainMenu: View {
    @State var changeAmount = 2.0
    @State var mode = 0
    @State var EVIL: Bool
    init (evil: Bool){
        EVIL = evil
    }
    var body: some View {
        GeometryReader{geometry in
            VStack{
                if mode > 0{
                    if mode == 1{
                        StartScreen(evil: EVIL)
                    }
                    if mode == 2{
                        TestScreen()
                    }
                    if mode == 3 {
                        DeckTest() 
                    }
                    if mode == 4{
                       War_Manager()
                    }
                    if mode == 5{
                        Settings(evil: EVIL)
                    }
                }
                else{
                    ZStack (alignment: .bottomTrailing){
                        
                        Rectangle()
                            .fill(EVIL ?  Color(red: 25/255,green: 25/255,blue: 25/255) : .white)
                            .ignoresSafeArea()
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .position(x: geometry.size.width/2, y: geometry.size.height*0.5)
                            

                        VStack{
                            Text("Gamemodes")
                            HStack{
                                VStack{
                                    Text("Card Test")
                                    Button{
                                        print("cardtest")
                                        withAnimation(.linear(duration: 1)){
                                            changeAmount = -1
                                     
                                        }
                                        withAnimation(.linear(duration:1)){
                                                mode = 2
                                        }
                                    }
                                    label:{
                                       Image("icon")
                                            .resizable()
                                            .frame(width: 100, height: 100)
                                    }
                                    .offset(y:30)
                                }.padding(30)
                                
                                VStack{
                                    Text("cardtest 2")
                                    Button{
                                        print("cardtest2")
                                        withAnimation(.linear(duration: 1)){
                                            changeAmount = -1
                                        }
                                        withAnimation(.linear(duration:1)){
                                                mode = 3
                                        }
                                    }
                                    label:{
                                        Image("icon")
                                            .resizable()
                                            .frame(width: 100, height: 100)
                                    }
                                    .offset(y:30)
                                }
                                .padding(30)
                                VStack{
                                    Text("War!")
                                    Button{
                                        print("war")
                                        withAnimation(.linear(duration: 1)){
                                            changeAmount = -1
                                        }
                                        withAnimation(.linear(duration:1)){
                                                mode = 4
                                        }
                                    }
                                    label:{
                                        Image("icon")
                                            .resizable()
                                            .frame(width: 100, height: 100)
                                    }
                                    .offset(y:30)
                                }.padding(30)
                                
                            }
                            .offset(y:30)
                        }.position(x: geometry.size.width/2, y: geometry.size.height/2)
                        
                        VStack{
                            Button{
                                withAnimation(.linear(duration: 1)){
                                    changeAmount = -1
                             
                                }
                                withAnimation(.linear(duration:1)){
                                        mode = 1
                                }
                                
                            }
                            label:{
                                Image("BackArrow")
                                    .colorMultiply(EVIL ? .red : .cyan)
                                    .frame(width: 100, height: 100)
                                
                            }
                           
                        }.position(x:50,y:50)
                        
                        Button{
                            withAnimation(.linear(duration: 1)){
                                changeAmount = -1
                         
                            }
                            withAnimation(.linear(duration:1)){
                                    mode = 5
                            }
                        }
                        label: {
                            
                            Image("Gear")
                                .colorMultiply(EVIL ? .red : .gray)
                                .frame(width: 100, height: 100)
                            
                        }.position(x: geometry.size.width - 50, y: geometry.size.height-50)
                    }
                    .position(x:geometry.size.width/2,y:geometry.size.height/2)
                    
                }
                
            }
        }
    }
}
