//
//  CountryModel.swift
//  WhatsApp
//
//  Created by Qaim's Macbook  on 04/03/2026.
//

import Foundation

import SwiftUI

struct Country: Identifiable {
    let id = UUID()
    let name: String
    let code: String
    let flag: String
}

let countries = [
    Country(name: "Afghanistan", code: "93", flag: "🇦🇫"),
    Country(name: "Albania", code: "355", flag: "🇦🇱"),
    Country(name: "Algeria", code: "213", flag: "🇩🇿"),
    Country(name: "Argentina", code: "54", flag: "🇦🇷"),
    Country(name: "Australia", code: "61", flag: "🇦🇺"),
    Country(name: "Austria", code: "43", flag: "🇦🇹"),
    Country(name: "Bangladesh", code: "880", flag: "🇧🇩"),
    Country(name: "Belgium", code: "32", flag: "🇧🇪"),
    Country(name: "Brazil", code: "55", flag: "🇧🇷"),
    Country(name: "Canada", code: "1", flag: "🇨🇦"),
    Country(name: "Chile", code: "56", flag: "🇨🇱"),
    Country(name: "China", code: "86", flag: "🇨🇳"),
    Country(name: "Colombia", code: "57", flag: "🇨🇴"),
    Country(name: "Czech Republic", code: "420", flag: "🇨🇿"),
    Country(name: "Denmark", code: "45", flag: "🇩🇰"),
    Country(name: "Egypt", code: "20", flag: "🇪🇬"),
    Country(name: "Finland", code: "358", flag: "🇫🇮"),
    Country(name: "France", code: "33", flag: "🇫🇷"),
    Country(name: "Germany", code: "49", flag: "🇩🇪"),
    Country(name: "Greece", code: "30", flag: "🇬🇷"),
    Country(name: "Hong Kong", code: "852", flag: "🇭🇰"),
    Country(name: "Hungary", code: "36", flag: "🇭🇺"),
    Country(name: "Iceland", code: "354", flag: "🇮🇸"),
    Country(name: "India", code: "91", flag: "🇮🇳"),
    Country(name: "Indonesia", code: "62", flag: "🇮🇩"),
    Country(name: "Ireland", code: "353", flag: "🇮🇪"),
    Country(name: "Israel", code: "972", flag: "🇮🇱"),
    Country(name: "Italy", code: "39", flag: "🇮🇹"),
    Country(name: "Japan", code: "81", flag: "🇯🇵"),
    Country(name: "Kenya", code: "254", flag: "🇰🇪"),
    Country(name: "Malaysia", code: "60", flag: "🇲🇾"),
    Country(name: "Mexico", code: "52", flag: "🇲🇽"),
    Country(name: "Netherlands", code: "31", flag: "🇳🇱"),
    Country(name: "New Zealand", code: "64", flag: "🇳🇿"),
    Country(name: "Nigeria", code: "234", flag: "🇳🇬"),
    Country(name: "Norway", code: "47", flag: "🇳🇴"),
    Country(name: "Pakistan", code: "92", flag: "🇵🇰"),
    Country(name: "Philippines", code: "63", flag: "🇵🇭"),
    Country(name: "Poland", code: "48", flag: "🇵🇱"),
    Country(name: "Portugal", code: "351", flag: "🇵🇹"),
    Country(name: "Qatar", code: "974", flag: "🇶🇦"),
    Country(name: "Romania", code: "40", flag: "🇷🇴"),
    Country(name: "Russia", code: "7", flag: "🇷🇺"),
    Country(name: "Saudi Arabia", code: "966", flag: "🇸🇦"),
    Country(name: "Singapore", code: "65", flag: "🇸🇬"),
    Country(name: "South Africa", code: "27", flag: "🇿🇦"),
    Country(name: "South Korea", code: "82", flag: "🇰🇷"),
    Country(name: "Spain", code: "34", flag: "🇪🇸"),
    Country(name: "Sweden", code: "46", flag: "🇸🇪"),
    Country(name: "Switzerland", code: "41", flag: "🇨🇭"),
    Country(name: "Thailand", code: "66", flag: "🇹🇭"),
    Country(name: "Turkey", code: "90", flag: "🇹🇷"),
    Country(name: "United Arab Emirates", code: "971", flag: "🇦🇪"),
    Country(name: "United Kingdom", code: "44", flag: "🇬🇧"),
    Country(name: "United States", code: "1", flag: "🇺🇸"),
    Country(name: "Vietnam", code: "84", flag: "🇻🇳")
]
