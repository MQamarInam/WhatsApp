//
//  LoadingView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 03/03/2026.
//

import SwiftUI

struct LoadingView: View {
    
    @State private var isLoading: Bool = false
    @State private var moveToNext: Bool = false
    
    var body: some View {
        
        NavigationStack {
            MySection
        }
        .onAppear {
            showLoading()
        }
        .navigationBarBackButtonHidden(true)
        
    }
    
    func showLoading() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                isLoading = true
            }
            navigateToNext()
        }
    }
    
    func navigateToNext() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            isLoading = false
            moveToNext = true
        }
    }
    
}

#Preview {
    LoadingView()
}

extension LoadingView {
    
    var MySection: some View {
        VStack(spacing: 12) {
            Spacer()
            
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 80)
            Text("WhatsApp")
                .font(.system(size: 30))
                .bold()
            
            Spacer()
            
            LoadingSection
            
            .navigationDestination(isPresented: $moveToNext) {
                AgreeView()
            }
            
        }
    }
    
    var LoadingSection: some View {
        VStack {
            if isLoading {
                VStack {
                    ProgressView()
                        .tint(.green)
                    Text("Loading...")
                        .kerning(2)
                        .font(.headline)
                        .foregroundStyle(Color.green)
                }
            } else {
                VStack {
                    Text("From")
                        .font(.subheadline)
                        .foregroundStyle(Color.gray)
                    Text("FACEBOOK")
                        .kerning(2)
                        .font(.headline)
                        .foregroundStyle(Color.black.opacity(0.8))
                }
            }
        }
        .frame(height: 50)
    }
    
}
