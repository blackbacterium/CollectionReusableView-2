//
//  SceneDelegate.swift
//  CollectionReusableView
//
//  Created by brubru on 08.12.2024.
//

import UIKit

enum Scene {
	case configuration
	case collection
	case sectionProvider
	case sectionProviderConfiguration
	case multiple
}

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
	
	var window: UIWindow?
	
	func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
		guard let windowScene = (scene as? UIWindowScene) else { return }
		window = UIWindow(windowScene: windowScene)
		
		window?.rootViewController = assembly(scene: .multiple)
		window?.makeKeyAndVisible()
	}
}

extension SceneDelegate {
	func assembly(scene: Scene) -> UIViewController {
		switch scene {
		case .configuration:
			return ConfigurationViewController()
		case .collection:
			return CollectionViewController()
		case .sectionProvider:
			return SectionProviderViewController()
		case .sectionProviderConfiguration:
			return SectionProviderConfigurationViewController()
		case .multiple:
			return MultipleSectionsViewController()
		}
	}
}
