import SwiftUI

struct Draw: View{
    //@State var PlayerName: String
    
    //init (player: String){
    //    PlayerName = player
    //}
    var body: some View{
        GeometryReader{geometry in
            ZStack{
                
            }
            .position(x:geometry.size.width/2,y:geometry.size.height/2)
        }
    }
}
