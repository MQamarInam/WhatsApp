//
//  CountryPickerView.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 04/03/2026.
//

import SwiftUI

struct CountryPickerView: View {
    
    @Binding var selectedCountry: Country?
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    
    var filteredCountries: [Country] {
        if searchText.isEmpty { return countries }
        return countries.filter { $0.name.lowercased().contains(searchText.lowercased()) }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredCountries) { country in
                HStack {
                    Text(country.flag)
                    Text(country.name)
                    Spacer()
                    Text("+\(country.code)")
                        .foregroundColor(.gray)
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    selectedCountry = country
                    dismiss()
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Select Country")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search country")
        }
    }
}

#Preview {
    CountryPickerView(selectedCountry: .constant(
        Country(name: "Pakistan", code: "+92", flag: "🇵🇰")
    ))
}
