

import SwiftUI
import UIKit


struct gofish: View {
   @State var begun = false
    @State var hand1: [CGImage] = []
    @State var hand2: [CGImage] = []
    @State var pile: [CGImage] = []
    
    
    @State var cardback: CGImage = (UIImage(named: "BluDeck")?.cgImage)!
    
    func loadDeck(){
        if let myImage = UIImage(named: "BluDeck") {
            let scale = myImage.scale
            
            let xinterval = ((myImage.size.width)/14) //the width of each card
            
            let yinterval = ((myImage.size.height)/4) //the height of each card
            
            let xval =   (scale*xinterval * (14-1)) //+ (0.5 * xinterval)
            
            let yval =  (scale*yinterval * (3-1)) // + (0.5 * yinterval)
            
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            print("DIDITWORK")
            
            cardback = ((myImage.cgImage?.cropping(to: rect))!)
        }
    }
    func createCard(xpos:  CGFloat, ypos: CGFloat){
        if let myImage = UIImage(named: "BluDeck") {
            let scale = myImage.scale
            
            let xinterval = ((myImage.size.width)/14) //the width of each card
            
            let yinterval = ((myImage.size.height)/4) //the height of each card
            
            let xval =   (scale*xinterval * (xpos-1)) //+ (0.5 * xinterval)
            
            let yval =  (scale*yinterval * (ypos-1)) // + (0.5 * yinterval)
            
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            print("DIDITWORK")
            
            //hand1.insert((myImage.cgImage?.cropping(to: rect))!, at: 0)
                        
                        
        }
        
    }
   
    var body: some View {
        GeometryReader{geometry in
           
                    HStack{
                        ForEach(hand1, id: \.self){cards in
                            Image(uiImage: UIImage(cgImage: cards))
                                .resizable()
                                .frame(width: 100, height: 200)
                        }
                    }
                    
                    .position(x: geometry.size.width/2, y: geometry.size.height/2)
                    .frame(width: 300, height: 300)
                    .scaledToFit()
                    .onAppear(){
                        
                        print("generating a hstack of the cards")
                    }
            if !begun{
                Button{
                    createCard(xpos: CGFloat(Int.random(in: 1...13)), ypos: CGFloat(Int.random(in: 1...4)))
                    loadDeck()
                    begun.toggle()
                }
                label:{
                    Text("begin")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.cyan)
                        .foregroundColor(.white)
                        .frame(width: 200, height: 50)
                    
                }
            }
            
        }
    }
}
