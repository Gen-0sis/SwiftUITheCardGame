import SwiftUI

struct Loss: View{
    @State var PlayerName: String
    
    init (player: String){
        PlayerName = player
    }
    var body: some View{
        GeometryReader{geometry in
            ZStack{
                Rectangle()
                    .fill(.gray)
                    .ignoresSafeArea()
                    .frame(width: geometry.size.width-100, height: geometry.size.height-100)
                VStack{
                    Text("You lost...")
                    Image("WinScreen")
                        .resizable()
                    Text("Bottom Text")
                }
                .frame(width: 200, height: 200)
            }
            .position(x:geometry.size.width/2,y:geometry.size.height/2)
        }
    }
}
