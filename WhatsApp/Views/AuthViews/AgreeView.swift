//
//  AgreeView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 03/03/2026.

import SwiftUI

struct AgreeView: View {
    
    @State private var moveToNext: Bool = false
    
    var body: some View {
        
        NavigationStack {
            VStack {
                
                TopSection
                
                Spacer()
                
                ButtonSection

            }
            .padding(.horizontal)
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    AgreeView()
}

extension AgreeView {
    
    var TopSection: some View {
        VStack(spacing: 30) {
            Text("Welcome to Whatsapp")
                .font(.system(size: 30))
                .bold()
            Image("agreeImage")
                .resizable()
                .scaledToFit()
                .frame(width: 280)
            Text("Read our [Privacy Policy](https://www.whatsapp.com/legal/privacy-policy). Tap agree and continue to accept the [Terms of Service](https://www.whatsapp.com/legal/terms-of-service).")
                .multilineTextAlignment(.center)
                .font(.subheadline)
        }
        .padding(.top, 80)
    }
    
    var ButtonSection: some View {
        NavigationLink {
            PhoneNumberView()
        } label: {
            Text("AGREE AND CONTINUE")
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
