//
//  SectionFooterView.swift
//  CollectionReusableView
//
//  Created by brubru on 10.12.2024.
//

import UIKit

class SectionFooterView: UICollectionReusableView {
	static let reuseIdentifier = "FooterView"
	private let label = UILabel()
	
	override init(frame: CGRect) {
		super.init(frame: frame)
		label.frame = bounds
		label.textAlignment = .center
		label.font = UIFont.systemFont(ofSize: 12)
		addSubview(label)
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	func configure(text: String) {
		label.text = text
	}
}
