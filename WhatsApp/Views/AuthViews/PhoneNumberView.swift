//
//  PhoneNumberView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 03/03/2026.
//

import SwiftUI

struct PhoneNumberView: View {
    
    @State private var numberField = ""
    @Environment(\.presentationMode) var presentationMode
    
    @State private var showCountryPicker = false
    @State private var selectedCountry: Country? = nil
    
    var body: some View {
        
        NavigationStack {
            
            VStack (spacing: 32) {
                
                TextSection
                numberSection
                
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
            .sheet(isPresented: $showCountryPicker) {
                CountryPickerView(selectedCountry: $selectedCountry)
            }
            
        }
        
    }
}

#Preview {
    PhoneNumberView()
}

extension PhoneNumberView {
    
    var numberSection: some View {
        VStack (spacing: 15) {
            Button {
                showCountryPicker = true
            } label: {
                HStack {
                    if let country = selectedCountry {
                        Text(country.name)
                            .foregroundStyle(Color.black)
                    } else {
                        Text("Pakistan")
                            .foregroundStyle(Color.black)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundStyle(Color.gray)
                }
                .padding(.horizontal)
                .padding(.top)
            }
            
            Divider()
                .padding(.bottom, -3)
            HStack {
                if let country = selectedCountry {
                    Text("+\(country.code)")
                } else {
                    Text("+92")
                }
                TextField("your phone number", text: $numberField)
                    .keyboardType(.numberPad)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .background(Color.gray.opacity(0.3))
        .frame(maxWidth: .infinity)
        .cornerRadius(10)
    }
    
    var ButtonSection: some View {
        NavigationLink {
            VerificationCodeView()
        } label: {
            Text("Next")
                .foregroundStyle(Color.white)
                .padding(10)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .background(
                    numberField.count >= 10 ? Color(red: 37/255, green: 211/255, blue: 102/255) : Color.gray
                )
                .cornerRadius(8)
        }
        .disabled(numberField.count < 10)
    }
    
    var TextSection: some View {
        VStack(spacing: 22) {
            Text("Enter your phone number")
                .font(.title2)
                .fontWeight(.semibold)
            Text("Whatsapp will need to verify your account. Carrier charges may apply.")
                .multilineTextAlignment(.center)
                .font(.subheadline)
        }
         
    }
    
}
