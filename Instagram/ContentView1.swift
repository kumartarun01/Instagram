//
//  ContentView1.swift
//  Instagram
//
//  Created by iMac1 on 02/02/26.
//

//
//  ContentView.swift
//  Instagram
//
//  Created by iMac1 on 30/01/26.
//

import SwiftUI

var list1 = ["movie 1", "movie 2", "movie 3", "movie 4", "movie 5", "jailer", "section"]

struct ContentView1: View {
    
    var body: some View {
           NavigationStack {
               VStack {
                   Rectangle()
                       .fill(Color.white)
                       .frame(height: 60)
                   ScrollView(.vertical, showsIndicators: false) {
                           HStack(alignment: .center, spacing: 2) {
                               Image(systemName: "plus")
                                   .font(.system(size: 25))
                                   .foregroundColor(.black)
                                   .padding(10)
                               Spacer()
                               Text("\(Image(systemName: "lock")) tarunkumar02 \(Image(systemName: "chevron.down"))")
                                   .font(.system(size: 20, weight: .semibold))
                               Spacer()
                               Image(systemName: "at")
                                   .padding(10)
                               Image(systemName: "line.horizontal.3")
                                   .font(.system(size: 25))
                                   .foregroundColor(.black)
                           }
                           .padding(.horizontal)

                       profileView
                       PostGridView()
                   }
               }
               .ignoresSafeArea()
        }
           .toolbar(.hidden)
    }
}

    
    var profileView: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack {
                HStack(alignment: .top, spacing: 20) {
                    ZStack{
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(50)
                            .frame(width: 100, height: 100)
                            .overlay(RoundedRectangle(cornerRadius: 50)
                                .inset(by: -3)
                                .stroke(Color.red, lineWidth: 2))
                        Image(systemName: "plus.circle.fill")
                            .resizable()
                            .background(.white)
                            .cornerRadius(10)
                            .frame(width: 30, height: 30)
                            .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.white, lineWidth: 3))
                            .padding(EdgeInsets(top: 70, leading: 70, bottom: 0, trailing: 0))
                        ZStack{
                            Image(systemName: "bubble.left.fill")
                                .resizable()
                                .foregroundStyle(Color.white)
                                .cornerRadius(0)
                                .frame(width: 80, height: 60)
                                .shadow(color: Color.black.opacity(0.3), radius: 3, x: 0, y: 3)
                            
                            Text("What's on your mind?")
                                .foregroundStyle(Color.gray)
                                .font(.system(size: 12, weight: .light))
                                .frame(width: 100, alignment: .center)
                                .padding(EdgeInsets(top: -10, leading: 0, bottom: 0, trailing: 0))
                        }
                        .offset(x: 0, y: -35)
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        Spacer()
                        Text("Tarun Kumar")
                            .font(.headline)
                        HStack(spacing: 45) {
                            VStack(alignment: .leading) {
                                Text("\(Int.random(in: 0...100))")
                                Text("Posts")
                            }
                            VStack(alignment: .leading){
                                Text("\(Int.random(in: 0...100))")
                                Text("Followers")
                            }
                            VStack (alignment: .leading){
                                Text("\(Int.random(in: 0...100))")
                                Text("Following")
                            }
                        }
                        .font(.system(size: 16, weight: .regular))
                        Spacer()
                    }
                    Spacer()
                }
                .padding(EdgeInsets(top: 20, leading: 20, bottom: 20, trailing: 0))
                    VStack {
                        ZStack {
                            Rectangle()
                                .fill(Color.gray)
                                .frame(height: 50)
                                .cornerRadius(3)
                                .opacity(0.2)
                            HStack{
                                VStack(alignment: .leading) {
                                    Text("Professional Dashboard")
                                        .foregroundStyle(Color.black)
                                        .font(.system(size: 12, weight: .bold))
                                    Text("1 view in the last 30 days.")
                                        .foregroundStyle(Color.gray)
                                        .font(.system(size: 8, weight: .semibold))
                                }.padding()
                                Spacer()
                            }
                           
                        }
                        .padding(EdgeInsets(top: 0, leading: 30, bottom: 10, trailing: 15))
                        HStack(alignment: .top, spacing: 8) {
                            ZStack {
                                Rectangle()
                                    .fill(Color.gray)
                                    .frame(height: 30)
                                    .cornerRadius(3)
                                    .opacity(0.2)
                                Text("Edit Profile")
                                    .foregroundStyle(Color.black)
                                    .font(.system(size: 12, weight: .semibold))
                            }
                            ZStack {
                                Rectangle()
                                    .fill(Color.gray)
                                    .frame(height: 30)
                                    .cornerRadius(3)
                                    .opacity(0.2)
                                Text("Share Profile")
                                    .foregroundStyle(Color.black)
                                    .font(.system(size: 12, weight: .semibold))
                            }
                        }
                        .padding(EdgeInsets(top: -10, leading: 30, bottom: 10, trailing: 15))
                    }
                    .padding(EdgeInsets(top: -14, leading: -15, bottom: 0, trailing: 0))
                
                ScrollView(.horizontal) {
                                    HStack(alignment: .top, spacing: -3) {
                                        VStack {
                                            Image(systemName: "plus.circle.fill")
                                                .resizable()
                                                .background(.white)
                                                .cornerRadius(10)
                                                .frame(width: 70, height: 70)
                                                .overlay(RoundedRectangle(cornerRadius: 35).inset(by: -3).stroke(Color.gray, lineWidth: 2))
                                                .padding(10)
                                            Text("New")
                                            Spacer()
                                        }
                                                ForEach(0..<10) { i in
                                                    VStack {
                                                        Image(list1[Int.random(in: 0..<list1.count)])
                                                            .resizable()
                                                            .cornerRadius(50)
                                                            .frame(width: 70, height: 70)
                                                            .scaledToFit()
                                                            .overlay(RoundedRectangle(cornerRadius: 50)
                                                             .inset(by: -3)
                                                             .stroke(Color.gray, lineWidth: 2))
                                                            .padding(10)
                                                        Text("\(i)")
                                                    }
                                            }
                                                .padding(EdgeInsets(top: 2, leading: 15, bottom: 0, trailing: 0))
                                        }
                                    Spacer()
                                }
                HStack {
                    Spacer()
                    Image(systemName: "square.grid.3x3.fill")
                        .font(.title3)
                    Spacer()
                    Image(systemName: "play.rectangle")
                        .font(.title3)
                    Spacer()
                    Image(systemName: "repeat")
                        .font(.title3)
                    Spacer()
                    Image(systemName: "person.crop.square")
                        .font(.title3)
                    Spacer()
                }
                .padding(.vertical, 10)
        }
     }
  }
var column1 = [
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2)
]

struct PostGridView: View {
    var body: some View {
        VStack {
            ScrollView(.vertical) {
                LazyVGrid(columns: column1,alignment: .leading, spacing: 4) {
                    ForEach(list1.reversed(), id: \.self) { item in
                        Image("\(item)")
                            .resizable()
//                            .scaledToFit()
                            .frame(minHeight: 200)
                            .frame(maxHeight: .infinity)
                            .aspectRatio(1/1.5,contentMode: .fill)
                            .clipped()
                            .background(Color.black)
                    }
                }
            }
        }
    }
}



#Preview {
    ContentView1()
}
