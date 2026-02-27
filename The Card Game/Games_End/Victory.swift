import SwiftUI

struct Victory: View{
     var PlayerName: String
    var turnCount: Int
    init (player: String, turns: Int){
        PlayerName = player
        turnCount = turns
    }
    var body: some View{
        GeometryReader{geometry in
            ZStack{
                Rectangle()
                    .fill(.cyan)
                    .ignoresSafeArea()
                    .frame(width: geometry.size.width-100, height: geometry.size.height-100)
                VStack{
                    Text("\(PlayerName) has won!")
                    Image("WinScreen")
                        .resizable()
                    Text("Turns: \(turnCount)")
                }
                .frame(width: 200, height: 200)
            }
            .position(x:geometry.size.width/2,y:geometry.size.height/2)
        }
    }
}
