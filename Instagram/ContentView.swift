//
//  ContentView.swift
//  Instagram
//
//  Created by iMac1 on 30/01/26.
//

import SwiftUI


struct ContentView: View {
    
    @State var isLiked: Bool = false
    @State var likeCount: Int = Int.random(in: 0...1000)
    
    @State var bookmark: Bool = false
    @State var bookmarkCount: Int = Int.random(in: 0...1000)
    
    var body: some View {
       NavigationStack {
           TabView {
               VStack {
                   Rectangle()
                       .fill(Color.white)
                       .frame(height: 40)
                   ScrollView(.vertical) {
                       ZStack {
                           HStack {
                               Image(systemName: "camera")
                                   .font(.system(size: 25))
                                   .foregroundColor(.black)
                               Spacer()
                               Text("Instagram")
                                   .font(.system(size: 25))
                               Spacer()
                               Image(systemName: "paperplane")
                                   .font(.system(size: 25))
                                   .foregroundColor(.black)
                               Image(systemName: "heart")
                                   .font(.system(size: 25))
                                   .foregroundColor(.black)
                           }.padding(10)
                       }
                       
                       feedView(isLiked: $isLiked, likeCount: $likeCount, bookmark: $bookmark, bookmarkCount: $bookmarkCount)
                   }
               }
               .ignoresSafeArea()
               .tabItem {
                   Image(systemName: "house")
                       .font(.largeTitle)
                       .foregroundStyle(Color.black)
               }
               VStack {
                   ContentView4()
               }.tabItem {
                   Image(systemName: "play.square")
               }
               VStack {
                   ContentView2()
               }
               .tabItem {
                   Image(systemName: "paperplane")
               }
               VStack{
                   ContentView3()
               }
               .tabItem {
                   Image(systemName: "magnifyingglass")
               }
               VStack{
                   ContentView1()
                   
               }.tabItem {
                   Image(systemName: "person")
               }

            }
        }
       .toolbar(.hidden)
    }
}

struct feedView: View {
    
    @Binding var isLiked: Bool
    @Binding var likeCount: Int
    
    @Binding var bookmark: Bool
    @Binding var bookmarkCount: Int
    
    var body: some View {
        ScrollView(.vertical) {
            VStack {
                ScrollView(.horizontal) {
                    Spacer()
                    HStack(alignment: .top, spacing: -3) {
                        Spacer()
                        Spacer()
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(50)
                            .frame(height: 70)
                            .overlay(RoundedRectangle(cornerRadius: 50)
                             .inset(by: -3)
                             .stroke(Color.red, lineWidth: 2))
                                ForEach(0..<10) { i in
                                    Image(list1[Int.random(in: 0..<list1.count)])
                                        .resizable()
                                        .cornerRadius(50)
                                        .frame(width: 70, height: 70)
                                        .scaledToFit()
                            }
                                .padding(EdgeInsets(top: 0, leading: 15, bottom: 0, trailing: 0))
                        }
                    Spacer()
                }
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(0..<5) { i in
                            HStack(alignment: .top) {
                                Image("logo")
                                    .resizable()
                                    .scaledToFit()
                                    .cornerRadius(50)
                                    .frame(width: 30, height: 30)
                                    .overlay(RoundedRectangle(cornerRadius: 30)
                                     .inset(by: -3)
                                     .stroke(Color.red, lineWidth: 2))
                                VStack {
                                    HStack{
                                        Text("Tarun Kumar")
                                            .font(.system(size: 12, weight: .bold))
                                        Spacer()
                                        Image(systemName: "ellipsis")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 12, height: 12)
                                    }
                                    HStack{
                                        Image(systemName: "music.note")
                                            .resizable()
                                            .scaledToFit()
                                            .cornerRadius(10)
                                            .frame(width: 12, height: 12)
                                        Text("wavy")
                                            .font(.system(size: 12, weight: .regular))
                                            .padding(EdgeInsets(top: -2, leading: -9, bottom: 0, trailing: 12))
                                        Spacer()
                                    }
                                    .padding(EdgeInsets(top: -4, leading: -2, bottom: 0, trailing: 0))
                                }
                            }
                            .padding(8)
                            ZStack {
                                Image("jailer")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 500)
                                    .shadow(radius: 20)
                                    .clipped()
                                HStack {
                                    Spacer()
                                    ZStack {
                                        Circle()
                                            .frame(width: 30, height: 30)
                                            .foregroundStyle(Color.black.opacity(0.3))
                                        Image(systemName: "speaker.3.fill")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 10)
                                            .foregroundStyle(Color.white)
                                            .clipped()
                                    }
                                }
                                .padding(EdgeInsets(top: 450, leading: 0, bottom: 10, trailing: 10))
                            }
                            HStack {
                                HStack {
                                    HStack{
                                        Button{
                                            isLiked.toggle()
                                            likeCount += isLiked ? 1 : -1
                                    } label: {
                                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                                .resizable()
                                                .frame(width: 15, height: 15)
                                                .foregroundColor(isLiked ? .red: .black)
                                        }
                                        Text("\(likeCount)")
                                    }
                                    HStack {
                                        Image(systemName: "bubble.right")
                                            .resizable()
                                            .frame(width: 15, height: 15)
                                        Text("\(Int.random(in: 0...1000))")
                                    }
                                    HStack {
                                        Image(systemName: "paperplane")
                                            .resizable()
                                            .frame(width: 15, height: 15)
                                        Text("\(Int.random(in: 0...1000))")
                                    }
                                }.frame(height: 30)
                                Spacer()
                                HStack {
                                    Button{
                                        bookmark.toggle()
                                        bookmarkCount += bookmark ? 1 : -1
                                    } label: {
                                        Image(systemName: bookmark ? "bookmark.fill" : "bookmark")
                                            .resizable()
                                            .frame(width: 15, height: 15)
                                            .foregroundColor(bookmark ? .blue: .black)
                                            .padding(EdgeInsets(top: 0, leading: 180, bottom: 0, trailing: 10))
                                    }
                                    
                                }
                            }
                            .padding(EdgeInsets(top: 0, leading: 11, bottom: 10, trailing: 10))
                                Text("Hello, world!")
                                    .foregroundStyle(Color.gray)
                                    .font(Font.custom("Avenir Next", size: 14))
                                .padding(EdgeInsets(top: 0, leading: 11, bottom: 0, trailing: 12))
                        }
                }
            }
        }
    }
    }
}

#Preview {
    ContentView()
}
