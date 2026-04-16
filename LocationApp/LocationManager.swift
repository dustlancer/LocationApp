//
//  LocationManager.swift
//  LocationApp
//
//  Created by admin on 11.04.2026.
//
import Foundation
import CoreLocation
internal import Combine

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    
    private var manager: CLLocationManager!
    
    enum PermissionState {
        case notDetermined
        case granted
        case denied
        case restricted
    }
    
    @Published var permissionState: PermissionState = .notDetermined
    @Published var userLocation: String = "Определяется..."
    
    override init() {
        super.init()
        manager = CLLocationManager()
        manager.delegate = self
        checkCurrentStatus()
    }
    
    private func checkCurrentStatus() {
        switch manager.authorizationStatus {
        case .notDetermined:
            permissionState = .notDetermined
        case .authorizedAlways, .authorizedWhenInUse:
            permissionState = .granted
            manager.requestLocation()
        case .denied:
            permissionState = .denied
        case .restricted:
            permissionState = .restricted
        @unknown default:
            permissionState = .denied
        }
    }
    
    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        checkCurrentStatus()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        let lat = location.coordinate.latitude
        let lon = location.coordinate.longitude
        userLocation = "Широта: \(lat)\nДолгота: \(lon)"
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        userLocation = "Ошибка получения локации"
    }
}
