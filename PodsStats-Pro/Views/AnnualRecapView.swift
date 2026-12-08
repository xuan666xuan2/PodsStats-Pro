import SwiftUI

struct AnnualRecapView: View {
    @EnvironmentObject var deviceService: DeviceService
    @State private var currentPage = 0
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // 年度回顾标题
                    VStack(spacing: 8) {
                        Text("2024")
                            .font(.system(size: 60))
                            .fontWeight(.bold)
                            .foregroundColor(.purple)
                        Text("你的耳机年度回顾")
                            .font(.title2)
                        Text("记录你与耳机的每一刻")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                    
                    // 总时长
                    RecapCard(
                        icon: "clock.fill",
                        title: "总使用时长",
                        value: String(format: "%.0f", deviceService.getTotalHours()),
                        unit: "小时",
                        color: .blue
                    )
                    
                    // 最常用设备
                    if let topDevice = deviceService.devices.max(by: { $0.totalHours < $1.totalHours }) {
                        RecapCard(
                            icon: "headphones",
                            title: "最常用的耳机",
                            value: topDevice.name,
                            unit: String(format: "%.0f 小时", topDevice.totalHours),
                            color: .purple
                        )
                    }
                    
                    // 使用天数
                    RecapCard(
                        icon: "calendar",
                        title: "使用天数",
                        value: "365",
                        unit: "天",
                        color: .green
                    )
                    
                    // 高峰时段
                    RecapCard(
                        icon: "sun.max.fill",
                        title: "高峰时段",
                        value: "晚上 8-10 点",
                        unit: "你最爱的听歌时间",
                        color: .orange
                    )
                    
                    // 月度趋势
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "chart.bar.fill")
                                .foregroundColor(.pink)
                            Text("月度使用趋势")
                                .font(.headline)
                        }
                        
                        HStack(alignment: .bottom, spacing: 4) {
                            ForEach(0..<12, id: \.self) { month in
                                let hours = Double.random(in: 20...80)
                                VStack(spacing: 2) {
                                    Rectangle()
                                        .fill(LinearGradient(
                                            colors: [.pink, .purple],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ))
                                        .frame(width: 20, height: CGFloat(hours))
                                        .cornerRadius(2)
                                    Text("\(month + 1)")
                                        .font(.system(size: 8))
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                    // 品牌分布
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "chart.pie.fill")
                                .foregroundColor(.teal)
                            Text("品牌偏好")
                                .font(.headline)
                        }
                        
                        ForEach(deviceService.getBrandDistribution(), id: \.0) { brand, percentage in
                            HStack {
                                Text(brand)
                                Spacer()
                                Text(String(format: "%.1f%%", percentage))
                                    .fontWeight(.medium)
                            }
                            .font(.subheadline)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                    // 分享按钮
                    Button(action: {
                        // 分享功能
                    }) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                            Text("分享我的年度回顾")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(LinearGradient(
                            colors: [.purple, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("年度回顾")
        }
    }
}

// 回顾卡片组件
struct RecapCard: View {
    let icon: String
    let title: String
    let value: String
    let unit: String
    let color: Color
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Image(systemName: icon)
                        .foregroundColor(color)
                    Text(title)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                Text(unit)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

#Preview {
    AnnualRecapView()
        .environmentObject(DeviceService.shared)
}
