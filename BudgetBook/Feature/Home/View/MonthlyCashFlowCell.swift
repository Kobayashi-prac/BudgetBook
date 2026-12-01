//
//  MonthlyCashFlowCell.swift
//  BudgetBook
//
//  Created by swiftUI on 2026/11/11.
//

import UIKit

class MonthlyCashFlowCell: UITableViewCell {
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        self.backgroundColor = ColorResource.defaultBackgroundColor
    }
    
}
