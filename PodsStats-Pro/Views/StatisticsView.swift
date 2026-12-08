import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject var deviceService: DeviceService
    
    @State private var selectedPeriod = "周"
    let periods = ["周", "月", "年"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // 时间段选择
                    Picker("时间段", selection: $selectedPeriod) {
                        ForEach(periods, id: \.self) { period in
                            Text(period).tag(period)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    
                    // 总览统计
                    VStack(spacing: 16) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("总使用时长")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text(String(format: "%.1f", deviceService.getTotalHours()))
                                    .font(.system(size: 40))
                                    .fontWeight(.bold)
                                Text("小时")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "clock.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.purple)
                        }
                    }
                    .padding()
                    .background(LinearGradient(
                        colors: [.purple.opacity(0.1), .blue.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // 设备使用占比
                    VStack(alignment: .leading, spacing: 12) {
                        Text("设备使用占比")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(deviceService.getDeviceUsagePercentages(), id: \.0.id) { device, percentage in
                            HStack {
                                Text(device.emoji)
                                Text(device.name)
                                    .font(.subheadline)
                                Spacer()
                                Text(String(format: "%.1f%%", percentage))
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                            .padding(.horizontal)
                            
                            ProgressView(value: percentage, total: 100)
                                .tint(Color(hex: device.color) ?? .purple)
                                .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // 品牌分布
                    VStack(alignment: .leading, spacing: 12) {
                        Text("品牌分布")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(deviceService.getBrandDistribution(), id: \.0) { brand, percentage in
                            HStack {
                                Text(brand)
                                    .font(.subheadline)
                                Spacer()
                                Text(String(format: "%.1f%%", percentage))
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                            .padding(.horizontal)
                            
                            ProgressView(value: percentage, total: 100)
                                .tint(.blue)
                                .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // 每日使用趋势
                    VStack(alignment: .leading, spacing: 12) {
                        Text("每日使用趋势")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        HStack(alignment: .bottom, spacing: 8) {
                            ForEach(deviceService.getDailyUsage(), id: \.0) { day, hours in
                                VStack(spacing: 4) {
                                    Text(String(format: "%.1f", hours))
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                    Rectangle()
                                        .fill(LinearGradient(
                                            colors: [.purple, .blue],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ))
                                        .frame(width: 28, height: max(20, CGFloat(hours * 15)))
                                        .cornerRadius(4)
                                    Text(day)
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                    }
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("统计")
        }
    }
}

#Preview {
    StatisticsView()
        .environmentObject(DeviceService.shared)
}
