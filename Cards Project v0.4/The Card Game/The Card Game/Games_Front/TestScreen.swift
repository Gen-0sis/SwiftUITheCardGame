
import SwiftUI
import UIKit


struct TestScreen: View {
    //@State var cardRequest = false
    @State var deck: [CGImage] = []
    
    func createCard(xpos:  CGFloat, ypos: CGFloat){
        if let myImage = UIImage(named: "BluDeck") {
            let scale = myImage.scale
            
            let xinterval = ((myImage.size.width)/14) //the width of each card
          
            let yinterval = ((myImage.size.height)/4) //the height of each card
            
            let xval =   (scale*xinterval * (xpos-1)) //+ (0.5 * xinterval)
          
            let yval =  (scale*yinterval * (ypos-1)) // + (0.5 * yinterval)
            
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            print("DIDITWORK")
            
            deck.insert((myImage.cgImage?.cropping(to: rect))!, at: 0)
            //cardRequest.toggle()
        }
        else{
            print("something went wrong while trying to load deck")
            //cardRequest.toggle()
            
        }
    }
   
    var body: some View {
        GeometryReader{geometry in
            //if cardRequest == true{
                    HStack{
                        ForEach(deck, id: \.self){cards in
                            Image(uiImage: UIImage(cgImage: cards))
                                .resizable()
                                .frame(width: 100, height: 200)
                            .rotationEffect(.degrees(Double(Int.random(in: -20..<20))))
                        }
                    }
                    
                    .position(x: geometry.size.width/2, y: geometry.size.height/2)
                    .frame(width: 300, height: 300)
                    .scaledToFit()
                    .onAppear(){
                        //cardRequest.toggle()
                        print("generating a hstack of the cards")
                    }
                    
                    .rotation3DEffect(.degrees(80),axis: (x:1,y:0,z:0))
                    //.blur(radius: 5)
            //}
            Button{
                createCard(xpos: CGFloat(Int.random(in: 1...13)), ypos: CGFloat(Int.random(in: 1...4)))
            }
            label:{
                Text("random card")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.cyan)
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                
            }
        }
    }
}
