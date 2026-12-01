//
//  ContentView.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/06/22.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State var isShowSheet: Bool = false
    
    var body: some View {
        GeometryReader { geo in
            NavigationStack {
                if isShowSheet {
                    ZStack {
                        // 半透明の背景
                        Color.black.opacity(0.4)
                            .ignoresSafeArea()
                            .onTapGesture {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isShowSheet = false
                                }
                            }
                            .transition(.opacity)
                        // sheet風のパネル
                        DataImportMethodView(isShowSheet: $isShowSheet)
                            .transition(.move(edge: .bottom))
                            // .background(, in: .rect(cornerRadius: ))で角丸を設定可能
                            .background(
                                Color.white
                                    // clipShape は frame の範囲でくり抜く。frame は透明なので、角まで描画がないと効果は見えない。
                                    .clipShape(.rect(topLeadingRadius: 20, topTrailingRadius: 20))
                                    .ignoresSafeArea()
                            )
                            .frame(width: geo.size.width, height: geo.size.height, alignment: .bottom)
                    }
                    .containerBackground(.clear, for: .navigation)
                }
            }
            .environment(\.rootSize, geo.size)
        }
    }
}

#Preview {
    ContentView()
}
