//
//  DetailViewController.swift
//  Clima
//
//  Created by Julieta Fernandez Irujo on 18/11/2025.
//

import UIKit
import MapKit

final class DetailViewController: UIViewController {
  
  // MARK: - Properties
  var viewModel: DetailViewModelProtocol?
  
  @IBOutlet weak var cityNameLabel: UILabel!
  @IBOutlet weak var temperatureLabel: UILabel!
  @IBOutlet weak var iconImageView: UIImageView!
  @IBOutlet weak var descriptionLabel: UILabel!
  @IBOutlet weak var fullDescriptionLabel: UILabel!
  @IBOutlet weak var sunriseLabel: UILabel!
  @IBOutlet weak var sunsetLabel: UILabel!
  @IBOutlet weak var sunsetImageView: UIImageView!
  @IBOutlet weak var sunriseImageView: UIImageView!
  
  @IBOutlet weak var humidityLabel: UILabel!
  @IBOutlet weak var humidityValueLabel: UILabel!
  @IBOutlet weak var mapView: MKMapView!
  
  @IBOutlet weak var visibilityLabel: UILabel!
  @IBOutlet weak var visibilityValueLabel: UILabel!
  @IBOutlet weak var collectionView: UICollectionView!
  
  // MARK: - init
  override func viewDidLoad() {
    super.viewDidLoad()
    mapView.delegate = self
    setUpNavigationBar()
    setUpHeader()
    setUpSunriseAndSunset()
    setUpMoreDetails()
    setUpMap()
    collectionView.dataSource = self
    collectionView.delegate = self
    setUpForecastCollection()
    loadForecast()
    mapView.layer.cornerRadius = ViewConstants.cornerRadius12
  }
  
  // MARK: - Methods
  private func setUpNavigationBar() {
    title = ViewConstants.title
  }
  
  private func setUpHeader() {
    guard let viewModel: DetailViewModelProtocol = viewModel else { return }
    cityNameLabel.text = viewModel.weather.location
    cityNameLabel.font = UIFont.systemFont(
      ofSize: ViewConstants.cityFontSize,
      weight: .semibold
    )
    temperatureLabel.text = viewModel.weather.temperature
    descriptionLabel.text = viewModel.weather.main
    iconImageView.image = UIImage(systemName: viewModel.weather.icon)
    fullDescriptionLabel.text = viewModel.weather.description.capitalized
    fullDescriptionLabel.textAlignment = .center
  }

  private func setUpSunriseAndSunset() {
    guard let viewModel: DetailViewModelProtocol = viewModel else { return }
    sunriseLabel.text =  String(format: ViewConstants.sunriseLebel, viewModel.weather.sunrise)
    sunsetLabel.text = String(format: ViewConstants.sunsetLabel, viewModel.weather.sunset)
    sunriseImageView.image = UIImage(systemName: ViewConstants.sunriseImageView)
    sunsetImageView.image  = UIImage(systemName: ViewConstants.sunsetImageView)
  }

  private func setUpMoreDetails() {
    humidityLabel.text = ViewConstants.humidityLabel
    humidityValueLabel.text = viewModel?.weather.humidity
    visibilityLabel.text = ViewConstants.visibilityLabel
    visibilityValueLabel.text = String(format: ViewConstants.visibilityKm, "\(viewModel?.weather.visibility ?? .zero)")
  }
  
  private func setUpMap() {
    guard let lat: Double = viewModel?.weather.lat,
          let lon: Double = viewModel?.weather.lon else { return }
    
    let coordinate: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: lat, longitude: lon)

    let region: MKCoordinateRegion = MKCoordinateRegion(
      center: coordinate,
      latitudinalMeters: ViewConstants.latitudinalMeters,
      longitudinalMeters: ViewConstants.longitudinalMeters
    )

    mapView.setRegion(region, animated: false)
    let annotation: WeatherAnnotation = WeatherAnnotation(
      coordinate: coordinate,
      iconName: viewModel?.weather.icon ?? ViewConstants.defaulIcon
    )
    mapView.addAnnotation(annotation)
  }
  
  private func setUpForecastCollection() {
    let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
    layout.scrollDirection = .horizontal
    layout.itemSize = CGSize(width: ViewConstants.collectionWidth, height: ViewConstants.collectionHeight)
  
    
    collectionView.collectionViewLayout = layout
    collectionView.alwaysBounceHorizontal = true
  
  }
  
  private func loadForecast() {
    viewModel?.loadForecast { [weak self] in
      DispatchQueue.main.async {
        self?.collectionView.reloadData()
      }
    }
  }
  
}

extension DetailViewController: MKMapViewDelegate {
  
  func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
    guard let weatherAnnotation: WeatherAnnotation = annotation as? WeatherAnnotation else {
      return nil
    }
    var view: MKAnnotationView? = mapView.dequeueReusableAnnotationView(withIdentifier: ViewConstants.id)
    if view == nil {
      view = MKAnnotationView(annotation: annotation, reuseIdentifier: ViewConstants.id)
      view?.canShowCallout = true
    } else {
      view?.annotation = annotation
    }
    view?.canShowCallout = false
    let config: UIImage.SymbolConfiguration = UIImage.SymbolConfiguration(pointSize: ViewConstants.mapAnnotationSize, weight: .medium)
    let image: UIImage? = UIImage(systemName: weatherAnnotation.iconName, withConfiguration: config)
    
    
    view?.image = image
    
    return view
  }
}

extension DetailViewController: UICollectionViewDataSource, UICollectionViewDelegate {
  
  func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
    return viewModel?.forecast.count ?? .zero
  }
  
  func collectionView(
    _ collectionView: UICollectionView,
    cellForItemAt indexPath: IndexPath
  ) -> UICollectionViewCell {

    let cell: ForecastCell = collectionView.dequeueReusableCell(
      withReuseIdentifier: ViewConstants.forecastCellIdentifier,
      for: indexPath
    ) as! ForecastCell
    
    if let day: Forecast = viewModel?.forecast[indexPath.row] {
      cell.configure(with: day)
    }
    
    return cell
  }
}
