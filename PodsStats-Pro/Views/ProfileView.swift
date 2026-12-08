import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var membershipService: MembershipService
    @EnvironmentObject var deviceService: DeviceService
    
    var body: some View {
        NavigationView {
            List {
                // 会员信息
                Section {
                    VStack(spacing: 12) {
                        HStack {
                            Image(systemName: "crown.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.yellow)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(membershipService.membershipLevel.rawValue)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                if let expiresAt = membershipService.expiresAt {
                                    Text("有效期至 \(expiresAt.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                } else {
                                    Text("永久有效")
                                        .font(.caption)
                                        .foregroundColor(.green)
                                }
                            }
                            Spacer()
                        }
                        
                        Divider()
                        
                        HStack {
                            Label("所有功能已解锁", systemImage: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.caption)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                // 数据统计
                Section(header: Text("数据统计")) {
                    ProfileStatRow(icon: "headphones", title: "设备数量", value: "\(deviceService.devices.count) 台")
                    ProfileStatRow(icon: "clock", title: "总使用时长", value: String(format: "%.0f 小时", deviceService.getTotalHours()))
                    ProfileStatRow(icon: "calendar", title: "使用天数", value: "365 天")
                }
                
                // 会员特权
                Section(header: Text("会员特权")) {
                    ForEach(membershipService.membershipLevel.features, id: \.self) { feature in
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text(feature)
                        }
                    }
                }
                
                // 功能菜单
                Section(header: Text("功能")) {
                    NavigationLink(destination: Text("数据导出")) {
                        Label("数据导出", systemImage: "square.and.arrow.up")
                    }
                    
                    NavigationLink(destination: Text("分享海报")) {
                        Label("分享海报", systemImage: "photo")
                    }
                    
                    NavigationLink(destination: Text("价格查询")) {
                        Label("耳机价格查询", systemImage: "tag")
                    }
                    
                    NavigationLink(destination: Text("主题设置")) {
                        Label("主题设置", systemImage: "paintbrush")
                    }
                }
                
                // 其他
                Section {
                    NavigationLink(destination: Text("关于")) {
                        Label("关于", systemImage: "info.circle")
                    }
                    
                    NavigationLink(destination: Text("帮助与反馈")) {
                        Label("帮助与反馈", systemImage: "questionmark.circle")
                    }
                }
            }
            .navigationTitle("我的")
        }
    }
}

// 统计行组件
struct ProfileStatRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.purple)
                .frame(width: 24)
            Text(title)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(MembershipService.shared)
        .environmentObject(DeviceService.shared)
}
