import SwiftUI

struct ContentView: View {
    @EnvironmentObject var deviceService: DeviceService
    @EnvironmentObject var membershipService: MembershipService
    
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }
            
            DeviceListView()
                .tabItem {
                    Label("设备", systemImage: "headphones")
                }
            
            StatisticsView()
                .tabItem {
                    Label("统计", systemImage: "chart.bar.fill")
                }
            
            AnnualRecapView()
                .tabItem {
                    Label("年度回顾", systemImage: "star.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("我的", systemImage: "person.fill")
                }
        }
        .tint(.purple)
    }
}

// 首页 - 仪表盘
struct DashboardView: View {
    @EnvironmentObject var deviceService: DeviceService
    @EnvironmentObject var membershipService: MembershipService
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // 会员状态卡片
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "crown.fill")
                                .foregroundColor(.yellow)
                            Text(membershipService.membershipLevel.rawValue)
                                .font(.headline)
                            Spacer()
                            Text("永久有效")
                                .font(.caption)
                                .foregroundColor(.green)
                        }
                        Text("所有功能已解锁")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(LinearGradient(
                        colors: [.purple.opacity(0.3), .blue.opacity(0.3)],
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    .cornerRadius(12)
                    
                    // 总览卡片
                    HStack(spacing: 12) {
                        StatCard(title: "总时长", value: String(format: "%.0f", deviceService.getTotalHours()), unit: "小时", color: .blue)
                        StatCard(title: "本周", value: String(format: "%.1f", deviceService.getWeeklyHours()), unit: "小时", color: .green)
                        StatCard(title: "设备", value: "\(deviceService.devices.count)", unit: "台", color: .orange)
                    }
                    
                    // 日均使用
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("日均使用")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(String(format: "%.1f 小时", deviceService.getDailyAverage()))
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        Spacer()
                        Image(systemName: "clock.fill")
                            .font(.largeTitle)
                            .foregroundColor(.purple)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // 今日使用趋势
                    VStack(alignment: .leading, spacing: 12) {
                        Text("本周使用趋势")
                            .font(.headline)
                        
                        HStack(alignment: .bottom, spacing: 8) {
                            ForEach(deviceService.getDailyUsage(), id: \.0) { day, hours in
                                VStack(spacing: 4) {
                                    Rectangle()
                                        .fill(LinearGradient(
                                            colors: [.purple, .blue],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ))
                                        .frame(width: 24, height: max(20, CGFloat(hours * 20)))
                                        .cornerRadius(4)
                                    Text(day)
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("PodsStats Pro")
        }
    }
}

// 统计卡片组件
struct StatCard: View {
    let title: String
    let value: String
    let unit: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            HStack(alignment: .bottom, spacing: 2) {
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
                Text(unit)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(color.opacity(0.15))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
        .environmentObject(DeviceService.shared)
        .environmentObject(MembershipService.shared)
}
