//
//  reelsPage.swift
//  Instagram
//
//  Created by iMac1 on 05/02/26.
//

import SwiftUI

struct reelsView: View {
    var body: some View {
        List{
            ZStack(alignment: .topTrailing) {
                VStack(alignment: .leading) {
                    ForEach(list1, id: \.self) { i in
                      
                            ZStack {
                                Image("\(i)")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(minHeight: 850)
                                    .frame(maxHeight: 1175)
        //                            .aspectRatio(1/1, contentMode: .fit)
                                    .clipped()
                            }
                        }
                }
                HStack(spacing: 10) {
                 Image(systemName: "plus")
                     .resizable()
                     .scaledToFit()
                     .frame(height: 15)
                     .foregroundStyle(Color(.white))
                     .padding(10)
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
                 Spacer()
             }
             .background(Color.black)
                
            }

              
            .background(Color.black)
            
            .listRowSeparator(.hidden)
            .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
        }
        .listStyle(.plain)
        .ignoresSafeArea()
        
    }
}

#Preview {
reelsView()
}
