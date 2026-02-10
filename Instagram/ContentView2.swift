//
//  ContentView2.swift
//  Instagram
//
//  Created by iMac1 on 03/02/26.
//

import SwiftUI

struct ContentView2: View {
    var body: some View {
        NavigationStack {
            HStack {
                NavigationLink {
                    ContentView()
                }label: {
                    Image(systemName: "arrow.left")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 20)
                        .foregroundStyle(Color.black)
                        .cornerRadius(0)
                        .padding(.leading, 20)
                }
                Spacer()
                Text("tarunkumar02 \(Image(systemName: "chevron.down"))")
                    .font(.system(size: 20, weight: .semibold, design: .default))
                Spacer()
                Image(systemName: "square.and.pencil")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 20)
                    .cornerRadius(0)
                    .padding(.trailing, 20)
            }
            List {
                ZStack {
                    Rectangle()
                        .fill(Color.black)
                        .opacity(0.05)
                        .cornerRadius(30)
                        .frame(height: 40)
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                        Text("Search or Meta AI")
                            .font(Font.system(size: 14, weight: .semibold))
                        Spacer()
                    }
                    .padding(.leading, 20)
                    .foregroundStyle(Color.gray)
                }
                ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            Spacer()
                            ForEach(list1, id: \.self ) { index in
                                ZStack {
                                    Image("\(index)")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 80, height: 80)
                                        .cornerRadius(70)
                                    ZStack {
                                        Image(systemName: "bubble.left.fill")
                                            .resizable()
                                            .scaledToFit()
                                            .cornerRadius(5)
                                            .foregroundStyle(Color.white)
                                            .frame(width: 50, height: 50)
                                            .shadow(color: Color.black.opacity(0.5), radius: 3, x: 3, y: 6)
                                        Text("What's happening?")
                                            .foregroundStyle(Color.gray)
                                            .frame(width: 50, height: 50)
                                            .font(.system(size: 8))
                                    }
                                    .padding(EdgeInsets(top: -30, leading: 0, bottom: 20, trailing: 0))
                                }
                            }
                        }.frame(height: 90)
                }.listRowSeparator(.hidden)
                HStack {
                    Text("Messages")
                        .font(Font.system(size: 20, weight: .semibold, design: .default))
                    Spacer()
                    Text("Requests")
                        .font(Font.system(size: 20, weight: .semibold, design: .default))
                        .foregroundStyle(Color.blue)
                }
                ForEach(list1, id: \.self ) { index in
                    NavigationLink {
                        ContentView5()
                    }label: {
                        HStack {
                            Image("\(index)")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 70, height: 70)
                                .cornerRadius(70)
                            Text("Tarun Kumar")
                                .font(.system(size: 18, weight: .semibold, design: .default))
                            Spacer()
                            Image(systemName: "camera")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 25)
                                .cornerRadius(0)
                            
                        }
                    }
                    .navigationLinkIndicatorVisibility(.hidden)
                }
//                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
            }
            
        }
        .toolbar(.hidden)
                .listStyle(.plain)
    }
}

#Preview {
    ContentView2()
}
