import Foundation
import Combine

// 设备数据服务
class DeviceService: ObservableObject {
    static let shared = DeviceService()
    
    @Published var devices: [HeadphoneDevice] = []
    @Published var usageRecords: [UsageRecord] = []
    
    private init() {
        loadSampleData()
    }
    
    func loadSampleData() {
        devices = HeadphoneDevice.sampleDevices
        
        // 生成示例使用记录
        var records: [UsageRecord] = []
        for device in devices {
            for i in 0..<30 {
                let date = Calendar.current.date(byAdding: .day, value: -i, to: Date())!
                let duration = Double.random(in: 0.5...4.0)
                records.append(UsageRecord(deviceId: device.id, date: date, duration: duration))
            }
        }
        usageRecords = records
    }
    
    // 获取总使用时长
    func getTotalHours() -> Double {
        devices.reduce(0) { $0 + $1.totalHours }
    }
    
    // 获取本周使用时长
    func getWeeklyHours() -> Double {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        
        return usageRecords
            .filter { $0.date >= startOfWeek }
            .reduce(0) { $0 + $1.duration }
    }
    
    // 获取日均使用
    func getDailyAverage() -> Double {
        let total = getTotalHours()
        let days = max(1, devices.map { Calendar.current.dateComponents([.day], from: $0.purchaseDate, to: Date()).day ?? 1 }.max() ?? 1)
        return total / Double(days)
    }
    
    // 获取每日使用数据（用于图表）
    func getDailyUsage() -> [(String, Double)] {
        let days = ["周一", "周二", "周三", "周四", "周五", "周六", "周日"]
        let calendar = Calendar.current
        
        return days.enumerated().map { index, name in
            let date = calendar.date(byAdding: .day, value: index - 6, to: Date())!
            let dayRecords = usageRecords.filter {
                calendar.isDate($0.date, inSameDayAs: date)
            }
            let total = dayRecords.reduce(0) { $0 + $1.duration }
            return (name, total)
        }
    }
    
    // 获取设备使用占比
    func getDeviceUsagePercentages() -> [(HeadphoneDevice, Double)] {
        let total = getTotalHours()
        return devices.map { device in
            let percentage = (device.totalHours / total) * 100
            return (device, percentage)
        }.sorted { $0.1 > $1.1 }
    }
    
    // 获取品牌分布
    func getBrandDistribution() -> [(String, Double)] {
        var brandHours: [String: Double] = [:]
        for device in devices {
            brandHours[device.brand] = (brandHours[device.brand] ?? 0) + device.totalHours
        }
        
        let total = getTotalHours()
        return brandHours.map { brand, hours in
            (brand, (hours / total) * 100)
        }.sorted { $0.1 > $1.1 }
    }
    
    // 添加设备
    func addDevice(_ device: HeadphoneDevice) {
        devices.append(device)
    }
    
    // 删除设备
    func removeDevice(_ device: HeadphoneDevice) {
        devices.removeAll { $0.id == device.id }
        usageRecords.removeAll { $0.deviceId == device.id }
    }
    
    // 更新电量
    func updateBattery(deviceId: UUID, battery: Int) {
        if let index = devices.firstIndex(where: { $0.id == deviceId }) {
            devices[index].battery = battery
        }
    }
}
