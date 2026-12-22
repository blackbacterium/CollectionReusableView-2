//
//  ViewController.swift
//  CollectionReusableView
//
//  Created by brubru on 08.12.2024.
//

import UIKit

struct ElementKind {
	static let badge = "badge-element-kind"
	static let background = "section-background-element-kind"
}

class CollectionViewController: UIViewController {
	private let reuseIdentifier = "reuseIdentifier"
	private var collectionView: UICollectionView!

	override func viewDidLoad() {
		super.viewDidLoad()
		setupView()
		configureCollectionView()
	}
}


private extension CollectionViewController {
	func setupView() {
		let layout = createLayout()
		
		layout.register(
			SectionBackgroundDecorationView.self,
			forDecorationViewOfKind: ElementKind.background
		)
		
		collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
		collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: reuseIdentifier)
		
		collectionView.register(
			SectionHeaderView.self,
			forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
			withReuseIdentifier: SectionHeaderView.reuseIdentifier
		)
		collectionView.register(
			SectionFooterView.self,
			forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
			withReuseIdentifier: SectionFooterView.reuseIdentifier
		)
		
			// Регистрация бейджа
		collectionView.register(
			BadgeView.self,
			forSupplementaryViewOfKind: ElementKind.badge,
			withReuseIdentifier: BadgeView.reuseIdentifier
		)
		
		collectionView.backgroundColor = .white
		collectionView.dataSource = self
		
		view.addSubview(collectionView)
	}
}

// MARK: - Settings Layout
private extension CollectionViewController {
	func createLayout() -> UICollectionViewLayout {
		
		let supplementaryItemSize = NSCollectionLayoutSize(
			widthDimension: .absolute(20),
			heightDimension: .absolute(20)
		)
		
		let constraints = NSCollectionLayoutAnchor(
			edges: [.top, .trailing],
			absoluteOffset: CGPoint(x: 5, y: -5)
		)
		
		let supplementaryItem = NSCollectionLayoutSupplementaryItem(
			layoutSize: supplementaryItemSize,
			elementKind: ElementKind.badge,
			containerAnchor: constraints
		)
		
		let itemSize = NSCollectionLayoutSize(
			widthDimension: .fractionalWidth(0.5),
			heightDimension: .fractionalHeight(1.0)
		)
		
		let item = NSCollectionLayoutItem(layoutSize: itemSize, supplementaryItems: [supplementaryItem])
		item.contentInsets = NSDirectionalEdgeInsets(top: 5, leading: 5, bottom: 5, trailing: 5)
		
		// Создаём группу
		let groupSize = NSCollectionLayoutSize(
			widthDimension: .fractionalWidth(1.0),
			heightDimension: .absolute(150)
		)
		let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
		
		let headerSize = NSCollectionLayoutSize(
			widthDimension: .fractionalWidth(1.0),
			heightDimension: .absolute(50)
		)
		
		let header = NSCollectionLayoutBoundarySupplementaryItem(
			layoutSize: headerSize,
			elementKind: UICollectionView.elementKindSectionHeader,
			alignment: .top
		)
		
		let footerSize =  NSCollectionLayoutSize(
			widthDimension: .fractionalWidth(1.0),
			heightDimension: .absolute(30)
		)
		
		let footer = NSCollectionLayoutBoundarySupplementaryItem(
			layoutSize: footerSize,
			elementKind: UICollectionView.elementKindSectionFooter,
			alignment: .bottom
		)
		
		let sectionBackgroundDecoration = NSCollectionLayoutDecorationItem.background(
			elementKind: ElementKind.background
		)
		sectionBackgroundDecoration.contentInsets = NSDirectionalEdgeInsets(
			top: 5,
			leading: 5,
			bottom: 5,
			trailing: 5
		)
		
		let configuration = UICollectionViewCompositionalLayoutConfiguration()
		configuration.interSectionSpacing = 10
		configuration.boundarySupplementaryItems = [header]
		
		let section = NSCollectionLayoutSection(group: group)
		section.contentInsets = NSDirectionalEdgeInsets(top: 20, leading: 10, bottom: 20, trailing: 10)
		section.boundarySupplementaryItems = [header, footer]
		section.decorationItems = [sectionBackgroundDecoration]
		
		return UICollectionViewCompositionalLayout(section: section, configuration: configuration)
	}
	
	func configureCollectionView() {
		collectionView.translatesAutoresizingMaskIntoConstraints = false
		
		NSLayoutConstraint.activate([
			collectionView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
			collectionView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
			collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
			collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
		])
	}
}

extension CollectionViewController: UICollectionViewDataSource {
	func numberOfSections(in collectionView: UICollectionView) -> Int {
		2
	}
	
	func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
		6
	}
	
	func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
		let cell = collectionView.dequeueReusableCell(withReuseIdentifier: reuseIdentifier, for: indexPath)
		cell.backgroundColor = indexPath.section == 0 ? .systemCyan : .systemTeal
		cell.layer.cornerRadius = 10
		return cell
	}
	
	func collectionView(
		_ collectionView: UICollectionView,
		viewForSupplementaryElementOfKind kind: String,
		at indexPath: IndexPath
	) -> UICollectionReusableView {
		
		if kind == UICollectionView.elementKindSectionHeader {
			let header = collectionView.dequeueReusableSupplementaryView(
				ofKind: kind, withReuseIdentifier: SectionHeaderView.reuseIdentifier, for: indexPath) as! SectionHeaderView
			header.configure(text: "Section \(indexPath.section + 1)")
			return header
		} else if kind == UICollectionView.elementKindSectionFooter {
			let footer = collectionView.dequeueReusableSupplementaryView(
				ofKind: kind, withReuseIdentifier: SectionFooterView.reuseIdentifier, for: indexPath) as! SectionFooterView
			footer.configure(text: "Footer for Section \(indexPath.section + 1)")
			return footer
		} else if kind == ElementKind.badge {
			let badge = collectionView.dequeueReusableSupplementaryView(
				ofKind: kind, withReuseIdentifier: BadgeView.reuseIdentifier, for: indexPath) as! BadgeView
			badge.configureBadge(text: "1")
			badge.isHidden = Bool.random() // Пример случайного показа
			return badge
		}
		
		return UICollectionReusableView()
	}
}
