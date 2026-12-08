import Foundation

// 耳机设备模型
struct HeadphoneDevice: Identifiable, Codable {
    let id: UUID
    var name: String
    var brand: String
    var emoji: String
    var battery: Int
    var totalHours: Double
    var color: String
    var purchaseDate: Date
    var lastUsedDate: Date
    
    init(id: UUID = UUID(), name: String, brand: String, emoji: String = "🎧", 
         battery: Int, totalHours: Double, color: String, 
         purchaseDate: Date = Date(), lastUsedDate: Date = Date()) {
        self.id = id
        self.name = name
        self.brand = brand
        self.emoji = emoji
        self.battery = battery
        self.totalHours = totalHours
        self.color = color
        self.purchaseDate = purchaseDate
        self.lastUsedDate = lastUsedDate
    }
}

// 使用记录模型
struct UsageRecord: Identifiable, Codable {
    let id: UUID
    var deviceId: UUID
    var date: Date
    var duration: Double // 小时
    
    init(id: UUID = UUID(), deviceId: UUID, date: Date, duration: Double) {
        self.id = id
        self.deviceId = deviceId
        self.date = date
        self.duration = duration
    }
}

// 年度统计模型
struct AnnualStats: Codable {
    var totalHours: Double
    var mostUsedDeviceId: UUID?
    var usageDays: Int
    var peakHours: String
    var monthlyUsage: [Double]
    var brandDistribution: [String: Double]
    
    init(totalHours: Double = 0, mostUsedDeviceId: UUID? = nil, 
         usageDays: Int = 0, peakHours: String = "", 
         monthlyUsage: [Double] = Array(repeating: 0, count: 12),
         brandDistribution: [String: Double] = [:]) {
        self.totalHours = totalHours
        self.mostUsedDeviceId = mostUsedDeviceId
        self.usageDays = usageDays
        self.peakHours = peakHours
        self.monthlyUsage = monthlyUsage
        self.brandDistribution = brandDistribution
    }
}

// 示例数据
extension HeadphoneDevice {
    static let sampleDevices: [HeadphoneDevice] = [
        HeadphoneDevice(name: "AirPods Pro 2", brand: "Apple", battery: 85, 
                       totalHours: 156, color: "#667eea"),
        HeadphoneDevice(name: "AirPods Max", brand: "Apple", battery: 62, 
                       totalHours: 48, color: "#764ba2"),
        HeadphoneDevice(name: "WH-1000XM5", brand: "Sony", battery: 94, 
                       totalHours: 32, color: "#f093fb"),
        HeadphoneDevice(name: "Bose QC45", brand: "Bose", battery: 78, 
                       totalHours: 15, color: "#4facfe"),
        HeadphoneDevice(name: "Galaxy Buds2 Pro", brand: "Samsung", battery: 45, 
                       totalHours: 5, color: "#43e97b")
    ]
}
