import SwiftUI
import UIKit


struct DeckTest: View {
    @State var begun = false
    @State var hand: [CGImage] = [] //so far this is the only hand, will nee to change createCard later on to have a parameter for the specific hand
    @State var cardback: CGImage = UIImage(named: "BluDeck")!.cgImage!
    @State var deckImage: UIImage = UIImage()
    func loadDeck(){
        if let myImage = UIImage(named: "BluDeck") {
            deckImage = UIImage(named: "BluDeck")!
            print("deck loaded successfully")

            let scale = myImage.scale
            let xinterval = ((myImage.size.width)/14) //the width of each card
            let yinterval = ((myImage.size.height)/4) //the height of each card
            let xval = (scale*xinterval * (14-1)) //+ (0.5 * xinterval)
            let yval = (scale*yinterval * (3-1)) // + (0.5 * yinterval)
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            cardback = ((myImage.cgImage?.cropping(to: rect))!)
            print("cardback loaded successfullly")
        }
        else{
            print("failed to load deck elements")
        }
    }
    
    func createCard(xpos:  CGFloat, ypos: CGFloat){
        if deckImage != UIImage() {
            let scale = deckImage.scale
            let xinterval = ((deckImage.size.width)/14) //the width of each card
            let yinterval = ((deckImage.size.height)/4) //the height of each card
            let xval = (scale*xinterval * (xpos-1)) //+ (0.5 * xinterval)
            let yval = (scale*yinterval * (ypos-1)) // + (0.5 * yinterval)
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            hand.insert((deckImage.cgImage?.cropping(to: rect))!, at: 0)
            print("added a card to designated hand")
        }
        else{
            print("failed to load deck")
        }
    }
   
    var body: some View {
        GeometryReader{geometry in
           
                    HStack{
                        ForEach(hand, id: \.self){cards in
                            Image(uiImage: UIImage(cgImage: cards))
                                .resizable()
                                .frame(width: 100, height: 200)
                        }
                    }
                    .position(x: geometry.size.width/2, y: geometry.size.height/2)
                    .frame(width: 300, height: 300)
                    .scaledToFit()
                    .onAppear(){
                        print("generating a hstack of the cards for first player's hand")//tests displaying a player's hand created via "createCard()"
                    }
            
            if !begun{
                Button{
                    
                    loadDeck()//loading deck
                    createCard(xpos: CGFloat(Int.random(in: 1...13)), ypos: CGFloat(Int.random(in: 1...4))) //test for generating a random card and adding it to a players hand, does not include display which is tested above
                    begun.toggle()//deletes the begin button, so that multiple decks do not get loaded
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
