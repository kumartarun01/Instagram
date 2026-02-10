//
//  ContentView3.swift
//  Instagram
//
//  Created by iMac1 on 05/02/26.
//

import SwiftUI
var column2 = [
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2),
    GridItem(.flexible(minimum: 50, maximum: .infinity), spacing: 2)
]
struct ContentView3: View {
        @State var isTap: Bool = false
        var body: some View {
            NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                ZStack {
                    Rectangle()
                        .fill(Color.black)
                        .opacity(0.05)
                        .cornerRadius(30)
                        .frame(height: 40)
                        .padding(10)
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                        Text("Search with Meta AI")
                            .font(Font.system(size: 14, weight: .semibold))
                        Spacer()
                    }
                    .padding(.leading, 20)
                    .foregroundStyle(Color.gray)
                }
                searchView(isTap: $isTap)
            }
        }
            .toolbar(.hidden)
    }
    
    struct searchView: View {
        @Binding var isTap: Bool
        
        var body: some View {
            VStack {
                Button{
                    isTap.toggle()
                }label: {
                    NavigationLink {
                        ContentView4()
                    }label: {
                        ScrollView(.vertical, showsIndicators: false) {
                            LazyVGrid(columns: column1,alignment: .leading, spacing: 4) {
                                ForEach(list1, id: \.self) { item in
                                    Image("\(item)")
                                        .resizable()
//                                        .scaledToFit()
                                        .frame(minHeight: 200)
                                        .frame(maxHeight: .infinity)
                                        .aspectRatio(1/1.5, contentMode: .fill)
                                        .clipped()
                                }
                            }
                        }
                    }
                }
                
            }
        }
    }
}
#Preview {
    ContentView3()
}
