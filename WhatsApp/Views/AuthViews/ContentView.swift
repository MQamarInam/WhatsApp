//
//  ContentView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 03/03/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var moveNext: Bool = false
    
    var body: some View {
            
        NavigationStack {
            MySection
                .navigationDestination(isPresented: $moveNext) {
                    LoadingView()
                }
        }
        .onAppear {
            moveToNext()
        }
        
    }
    
    func moveToNext() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            moveNext = true
        }
    }
    
}

#Preview {
    ContentView()
}

extension ContentView {
    
    var MySection: some View {
        VStack {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 120)
        }
    }
    
}
