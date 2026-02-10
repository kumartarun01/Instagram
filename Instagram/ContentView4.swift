//
//  ContentView4.swift
//  Instagram
//
//  Created by iMac1 on 05/02/26.
//

import SwiftUI

struct ContentView4: View {
    var body: some View {
        NavigationStack {
            List {
                ZStack(alignment: .topTrailing) {
                    VStack(alignment: .leading) {
                        ForEach(list1, id: \.self) { i in
                            ZStack {
                                Image("\(i)")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(minHeight: 850)
                                    .frame(maxHeight: 1175)
                                    .cornerRadius(10)
                                VStack {
                                    HStack(alignment: .top) {
                                        Spacer()
                                        VStack {
                                           Spacer()
                                            Image(systemName: "heart")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 20)
                                                .foregroundStyle(Color(.white))
                                            Text("Like")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image(systemName: "message")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 20)
                                                .foregroundStyle(Color(.white))
                                                .scaleEffect(x: -1, y: 1)
                                            Text("Comments")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image(systemName: "repeat")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 20)
                                                .foregroundStyle(Color(.white))
                                            Text("Mix")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image(systemName: "paperplane")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 20)
                                                .foregroundStyle(Color(.white))
                                            Text("Share")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image(systemName: "bookmark")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 20)
                                                .foregroundStyle(Color(.white))
                                            Text("Bookmark")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image(systemName: "ellipsis")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 6)
                                                .foregroundStyle(Color(.white))
                                            Text("More")
                                                .font(Font.system(size: 12, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                            Image("movie 1")
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: 40,height: 40)
                                                .clipped()
                                                .overlay(RoundedRectangle(cornerRadius: 1)
                                                    .inset(by: -3)
                                                    .stroke(Color.white, lineWidth: 1))
                                        }.padding(10)
                                    }
                                }
                                HStack{
                                    VStack(alignment: .leading, spacing: 10){
                                        Spacer()
                                        HStack {
                                            Image("logo")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 40, height: 40)
                                                .cornerRadius(20)
                                                .overlay(RoundedRectangle(cornerRadius: 50)
                                                    .inset(by: -3)
                                                    .stroke(Color.red, lineWidth: 2))
                                            VStack {
                                            Text("tarunkumar02")
                                                .font(Font.system(size: 14, weight: .bold, design: .default))
                                                .foregroundStyle(Color(.white))
                                                HStack {
                                                    Image(systemName: "arrow.up.right")
                                                        .resizable()
                                                        .scaledToFit()
                                                        .frame(height: 7)
                                                        .foregroundStyle(Color(.gray))
                                                    Text("Sexy Pose")
                                                        .font(Font.system(size: 10, weight: .regular, design: .default))
                                                        .foregroundStyle(Color(.gray))
                                                }
                                                .padding(EdgeInsets(top: -10, leading: -30, bottom: 0, trailing: 0))
                                                
                                            }.frame(width: 100, height: 10)
                                                .padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 0))
                                            ZStack {
                                                Rectangle()
                                                    .frame(width: 80,height: 30)
                                                    .cornerRadius(5)
                                                    .opacity(0.5)
                                                    .foregroundStyle(Color(.white))
                                                Text("Follow")
                                                    .foregroundStyle(Color(.white))
                                            }
                                        }
                                        Text("आज मेरे घर में कोई नहीं है|😂 #आजको #फ्रेंड #फ़िल्म #फ़ॉल्ड #फॉल्ड #फॉल्ड #फॉल्ड #फॉल्ड #फॉल्")
                                            .font(Font.system(size: 10, weight: .regular, design: .default))
                                            .foregroundStyle(Color(.gray))
                                            .frame(width: 100, height: 20)
                                    }
                                    .padding(EdgeInsets(top: 0, leading: 20, bottom: 0, trailing: 0))
                                    Spacer()
                                }
                            }
                        }
                    }
                    HStack(spacing: 10) {
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 15)
                            .foregroundStyle(Color(.white))
                        Spacer()
                        Text("Reels")
                            .font(Font.system(size: 16, weight: .bold, design: .default))
                            .foregroundStyle(Color(.white))
                        Image(systemName: "chevron.down")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 6)
                            .foregroundStyle(Color(.white))
                        Text("Friends")
                            .font(Font.system(size: 16, weight: .bold, design: .default))
                            .foregroundStyle(Color(.white))
                        ZStack {
                            HStack(spacing: -10) {
                                Image("movie 1")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 20, height: 20)
                                    .cornerRadius(20)
                                    .overlay(RoundedRectangle(cornerRadius: 50)
                                        .inset(by: -3)
                                        .stroke(Color.black, lineWidth: 2))
                                Image("movie 1")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 20, height: 20)
                                    .cornerRadius(20)
                                    .overlay(RoundedRectangle(cornerRadius: 50)
                                        .inset(by: -3)
                                        .stroke(Color.black, lineWidth: 2))
                                Image("movie 1")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 20, height: 20)
                                    .cornerRadius(20)
                                    .overlay(RoundedRectangle(cornerRadius: 50)
                                        .inset(by: -3)
                                        .stroke(Color.black, lineWidth: 2))
                            }.scaleEffect(x: -1, y: 1)
                        }
                        Spacer()
                    } .padding(EdgeInsets(top: 50, leading: 20, bottom: 0, trailing: 0))
                }
                .background(Color.black)
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
            }
            .listStyle(.plain)
            .ignoresSafeArea()
        }
        .toolbar(.hidden)
    }
}
    

#Preview {
    ContentView4()
}
