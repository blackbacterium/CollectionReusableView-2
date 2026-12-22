//
//  SeactionHeaderView.swift
//  CollectionReusableView
//
//  Created by brubru on 09.12.2024.
//

import UIKit

class SectionHeaderView: UICollectionReusableView {
	static let reuseIdentifier = "SectionHeaderView"
	private let label = UILabel()
	
	override init(frame: CGRect) {
		super.init(frame: frame)
		label.frame = bounds
		label.textAlignment = .center
		label.font = UIFont.boldSystemFont(ofSize: 16)
		addSubview(label)
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	func configure(text: String) {
		label.text = text
	}
}
