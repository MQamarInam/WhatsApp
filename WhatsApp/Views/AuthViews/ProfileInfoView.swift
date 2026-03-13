//
//  ProfileInfoView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 12/03/2026.
//

import SwiftUI

struct ProfileInfoView: View {
    
    @State var nameText: String = ""
    
    var body: some View {
        NavigationStack {
            
            VStack(spacing: 25) {
                
                Text("Profile Info")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Text("Please provide your name and an optional profile photo.")
                    .multilineTextAlignment(.center)
                
                VStack {
                    Image(systemName: "person")
                        .resizable()
                        .foregroundStyle(Color.white)
                        .frame(width: 70, height: 70)
                        .padding(20)
                        .background(Color.green.opacity(0.2))
                        .cornerRadius(60)
                        .overlay(alignment: .bottomTrailing) {
                            Circle()
                                .fill(Color.green)
                                .frame(width: 30)
                                .overlay {
                                    Image(systemName: "plus")
                                        .resizable()
                                        .foregroundStyle(Color.white)
                                        .frame(width: 17, height: 17)
                                        .bold()
                                }
                            
                        }
                    
                }
                
                TextField("Type your name here...", text: $nameText)
                    .padding(6)
                    .padding(.leading, 5)
                    .font(.headline)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(6)
                
                Spacer()
                
                ButtonSection
                
            }
            .padding(.horizontal)
            .padding(.top, 10)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button("Help") { print("Help tapped") }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .tint(.black)
                    }
                }
            }
            
        }
    }
}

#Preview {
    ProfileInfoView()
}

extension ProfileInfoView {
    var ButtonSection: some View {
        NavigationLink {
            MainView()
        } label: {
            Text("Next")
                .foregroundStyle(Color.white)
                .padding(10)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .background(
                    Color(red: 37/255, green: 211/255, blue: 102/255)
                )
                .cornerRadius(8)
        }
    }
}
