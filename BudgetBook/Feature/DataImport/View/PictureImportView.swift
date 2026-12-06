//
//  PictureImportView.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/07/16.
//

import SwiftUI

struct PictureImportView: View {
    
    @State private var text = ""
    
    var body: some View {
        TextField("テスト", text: $text)
    }
}

#Preview {
    PictureImportView()
}
