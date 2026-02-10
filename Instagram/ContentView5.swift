//
//  ContentView5.swift
//  Instagram
//
//  Created by iMac1 on 06/02/26.
//

import SwiftUI

struct ContentView5: View {
    var body: some View {
        NavigationStack {
            ZStack{
                VStack {
                    HStack(spacing: 10){
                        NavigationLink {
                            ContentView2()
                        }label: {
                            Image(systemName: "arrow.left")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 25)
                                .cornerRadius(10)
                                .foregroundColor(Color.black)
                        }
                        
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 30)
                            .cornerRadius(50)
    //                        .overlay(RoundedRectangle(cornerRadius: 30)
    //                            .stroke(Color.red, lineWidth: 2))
                        VStack(alignment: .leading) {
                            Text("Tarun Kumar")
                                .font(Font.system(size: 18, weight: .bold))
                                .foregroundStyle(Color.black)
                            Text("tarunkumar02")
                                .font(Font.system(size: 10, weight: .regular))
                                .foregroundStyle(Color.gray)
                        }
                        Spacer()
                        Image(systemName: "tag")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 30)
                            .cornerRadius(10)
                        Image(systemName: "phone")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 30)
                            .cornerRadius(10)
                        Image(systemName: "video.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 25)
                            .cornerRadius(5)
                    }.padding()
                    Spacer()
                    
                    List{
                        VStack(alignment: .leading) {
                            ZStack {
                                Rectangle()
                                    .scaledToFill()
                                    .frame(width: 200,height: 30)
                                    .cornerRadius(15)
                                    .foregroundStyle(Color.gray.opacity(0.2))
                                Text("Hello World")
                                    .font(Font.system(size: 14, weight: .regular))
                                    .foregroundStyle(Color.black)
                            }
                            
                        }
                    }
                    .listRowSeparator(.hidden)
                    .listStyle(.plain)
                    .ignoresSafeArea()
                    
                        ZStack{
                            Rectangle()
                                .frame(height: 40)
                                .foregroundStyle(Color.gray.opacity(0.3))
                                .cornerRadius(20)
                            HStack(spacing: 10){
                                Image(systemName: "camera.circle.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 30)
                                    .foregroundStyle(Color.blue)
                                Text("Message...")
                                    .font(Font.system(size: 14, weight: .regular))
                                Spacer()
                                Image(systemName: "mic")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 15)
                                    .foregroundStyle(Color.black)
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 15)
                                    .foregroundStyle(Color.black)
                                Image(systemName: "plus.circle")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 15)
                                    .foregroundStyle(Color.black)
                            }
                            .padding(10)
                        }.padding(EdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10))
                    }
                }
            }
        .toolbar(.hidden)
        }
    }

#Preview {
    ContentView5()
}
