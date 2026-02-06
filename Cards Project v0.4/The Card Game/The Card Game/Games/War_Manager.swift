
import SwiftUI
import UIKit

struct War_Manager: View{
    var body: some View {
        ZStack{
            
            let frontend = Front_War2()
            let backend = Back_War(front: frontend)
        }
    }
}
