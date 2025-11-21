//
//  HomeViewController.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 17/11/2025.
//

import UIKit

final class HomeViewController: UIViewController {
  
  // MARK: - Properties
  var viewModel: HomeViewModelProtocol?
  @IBOutlet weak var currentLocationLabel: UILabel!
  @IBOutlet weak var tempLabel: UILabel!
  @IBOutlet weak var descriptionLabel: UILabel!
  @IBOutlet weak var citiesWeatherTableView: UITableView!
  @IBOutlet weak var labelsStack: UIStackView!
  @IBOutlet weak var addCityButton: UIButton!
  let searchController: UISearchController = UISearchController(searchResultsController: nil)
  var searchResults: [CityResult] = []
  
  // MARK: - Life cycle
  override func viewDidLoad() {
    super.viewDidLoad()
    bindViewModel()
    setUpNavigationBar()
    setupSearchController()
    setUpHeaderLabels()
    setUpTableView()
    setCardView(outlet: labelsStack)
    setCardView(outlet: citiesWeatherTableView)
    setUpSearchButton()
    viewModel?.loadCurrentLocationWeather()
    enableCurrentWeatherTap()
  }
  
  // MARK: - Methods
  private func setUpNavigationBar() {
    title = ViewConstants.title
  }
  
  private func setupSearchController() {
    searchController.searchResultsUpdater = self
    searchController.obscuresBackgroundDuringPresentation = false
    navigationItem.searchController = searchController
    definesPresentationContext = true
    let textField: UISearchTextField = searchController.searchBar.searchTextField
    textField.attributedPlaceholder = NSAttributedString(
      string: ViewConstants.searchControllerPlaceholder,
      attributes: [.foregroundColor: UIColor.white]
    )
    textField.textColor = .white
  }
  
  private func setUpHeaderLabels() {
    setUpLabels(
      for: currentLocationLabel,
      size: ViewConstants.currentLocationFontSize
    )
    setUpLabels(
      for: tempLabel,
      size: ViewConstants.temperatureFontSize
    )
    setUpLabels(
      for: descriptionLabel,
      size: ViewConstants.descriptionFontSize)
    
  }
  
  private func setUpTableView() {
    citiesWeatherTableView.backgroundColor = .clear
    citiesWeatherTableView.dataSource = self
    citiesWeatherTableView.delegate = self
    citiesWeatherTableView.layer.borderColor = UIColor.white.cgColor
    citiesWeatherTableView.layer.borderWidth = ViewConstants.borderWidth
    citiesWeatherTableView.layer.cornerRadius = ViewConstants.cornerRadius12
    citiesWeatherTableView.layer.masksToBounds = true
  }
  
  private func setUpSearchButton() {
    addCityButton.setTitle(ViewConstants.addCityButtonTitle, for: .normal)
  }
  
  private func handleLocationDenied() {
    let retry: UIAlertAction = UIAlertAction(title:  ViewConstants.openSettingButton, style: .default) {_ in
      if let url: URL = URL(string: UIApplication.openSettingsURLString) {
        UIApplication.shared.open(url)
      }
    }
    
    let cancel: UIAlertAction = UIAlertAction(title: ViewConstants.cancelButton, style: .cancel) { [weak self] _ in
      self?.viewModel?.loadWeatherForDefaultLocation()
    }
    
    let alert: UIAlertController = AlertFactory.makeAlert(
      title: ViewConstants.deniedAlertTitle,
      message: ViewConstants.deniedAlertMessage,
      actions: [cancel, retry]
    )
    self.present(alert, animated: true)
  }
  
  private func bindViewModel() {
    
    viewModel?.onWeatherLoaded = { [weak self] data in
      DispatchQueue.main.async {
        self?.currentLocationLabel.text = data.location
        self?.tempLabel.text = data.temperature
        self?.descriptionLabel.text = data.main
      }
    }
    
    viewModel?.onError = { [weak self] message in
      DispatchQueue.main.async {
        let alert = AlertFactory.makeAlert(message: message)
        self?.present(alert, animated: true)
      }
    }
    
    viewModel?.onSearchResults = { [weak self] results in
      DispatchQueue.main.async {
        self?.searchResults = results
        self?.citiesWeatherTableView.reloadData()
      }
    }
    
    viewModel?.onCitiesUpdated = { [weak self] in
      DispatchQueue.main.async {
        self?.citiesWeatherTableView.reloadData()
      }
    }
    
    viewModel?.onLocationDenied = { [weak self] in
      DispatchQueue.main.async {
        self?.handleLocationDenied()
      }
    }
  }
  
