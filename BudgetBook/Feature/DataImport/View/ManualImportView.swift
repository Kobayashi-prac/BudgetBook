//
//  ManualImportView.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/07/16.
//

import SwiftUI

enum TransactionType: String, CaseIterable {
    case expense = "支出"
    case income = "収入"
}

enum TransactionCategory: CaseIterable, Identifiable {
    
    var id: Self {
        self
    }
    
    /// 食費
    case food
    /// 日用品
    case dailyGoods
    /// 交通
    case transport
    /// 住居
    case housing
    /// 娯楽
    case entertainment
    /// 医療
    case medical
    /// カフェ
    case cafe
    /// その他
    case other
    
    var name: String {
        switch self {
        case .food:
            return "食費"
        case .dailyGoods:
            return "日用品"
        case .transport:
            return "交通"
        case .housing:
            return "住居"
        case .entertainment:
            return "娯楽"
        case .medical:
            return "医療"
        case .cafe:
            return "カフェ"
        case .other:
            return "その他"
        }
    }
    
    var iconName: String {
        switch self {
        case .food:
            return "fork.knife"
        case .dailyGoods:
            return "bag.fill"
        case .transport:
            return "tram.fill"
        case .housing:
            return "house"
        case .entertainment:
            return "gamecontroller"
        case .medical:
            return "heart.text.square"
        case .cafe:
            return "cup.and.saucer"
        case .other:
            return "ellipsis"
        }
    }
    
    var subcategories: [String] {
        switch self {
        case .food:
            return ["レストラン"]
        case .dailyGoods:
            return ["スーパー", "ドラッグストア"]
        case .transport:
            return []
        case .housing:
            return []
        case .entertainment:
            return []
        case .medical:
            return []
        case .cafe:
            return []
        case .other:
            return []
        }
    }
}

enum TextFieldType {
    case amount
    case memo
}

struct ManualImportView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dismissFlow) private var dismissFlow
    @State private var isSelectedCategory: TransactionCategory?
    @State private var isPresentEditSheet: Bool = false
    @State private var isContinuous: Bool = false
    @FocusState private var isFocused: TextFieldType?
    
    var body: some View {
        ScrollView {
            VStack {
                TransactionTypeTab()
                
                amountImputView(isFocused: $isFocused)
                
                CategoryView(isPresentEditSheet: $isPresentEditSheet,
                             isSelectedCategory: $isSelectedCategory)
                
                DetailView(isFocused: $isFocused,
                           isSelectedCategory: $isSelectedCategory)
                
                ButtonView(isContinuous: $isContinuous)
            }
        }
        .onTapGesture {
            isFocused = nil
            isSelectedCategory = nil
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("取引を追加")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    isFocused = nil
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isFocused = nil
                    dismissFlow()
                } label: {
                    Image(systemName: "xmark")
                }
            }
        }
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color(.white), for: .navigationBar)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button {
                    isFocused = nil
                } label: {
                    Text("完了")
                }
            }
        }
        .sheet(isPresented: $isPresentEditSheet) {
            EmptyView()
        }
        .navigationDestination(isPresented: $isContinuous) {
            ManualImportView()
        }
    }
}

struct TransactionTypeTab: View {
    
    @Namespace private var select
    @State private var selection: Int = 0
    
    let transactions = TransactionType.allCases
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(transactions.indices, id: \.self) { index in
                Text(transactions[index].rawValue)
                    .font(.subheadline.bold())
                    .foregroundStyle(selection == index ? .black : .secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .overlay(alignment: .bottom) {
                        if selection == index {
                            Rectangle()
                                .frame(height: 1)
                                .foregroundStyle(.black)
                                .matchedGeometryEffect(id: "selectType",
                                                       in: select)
                        }
                    }
                    .contentShape(.rect)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            selection = index
                        }
                    }
            }
        }
        .background(alignment: .bottom) {
            Rectangle()
                .frame(height: 1)
                .foregroundStyle(Color(.systemGray5))
        }
        .padding(16)
    }
}

struct amountImputView: View {
    
    @Environment(\.rootSize) private var rootSize
    @State private var amount: Int?
    @FocusState.Binding var isFocused: TextFieldType?
    
    var body: some View {
        Text("金額")
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
        
        HStack(alignment: .bottom) {
            TextField("0", value: $amount, format: .number)
                .font(.system(size: 50, weight: .semibold))
                .keyboardType(.numberPad)
                .focused($isFocused, equals: .amount)
                .multilineTextAlignment(.trailing)
                .minimumScaleFactor(0.5)
                // TODO: 具体的な高さの指定について要検討
                .frame(minHeight: 70)
            Text("円")
                .font(.system(size: 30, weight: .bold))
                .padding(EdgeInsets(top: 0,
                                    leading: 0,
                                    bottom: 0,
                                    trailing: 16))
        }
        .frame(maxWidth: rootSize.width, alignment: .trailing)
    }
}

