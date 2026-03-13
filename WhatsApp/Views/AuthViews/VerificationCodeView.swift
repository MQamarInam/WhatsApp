//
//  VerificationCodeView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 04/03/2026.
//

import SwiftUI

struct VerificationCodeView: View {
    
    @Environment(\.presentationMode) var presentationMode
    
    @State private var otp: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedIndex: Int?
    
    var body: some View {
        NavigationStack {
            
            VStack(spacing: 25) {
                
                Text("Verify your phone number")
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Text("Enter the 6-Digit code we sent to your phone number.")
                    .multilineTextAlignment(.center)
                
                HStack(spacing: 6) {
                            
                    textFieldSection
                    
                }
                .padding()
                .onAppear {
                    focusedIndex = 0
                }
                
                Text("Didn't receive a verification code?")
                
                Spacer()
                
                ButtonSection
                
            }
            .padding(.horizontal)
            .padding(.top, 10)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        presentationMode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .tint(.black)
                    }

                }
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
    VerificationCodeView()
}

extension VerificationCodeView {
    
    var textFieldSection: some View {
        ForEach(0..<6, id: \.self) { index in
                    
            TextField("", text: $otp[index])
                .frame(width: 40, height: 50)
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .border(Color.gray, width: 1)
                .focused($focusedIndex, equals: index)
                .onChange(of: otp[index]) { oldValue, newValue in
                    if newValue.count > 1 {
                        otp[index] = String(newValue.prefix(1))
                    }
                    if newValue.count == 1 {
                        if index < 5 {
                            focusedIndex = index + 1
                        }
                    }
                    if newValue.isEmpty {
                        if index > 0 {
                            focusedIndex = index - 1
                        }
                    }
                }
        }
    }
    
    var ButtonSection: some View {
        NavigationLink {
            ProfileInfoView()
        } label: {
            Text("Next")
                .foregroundStyle(Color.white)
                .padding(10)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .background(
                    isOTPComplete ? Color(red: 37/255, green: 211/255, blue: 102/255) : Color.gray
                )
                .cornerRadius(8)
        }
        .disabled(!isOTPComplete)
    }
    
    var isOTPComplete: Bool {
        otp.allSatisfy { !$0.isEmpty }
    }
    
}
