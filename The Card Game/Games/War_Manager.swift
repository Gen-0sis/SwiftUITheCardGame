
import SwiftUI
import UIKit

struct War_Manager: View{
    @State var begun: Bool = false
    @StateObject var backend: Back_War = Back_War()
    var frontend: some View { Front_War2(begun: $begun) }
    
    var body: some View {
        GeometryReader{geometry in
            
          
                ZStack{
                    if begun == true{
                        ZStack{
                            //conditional for if game has been won probably?
                            //the conditional then shifts to a view that is the win scren and allows me to go back to main menu
                            
                            if backend.ended == true{
                                switch (backend.winner){
                                    case "Player 1":
                                        Victory(player: backend.winner, turns: backend.turns)
                                    case "Player 2":
                                        Loss(player: backend.winner)
                                    default:
                                       Draw()
                                }
                                
                                //Victory(player: backend.winner)
                            }
                        }
                        .onAppear(){
                            print("war manager has been told to start")
                            backend.run()
                        }
                    }
                    VStack{
                        ForEach(backend.announcements.indices, id: \.self){index in
                            Text(backend.announcements[index])
                                .frame(width: 200, height: 50)
                                .onAppear(){
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                                        //withAnimation{
                                        backend.announcements.removeFirst()
                                        return
                                        //}
                                    }
                                }
                        }
                    }
                    .position(x: geometry.size.width/2, y: ((CGFloat)(backend.announcements.count*50)))
                    frontend
                }
                
            }
        }
    }

