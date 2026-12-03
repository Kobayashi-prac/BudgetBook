//
//  ContentView.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/06/22.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(\.dismiss) private var dismiss
        
    var body: some View {
        GeometryReader { geo in
            NavigationStack {
                ZStack {
                    // 半透明の背景
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            dismiss()
                        }
                    // sheet風のパネル
                    DataImportMethodView()
                        // .background(, in: .rect(cornerRadius: ))で角丸を設定可能
                        .background(
                            Color.white
                                // clipShape は frame の範囲でくり抜く。frame は透明なので、角まで描画がないと効果は見えない。
                                .clipShape(.rect(topLeadingRadius: 20, topTrailingRadius: 20))
                                .ignoresSafeArea()
                        )
                        .frame(width: geo.size.width, height: geo.size.height, alignment: .bottom)
                }
                // TODO: iOS18以上専用のため下限OS16以上に拡張時に分岐を用意する
                .containerBackground(.clear, for: .navigation)
            }
            .environment(\.rootSize, geo.size)
            .environment(\.dismissFlow, {
                dismiss()
            })
        }
    }
}

#Preview {
    ContentView()
}