struct CategoryView: View {
    
    @Binding var isPresentEditSheet: Bool
    @Binding var isSelectedCategory: TransactionCategory?
    
    var columns: [GridItem] = Array(repeating: .init(.flexible()), count: 4)
    
    var body: some View {
        VStack {
            HStack {
                Text("カテゴリ")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                Button {
                    isPresentEditSheet = true
                } label: {
                    Label("編集", systemImage: "pencil")
                        .padding(5)
                        .padding(.horizontal, 5)
                        .background(
                            RoundedRectangle(cornerRadius: 30)
                                .fill(Color(.systemGray5))
                        )
                        .contentShape(.rect)
                }
                .foregroundStyle(.primary)
                .padding(.horizontal, 16)
            }
            .padding(.top, 6)
            
            LazyVGrid(columns: columns) {
                ForEach(TransactionCategory.allCases) { category in
                    VStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .frame(width: 55, height: 55)
                                .foregroundStyle(Color(.systemGray5))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .strokeBorder(
                                            isSelectedCategory == category ? .black : .clear,
                                            lineWidth: 2
                                        )
                                )
                            Image(systemName: category.iconName)
                                .resizable()
                                .scaledToFit()
                                .foregroundStyle(.black)
                                .frame(width: 22, height: 22)
                        }
                        .onTapGesture {
                            isSelectedCategory = category
                        }
                        Text("\(category.name)")
                            .opacity(isSelectedCategory == category ? 1 : 0.5)
                            .font(.system(size: 15))
                    }
                }
            }
            .padding()
        }
        // TODO: 範囲外をタップしたら選択解除
        .onTapGesture {
            isSelectedCategory = nil
        }
    }
}

struct DetailView: View {
    
    @State private var subcategory: String = ""
    @State private var selectedDate: Date = Date()
    @State private var memo: String = ""
    @FocusState.Binding var isFocused: TextFieldType?
    
    @Binding var isSelectedCategory: TransactionCategory?
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                row("calendar", "日付")
                Spacer()
                ZStack {
                    DatePicker("",
                               selection: $selectedDate,
                               displayedComponents: [.date])
                    .labelsHidden()
                    .colorMultiply(.clear)
                    Text(selectedDate,
                         format: Date.FormatStyle(date: .numeric)
                        .locale(Locale(identifier: "ja_JP")))
                    .foregroundStyle(.secondary)
                }
            }
            Divider()
            HStack {
                row("creditcard", "タグ")
                Spacer()
                if let category = isSelectedCategory {
                    Menu {
                        Picker("", selection: $subcategory) {
                            ForEach(category.subcategories, id: \.self) { category in
                                Text(category)
                            }
                        }
                    } label: {
                        Text(subcategory.isEmpty ? category.subcategories.first ?? "" : subcategory)
                            .foregroundStyle(.black)
                            .opacity(0.5)
                            .padding()
                    }
                }
            }
            Divider()
            VStack(spacing: 0) {
                row("note.text", "メモ")
                TextField("メモを入力", text: $memo, axis: .vertical)
                    .focused($isFocused, equals: .memo)
                    .textFieldStyle(.plain)
                    .lineLimit(3...6)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(.systemGray6))
                            .stroke(.gray.opacity(0.4))
                    )
                    .padding(EdgeInsets(top: 0,
                                        leading: 20,
                                        bottom: 20,
                                        trailing: 20))
            }
        }
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}

struct ButtonView: View {
    
    @Environment(\.dismissFlow) private var dismissFlow
    
    @Binding var isContinuous: Bool
    
    var body: some View {
        VStack(spacing: 10) {
            Button {
                isContinuous = true
            } label: {
                Text("続けて入力")
                    .font(.system(size: 18, weight: .medium))
                    .padding(.vertical, 17)
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray4),
                                in: RoundedRectangle(cornerRadius: 10))
            }
            .foregroundStyle(.primary)
            
            Button {
                dismissFlow()
            } label: {
                Text("保存して終了")
                    .font(.system(size: 18, weight: .medium))
                    .padding(.vertical, 17)
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray2),
                                in: RoundedRectangle(cornerRadius: 10))
            }
            .foregroundStyle(.primary)
        }
        .padding()
    }
}

#Preview {
    GeometryReader { geo in
        NavigationStack {
            ManualImportView()
        }
        .environment(\.rootSize, geo.size)
    }
}
