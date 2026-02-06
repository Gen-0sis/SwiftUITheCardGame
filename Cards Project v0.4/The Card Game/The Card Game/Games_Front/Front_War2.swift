//
//  Front_War2.swift
//  The Card Game
//
//  Created by user943335 on 2/2/26.
//


import SwiftUI
import UIKit


struct Front_War2: View {
    //@State var back: any View
    
    @State var begun = false
    @State var p1Card: UIImage = UIImage()
    @State var p2Card: UIImage = UIImage()
    @State var cardback: CGImage = UIImage(named: "BluDeck")!.cgImage!
    @State var deckImage: UIImage = UIImage()
    @State var announcing: Bool = false
    
    @State var announcements: [String] = []
    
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
    
    public func createCard(xpos:  CGFloat, ypos: CGFloat){
        if deckImage != UIImage() {
            let scale = deckImage.scale
            let xinterval = ((deckImage.size.width)/14) //the width of each card
            let yinterval = ((deckImage.size.height)/4) //the height of each card
            let xval = (scale*xinterval * (xpos-1)) //+ (0.5 * xinterval)
            let yval = (scale*yinterval * (ypos-1)) // + (0.5 * yinterval)
            let rect = CGRect(x: xval,y: yval, width: (scale*xinterval), height: (scale*yinterval))
            
            print("added a card to designated player")
        }
        else{
            print("failed to load deck")
        }
    }
   
    public func announcement_War(text: String){
        announcements.append(text)
    }
    
    var body: some View {
        GeometryReader{geometry in
            ZStack{
                if announcing == true {
                    VStack{
                        ForEach(announcements, id: \.self){message in
                            Text(message)
                            .frame(width: 100, height: 200)
                        }
                    }
                    
                }
                
                HStack{
                    //ForEach(hand, id: \.self){cards in
                        //Image(uiImage: UIImage(cgImage: cards))
                         //   .resizable()
                           // .frame(width: 100, height: 200)
                    //}
                }
                .position(x: geometry.size.width/2, y: geometry.size.height/2)
                .frame(width: 300, height: 300)
                .scaledToFit()
                .onAppear(){
                    //print("generating a hstack of the cards for first player's hand")//tests displaying a player's hand created via "createCard()"
                }
            }
            if !begun{
                Button{
                    //RUN WAR METHOD NEEDED
                    loadDeck()//loading deck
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
