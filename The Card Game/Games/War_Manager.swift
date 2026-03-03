import SwiftUI
import UIKit

struct War_Manager: View{
    @State var begun: Bool = false
    @State var p1data: String = ""
    @State var p2data: String = ""
    var frontend: some View { Front_War2(begun: $begun)}
    @StateObject var backend: Back_War = Back_War()
    
    
    var body: some View {
        GeometryReader{geometry in
                ZStack{
                    if begun == true{
                        ZStack{
                            if backend.ended == true{
                                switch (backend.winner){
                                    case "Player 1":
                                        Victory(player: backend.winner, turns: backend.turns)
                                    case "Player 2":
                                        Loss(player: backend.winner)
                                    default:
                                       Draw()
                                }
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
                                .frame(width: 300, height: 30)
                                .scaledToFill()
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
                    .position(x: geometry.size.width/2, y: ((CGFloat)(backend.announcements.count*30)))
                    frontend
                        .position(x: geometry.size.width/2, y: geometry.size.height/2)
                }
                
            }
        }
    }

