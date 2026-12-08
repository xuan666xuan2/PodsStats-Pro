import SwiftUI

@main
struct PodsStatsProApp: App {
    @StateObject private var deviceService = DeviceService.shared
    @StateObject private var membershipService = MembershipService.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(deviceService)
                .environmentObject(membershipService)
        }
    }
}
