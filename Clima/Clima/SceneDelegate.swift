//
//  SceneDelegate.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 17/11/2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

  var window: UIWindow?

  func scene(_ scene: UIScene,
             willConnectTo session: UISceneSession,
             options connectionOptions: UIScene.ConnectionOptions) {
    
    guard let windowScene: UIWindowScene = (scene as? UIWindowScene) else { return }
    
    let window: UIWindow = UIWindow(windowScene: windowScene)
    
    let storyboard: UIStoryboard = UIStoryboard(name: ViewConstants.homeViewController, bundle: nil)
    let homeViewController: HomeViewController = storyboard.instantiateViewController(withIdentifier: ViewConstants.homeViewControllerStoryboard) as! HomeViewController
    
    let apiDataManager: ApiDataManagerProtocol = ApiDataManager(locationManager: CurrentLocationManager())
    let storageManager: CityStorageManagerProtocol = CityStorageManager()
    homeViewController.viewModel = HomeViewModel(
      weatherService: apiDataManager,
      storeManager: storageManager
    )
    
    let navController = UINavigationController(rootViewController: homeViewController)
    
    let appearance: UINavigationBarAppearance = UINavigationBarAppearance()
    appearance.backgroundColor = .darkBlue
    appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
    UINavigationBar.appearance().standardAppearance = appearance
    UINavigationBar.appearance().compactAppearance = appearance
    UINavigationBar.appearance().scrollEdgeAppearance = appearance
    
    window.rootViewController = navController
    self.window = window
    window.makeKeyAndVisible()
  }
  
  
}

