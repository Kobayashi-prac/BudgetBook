//
//  View.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/07/18.
//

import SwiftUI

extension View {
    
    func row(_ icon: String, _ title: String, padding: CGFloat = 16) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(.black)
            Text(title)
            Spacer()
        }
        .padding(padding)
    }
}
