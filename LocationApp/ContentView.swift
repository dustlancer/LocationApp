//
//  ContentView.swift
//  LocationApp
//
//  Created by admin on 11.04.2026.
//
import SwiftUI

struct ContentView: View {
    @StateObject private var locationManager = LocationManager()
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Мои Координаты")
                .font(.largeTitle)
                .bold()
            
            // Переключатель состояний
            switch locationManager.permissionState {
            case .notDetermined:
                // Состояние: диалог еще не показывался
                notDeterminedView
                
            case .granted:
                // Состояние: доступ разрешен
                grantedView
                
            case .denied, .restricted:
                // Состояние: доступ запрещен или отозван в настройках
                deniedView
            }
        }
        .padding()
    }
    
    // MARK: - Вьюхи для состояний
    
    private var notDeterminedView: some View {
        VStack {
            Text("Приложению нужен доступ к геолокации.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Button("Запросить доступ") {
                locationManager.requestPermission()
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    private var grantedView: some View {
        VStack {
            Image(systemName: "location.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.green)
            
            Text(locationManager.userLocation)
                .font(.title3)
                .multilineTextAlignment(.center)
        }
    }
    
    private var deniedView: some View {
        VStack {
            Image(systemName: "location.slash.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.red)
            
            Text("Доступ к геолокации запрещен.")
                .foregroundColor(.red)
            
            Text("Вы можете изменить это в настройках устройства.")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Кнопка для перехода в системные настройки (Fallback UI)
            Button("Открыть Настройки") {
                openAppSettings()
            }
            .buttonStyle(.bordered)
        }
    }
    
    // MARK: - Методы
    
    private func openAppSettings() {
        // Стандартный способ открыть настройки своего приложения из кода
        if let url = URL(string: UIApplication.openSettingsURLString) {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }
}
