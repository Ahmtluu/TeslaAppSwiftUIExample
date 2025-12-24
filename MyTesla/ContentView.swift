//
//  ContentView.swift
//  MyTesla
//
//  Created by AhmtMtlu on 24.12.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            ScrollView(showsIndicators:false){
                VStack(spacing:20){
                        AppHomeHeader()
                        Divider()
                        CarSection()
                    Divider()
                    CategoryView(
                      title:"Quick Shortcuts",
                       showEdit: true,
                     actionItems:quickActionItems
                    )
                   Divider()
                    CategoryView(
                       title:"Recent Actions",
                     showEdit: true,
                    actionItems:recentActionItems
                   )
                    Divider()
                    AllSettings()
                    ReorderButton()
                    }
                }
            .padding()
            VoiceCommandButton()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("DarkGray"))
            .foregroundStyle(.white)
        }
        
    }

#Preview {
    ContentView()
}

struct VoiceCommandButton:View{
    var body: some View{
        VStack{
            Spacer()
            HStack{
                Spacer()
                Image(systemName: "mic.fill")
                    .font(.system(size: 24, weight: .semibold, design: .default))
                    .frame(width: 64, height: 64)
                    .foregroundStyle(Color("DarkGray"))
                    .background(Color("Green")).clipShape(Circle())
                    .padding()
                    .shadow(radius: 10)
            }
        }.edgesIgnoringSafeArea(.all)
    }
}

struct AppHomeHeader : View {
    var body: some View{
        HStack{
            VStack(alignment:.leading){
                Text("Model 3".uppercased())
                    .padding(.vertical,4)
                    .fontWeight(.medium)
                    .padding(.horizontal,8)
                    .foregroundStyle(.white)
                    .background(Color("Red"))
                    .clipShape(Capsule())
                Text("March Five")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
            }
            Spacer()
            HStack{
                Button(action: {}) {
                    GeneralButton(icon:"lock.fill")
                }
                Button(action: {}) {
                    GeneralButton(icon:"gear")
                }
                
                
            }
        }.padding(.top)
    }
}

struct GeneralButton: View {
    
    var icon:String;
    
    var body: some View {
        Image(systemName:icon)
            .imageScale(.large)
        .frame(width: 44,height: 44)
        .background(Color.white.opacity(0.1))
        .clipShape(Circle())
        .overlay(Circle().stroke(.white.opacity(0.1), lineWidth: 0.5))
    }
}

struct Divider :View{
    var body:some View{
        Rectangle()
            .frame(height: 0.5)
            .frame(maxWidth: .infinity)
            .background(.white)
            .opacity(0.1)
    }
}

struct CarSection:View{
    var body: some View{
        VStack(spacing:20){
            HStack(alignment: .center){
                HStack{
                    Image(systemName: "battery.75")
                    Text("237 Miles".uppercased())
                }
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(Color("Green"))
                Spacer()
                VStack(alignment:.trailing){
                    Text("Parked")
                        .fontWeight(.medium)
                    Text("Last updated: 5 min ago")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            Image("Car")
                .resizable()
                .aspectRatio(contentMode:.fit)
        }

    }
}

struct CategoryHeader:View {
    
    var title:String;
    var showEdit:Bool = false;
    
    var body: some View {
     
            HStack{
                Text(title)
                    .font(.title2)
                    .fontWeight(.semibold)
                Spacer()
                if showEdit{
                    Button {
                        
                    } label: {
                        Text("Edit")
                            .foregroundStyle(.gray)
                            .fontWeight(.medium)
                    }
                }
        

            }
      
    }
}

struct CategoryView:View {
    
    var title:String;
    var showEdit:Bool = false;
    var actionItems:[ActionItem];
    
    var body: some View {
        VStack{
          CategoryHeader(title: title, showEdit: showEdit)
            ScrollView(.horizontal, showsIndicators: false){
                HStack(alignment:.top){
                    ForEach(actionItems, id:\.self){
                        item in ActionButton(item: item)
                    }
                }
            }
        }
    }
}

struct ActionButton:View {
    var item:ActionItem;
    
    var body: some View {
        VStack(alignment:.center){
            GeneralButton(icon: item.icon)
            Text(item.text)
                .font(.system(size: 12,weight:.semibold,design:.default))
                .frame(width:72)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
        }
    }
}

struct ActionItem:Hashable{
    var icon:String;
    var text:String;
}

let quickActionItems:[ActionItem] = [
    .init(icon: "bolt.fill", text:"Charging"),
    .init(icon: "fanblades.fill", text:"Fan On"),
    .init(icon: "music.note", text:"Media Controls"),
    .init(icon: "bolt.car", text:"Close Charge Port"),
]

let recentActionItems:[ActionItem] = [
    .init(icon: "arrow.up.square", text:"Open Trunk"),
    .init(icon: "fanblades", text:"Fan Off"),
    .init(icon: "person.fill.viewfinder", text:"Summon"),
   
]



struct AllSettings:View{
    var body:some View{
        VStack{
            CategoryHeader(title: "All Settings")
            LazyVGrid(columns:[GridItem(.fixed(185)),GridItem(.fixed(185))]){
                SettingsBlock(
                    icon:"car.fill",
                    title: "Controls",
                    subTitle: "Car locked"
                )
                SettingsBlock(
                    icon:"fanblades.fill",
                    title: "Controls",
                    subTitle: "interior 60F",
                    backgroundColor: Color.blue
         
                )
                SettingsBlock(
                    icon:"location.fill",
                    title: "Location",
                    subTitle: "Empire State Building",
                
                )
                SettingsBlock(
                    icon:"checkerboard.shield",
                    title: "Security",
                    subTitle: "0 events detected",
                   
                )
                SettingsBlock(
                    icon:"sparkles",
                    title: "Upgrades",
                    subTitle: "3 Upgrades available",
                 
                )
            }
     
        }
    }
}

struct SettingsBlock:View{
    var icon:String;
    var title:String;
    var subTitle:String;
    var backgroundColor:Color = Color.white.opacity(0.1);
    var body: some View{
       
        HStack(alignment:.center,spacing: 0){
           
                Image(systemName: icon)
                   
                Spacer()
            VStack(alignment:.leading, spacing: 2){
                    Text(title)
                        .fontWeight(.semibold)
                        .fixedSize(horizontal: true, vertical: false)
                        .font(.system(size: 16,weight: .medium, design: .default))
                    if !subTitle.isEmpty{
                        Text(subTitle.uppercased())
                            .font(.system(size: 8,weight: .medium, design: .default))
                            .frame(maxWidth: .infinity,alignment: .leading)
                          
                            .lineLimit(1)
                    }
                }
                .padding(.leading,5)
                Spacer()
                Image(systemName: "chevron.right")
      
 
            
        }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: 175)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.1), lineWidth: 0.5))
           
    }
}


struct ReorderButton: View {
    var body: some View {
        Button {
             } label: {
            
                     Text("Reorder Groups") .font(.system(size: 16,weight: .medium, design: .default))
                     .padding(.vertical,8)
                     .padding(.horizontal,14)
                         .background(Color.white.opacity(0.1))
                            
                             .clipShape(Capsule())
                             .overlay(
                                Capsule().stroke(.white.opacity(0.1), lineWidth: 0.5)
                             )
               
                     
        }

    }
}
