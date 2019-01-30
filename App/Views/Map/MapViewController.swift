//
//  MapViewController.swift
//  Project
//
//  Created by Victor Catão on 10/01/19.
//  Copyright (c) 2019 Mobile2You. All rights reserved.
//

import UIKit
import GoogleMaps

class MapViewController: UIViewController {
    
    // MARK: - Variables
    private let viewModel = MapViewModel()
    var markers: [GMSMarker] = []
    var mapView: GMSMapView!
    
    convenience required init(pins:[MapItem], viewControllerTitle: String) {
        self.init()
        self.viewModel.pins = pins
        self.viewModel.viewControllerTitle = viewControllerTitle
    }
    
    // MARK: - View lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setup()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        setupMapBounds()
    }
    
    func setupMapBounds() {
        var bounds = GMSCoordinateBounds()
        for marker in markers {
            bounds = bounds.includingCoordinate(marker.position)
        }
        let update = GMSCameraUpdate.fit(bounds, withPadding: 60)
        mapView.animate(with: update)
    }
    
    // MARK: - Setups
    private func setup() {
        self.title = self.viewModel.viewControllerTitle
        let camera = GMSCameraPosition.camera(withLatitude: -23.442026, longitude: -46.441936, zoom: 16.0)
        mapView = GMSMapView.map(withFrame: CGRect.zero, camera: camera)
        view = mapView
        
        for pin in self.viewModel.pins {
            if let coords = pin.coordinates {
                let marker = GMSMarker()
                marker.position = coords
                marker.title = pin.title
                marker.map = mapView
                markers.append(marker)
            }
        }
        
    }
    
}

struct MapItem {
    var coordinates: CLLocationCoordinate2D?
    var title: String?
}
