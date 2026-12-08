import SwiftUI

struct DeviceListView: View {
    @EnvironmentObject var deviceService: DeviceService
    @State private var showingAddDevice = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(deviceService.devices) { device in
                    DeviceCard(device: device)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }
            }
            .listStyle(.plain)
            .navigationTitle("我的设备")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddDevice = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddDevice) {
                AddDeviceView()
            }
        }
    }
}

// 设备卡片
struct DeviceCard: View {
    let device: HeadphoneDevice
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                // 耳机图标
                ZStack {
                    Circle()
                        .fill(Color(hex: device.color)?.opacity(0.2) ?? Color.purple.opacity(0.2))
                        .frame(width: 50, height: 50)
                    Text(device.emoji)
                        .font(.title2)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(device.name)
                        .font(.headline)
                    Text(device.brand)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // 电量显示
                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: batteryIcon(for: device.battery))
                            .foregroundColor(batteryColor(for: device.battery))
                        Text("\(device.battery)%")
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    Text(String(format: "%.0f 小时", device.totalHours))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // 进度条
            ProgressView(value: Double(device.battery), total: 100)
                .tint(batteryColor(for: device.battery))
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
    
    func batteryIcon(for level: Int) -> String {
        switch level {
        case 0...20: return "battery.0"
        case 21...40: return "battery.25"
        case 41...60: return "battery.50"
        case 61...80: return "battery.75"
        default: return "battery.100"
        }
    }
    
    func batteryColor(for level: Int) -> Color {
        switch level {
        case 0...20: return .red
        case 21...40: return .orange
        case 41...60: return .yellow
        default: return .green
        }
    }
}

// 添加设备视图
struct AddDeviceView: View {
    @EnvironmentObject var deviceService: DeviceService
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var brand = "Apple"
    @State private var emoji = "🎧"
    @State private var battery = 100
    @State private var totalHours = 0.0
    @State private var color = "#667eea"
    
    let brands = ["Apple", "Sony", "Bose", "Samsung", "OPPO", "vivo", "小米", "Razer", "Sennheiser", "Shokz", "其他"]
    let emojis = ["🎧", "🎵", "🎶", "🎼", "🎤"]
    
    var body: some View {
        NavigationView {
            Form {
                Section("基本信息") {
                    TextField("设备名称", text: $name)
                    
                    Picker("品牌", selection: $brand) {
                        ForEach(brands, id: \.self) { brand in
                            Text(brand).tag(brand)
                        }
                    }
                    
                    Picker("图标", selection: $emoji) {
                        ForEach(emojis, id: \.self) { emoji in
                            Text(emoji).tag(emoji)
                        }
                    }
                }
                
                Section("状态") {
                    HStack {
                        Text("电量")
                        Slider(value: Double($battery.wrappedValue), in: 0...100, step: 1)
                        Text("\(battery)%")
                    }
                    
                    HStack {
                        Text("累计使用")
                        TextField("小时", value: $totalHours, format: .number)
                            .keyboardType(.decimalPad)
                        Text("小时")
                    }
                }
                
                Section("主题色") {
                    ColorPicker("选择颜色", selection: Binding(
                        get: { Color(hex: color) ?? .purple },
                        set: { color = $0.toHex() ?? "#667eea" }
                    ))
                }
            }
            .navigationTitle("添加设备")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("添加") {
                        let device = HeadphoneDevice(
                            name: name.isEmpty ? "新设备" : name,
                            brand: brand,
                            emoji: emoji,
                            battery: battery,
                            totalHours: totalHours,
                            color: color
                        )
                        deviceService.addDevice(device)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

// Color 扩展
extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        
        let r = Double((rgb & 0xFF0000) >> 16) / 255.0
        let g = Double((rgb & 0x00FF00) >> 8) / 255.0
        let b = Double(rgb & 0x0000FF) / 255.0
        
        self.init(red: r, green: g, blue: b)
    }
    
    func toHex() -> String? {
        let components = UIColor(self).cgColor.components
        let r = components?[0] ?? 0
        let g = components?[1] ?? 0
        let b = components?[2] ?? 0
        
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }
}

#Preview {
    DeviceListView()
        .environmentObject(DeviceService.shared)
}