  private func setCardView(outlet: UIView) {
    let cardView: UIView = UIView()
    cardView.backgroundColor = .darkBlue.withAlphaComponent(ViewConstants.colorAlpha)
    cardView.layer.cornerRadius = ViewConstants.cardViewCornerRadius
    cardView.layer.masksToBounds = false
    outlet.superview?.insertSubview(cardView, belowSubview: outlet)
    cardView.translatesAutoresizingMaskIntoConstraints = false
    
    NSLayoutConstraint.activate([
      cardView.topAnchor.constraint(equalTo: outlet.topAnchor, constant: ViewConstants.topAnchorConstraint),
      cardView.leadingAnchor.constraint(equalTo: outlet.leadingAnchor, constant: ViewConstants.leadingAnchorConstraint),
      cardView.trailingAnchor.constraint(equalTo: outlet.trailingAnchor, constant: ViewConstants.trailingAnchorConstraint),
      cardView.bottomAnchor.constraint(equalTo: outlet.bottomAnchor, constant: ViewConstants.bottomAnchorConstraint)
    ])
  }
  
  private func setUpLabels(
    for label: UILabel,
    size: CGFloat
  ) {
    label.textColor = .darkBlue
    label.font = UIFont.systemFont(
      ofSize: size,
      weight: .semibold
    )
    label.textAlignment = .center
  }
  
  private func goToDetail(with item: CityWeather? ) {
    let storyboard: UIStoryboard = UIStoryboard(name: ViewConstants.detailViewController, bundle: nil)
    let detailVC: DetailViewController = storyboard.instantiateViewController(
      withIdentifier: ViewConstants.detailViewControllerStoryboard
    ) as! DetailViewController
    guard let city: CityWeather = item else { return }
    detailVC.viewModel = DetailViewModel(weather: city, weatherService: viewModel?.weatherService)
    navigationController?.pushViewController(detailVC, animated: true)
  }
  
  private func enableCurrentWeatherTap() {
    let tapGesture: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(currentWeatherTapped))
    labelsStack.isUserInteractionEnabled = true
    labelsStack.addGestureRecognizer(tapGesture)
  }
  
  // MARK: - Actions
  @IBAction private func searchButtonTapped(_ sender: UIButton) {
    searchController.isActive = true
    searchController.searchBar.becomeFirstResponder()
  }
  
  @objc private func currentWeatherTapped() {
    goToDetail(with: viewModel?.currentWeather)
  }
  
}

// MARK: - extension
extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
  
  func numberOfSections(in tableView: UITableView) -> Int {
    return ViewConstants.numberOfSections
  }
  
  func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    if searchController.isActive && section == .zero {
      return searchResults.count
    }
    return viewModel?.items.count ?? .zero
  }
  
  
  func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    
    let cell: CityWeatherCell = tableView.dequeueReusableCell(
      withIdentifier: ViewConstants.cellIdentifier,
      for: indexPath
    ) as! CityWeatherCell
    
    if searchController.isActive && indexPath.section == .zero {
      let result: CityResult = searchResults[indexPath.row]
      cell.cityLabel?.text = "\(result.name), \(result.country)"
      cell.tempLabel.text = ""
      cell.iconImageView.image = nil
    } else if let item: CityWeather = viewModel?.items[indexPath.row] {
      cell.cityLabel.text = item.location
      cell.tempLabel.text = item.temperature
      cell.iconImageView.image = UIImage(systemName: item.icon)
    }
    
    return cell
  }
  
  func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    
    if searchController.isActive && indexPath.section == .zero {
      let result: CityResult = searchResults[indexPath.row]
      searchController.isActive = false
      searchResults = []
      tableView.reloadData()
      viewModel?.addCity(from: result)
      return
    }
    
    if let city: CityWeather = viewModel?.items[indexPath.row] {
      tableView.deselectRow(at: indexPath, animated: true)
      goToDetail(with: city)
    }
  }
  
  func tableView(
    _ tableView: UITableView,
    commit editingStyle: UITableViewCell.EditingStyle,
    forRowAt indexPath: IndexPath
  ) {
    if editingStyle == .delete,
       searchController.isActive == false {
      viewModel?.removeCity(at: indexPath.row)
    }
  }
  
}

// MARK: - extension
extension HomeViewController: UISearchResultsUpdating {
  func updateSearchResults(for searchController: UISearchController) {
    guard let text: String = searchController.searchBar.text,
          text.count >= ViewConstants.typingCount else {
      searchResults = []
      citiesWeatherTableView.reloadData()
      return
    }
    viewModel?.search(city: text)
  }
}

