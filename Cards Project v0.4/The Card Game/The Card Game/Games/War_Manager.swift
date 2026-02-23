
import SwiftUI
import UIKit

struct War_Manager: View{
    
    @State var begun: Bool = false
    @StateObject var backend: Back_War = Back_War()
    
    var frontend: some View { Front_War2(begun: $begun) }
        
    var body: some View {
        GeometryReader{geometry in
            ZStack{
                VStack{
                    ForEach(backend.announcements.indices, id: \.self){index in
                        Text(backend.announcements[index])
                            .onAppear(){
                                print("displaying announcement of " + backend.announcements[index])
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    withAnimation{
                                        //print(backend.announcements)
                                        backend.announcements.removeFirst()
                                        return
                                    }
                                }
                            }
                      
                    }
                }
                .frame(width: 500, height: 500)
                .position(x: geometry.size.width/2, y: geometry.size.height/2)
                
                if begun == true{
                    ZStack{
                        
                    }
                    .onAppear(){
                        print("war manager has been told to start")
                        backend.run()
                    }
                }
                frontend
                
            }
            
        }
    }
}
