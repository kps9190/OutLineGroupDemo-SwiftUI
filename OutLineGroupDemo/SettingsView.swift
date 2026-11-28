//
//  SettingsView.swift
//  OutLineGroupDemo
//
//  Created by ming on 11/29/26.
//

import SwiftUI

struct SettingsView: View {
    
    @State private var hybridState: Bool = false
    @State private var electricState: Bool = true
    @State private var fuelCellState: Bool = false
    @State private var inversionState: Bool = true
    
    @State private var filtersExpanded: Bool = true
    @State private var colorsExpanded: Bool = true

    
    var body: some View {
        
        Form {
            DisclosureGroup(isExpanded: $filtersExpanded) {
                ToggleControl(title: "하이브리드 차량", state: hybridState)
                ToggleControl(title: "전기 차량", state: electricState)
                ToggleControl(title: "화석연료 차량", state: fuelCellState)
            } label: {
                Label("범주 필터", systemImage: "car.2.fill")
            }
            DisclosureGroup(isExpanded: $colorsExpanded) {
                ColorControl(color: .red, label: "배경색상")
                ColorControl(color: .blue, label: "전면색상")
                ToggleControl(title: "색상 반전", state: inversionState)
            } label: {
                Label("색상 설정", systemImage: "scribble.variable")
            }
        }
    }
}

struct ColorControl: View {
    var color: Color
    var label: String
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Rectangle()
                .fill(color)
                .frame(width: 30, height: 30)
        }
        .padding(.leading)
        .scaledToFill()
    }
}

struct ToggleControl: View {
    var title: String
    @State var state: Bool
    var body: some View {
        Toggle(title, isOn: $state)
            .padding(.leading)
    }
}

#Preview {
    SettingsView()
}

