import Foundation
import Network
import SwiftUI

class ESP32Discovery: ObservableObject {
    @Published var foundDevices: [AvailableSensor] = []
    private var browser: NWBrowser?

    func startDiscovery() {
        let parameters = NWParameters()
        parameters.includePeerToPeer = true
        browser = NWBrowser(for: .bonjour(type: "_esp32._tcp", domain: nil), using: parameters)
        browser?.stateUpdateHandler = { _ in }
        browser?.browseResultsChangedHandler = { results, _ in
            let devices = results.compactMap { result -> AvailableSensor? in
                if case let NWEndpoint.service(name, _, _, _) = result.endpoint {
                    return AvailableSensor(name: name, serialNumber: "Desconhecido")
                }
                return nil
            }
            DispatchQueue.main.async {
                self.foundDevices = devices
            }
        }
        browser?.start(queue: .main)
    }

    func stopDiscovery() {
        browser?.cancel()
        browser = nil
    }
}
