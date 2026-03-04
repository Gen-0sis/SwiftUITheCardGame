import SwiftUI
import UIKit

@MainActor
public class Front_War2: ObservableObject{
    @Published var begun:Bool = false
    
    //@Binding var p1CardData: String
    //@Binding var p2CardData: String
    
    
    @State var p1Card: UIImage = UIImage()
    @State var p2Card: UIImage = UIImage()
    
    @State var cardback: CGImage = UIImage(named: "BluDeck")!.cgImage!
    @State var deckImage: UIImage = UIImage()
    
    func loadDeck(){
        if let myImage = UIImage(named: "BluDeck") {
            deckImage = UIImage(named: "BluDeck")!
            print("deck loaded successfully")

            let scale = myImage.scale
            let xinterval = ((myImage.size.width)/14) //the width of each card
            let yinterval = ((myImage.size.height)/4) //the height of each card
            let xval = (scale * xinterval * (14-1)) //+ (0.5 * xinterval)
            let yval = (scale * yinterval * (3-1)) // + (0.5 * yinterval)
            let rect = CGRect(x: xval,y: yval, width: (scale * xinterval), height: (scale * yinterval))
            cardback = ((myImage.cgImage?.cropping(to: rect))!)
            p1Card = UIImage(cgImage: cardback)
            p2Card = UIImage(cgImage: cardback)
            print("cardback loaded successfullly")
        }
        else{
            print("failed to load deck elements")
        }
    }
    
    
     public func createCard(xpos:  CGFloat, ypos: CGFloat, player: Int){
        if deckImage != UIImage() {
            let scale = deckImage.scale
            let xinterval = ((deckImage.size.width)/14) //the width of each card
            let yinterval = ((deckImage.size.height)/4) //the height of each card
            let xval = (scale*xinterval * (xpos-1))
            let yval = (scale*yinterval * (ypos-1))
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            
            if player == 1{
                p1Card = UIImage(cgImage: (deckImage.cgImage?.cropping(to: rect))!)
                return
            }
            p2Card = UIImage(cgImage: (deckImage.cgImage?.cropping(to: rect))!)
            return
        }
        else{
            print("failed to load deck")
        }
    }
    
    public func toggleBegun(){
        begun.toggle()
    }
    
    
    //@MainActor
    var body: some View {
        GeometryReader{geometry in
            if (self.begun){
                ZStack{
                    HStack{
                        Image(uiImage: self.p1Card)
                        Image(uiImage: self.p2Card)
                    }
                    .frame(width: 300, height: 300)
                    .scaledToFit()
                    .onAppear(){
                        print("game frontend starts")
                    }
                }
            }
            
            if (!(self.begun)){
                Button{
                    print("clicked")
                    self.loadDeck()
                    self.toggleBegun()
                    print(self.begun)
                }
                label:{
                    Text("begin")
                        //.position(x: geometry.size.width/2, y: geometry.size.height/2)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.cyan)
                        .foregroundColor(.white)
                        .frame(width: 200, height: 50)
                }
            }
            
        }
    }
}
