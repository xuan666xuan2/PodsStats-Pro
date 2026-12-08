import Foundation
import Combine

// 会员等级
enum MembershipLevel: String, Codable {
    case free = "免费用户"
    case basic = "基础会员"
    case premium = "高级会员"
    case vip = "VIP 会员"
    case svip = "SVIP 会员"
    case lifetime = "永久会员"
    
    var features: [String] {
        switch self {
        case .free:
            return ["基本设备管理", "有限统计"]
        case .basic:
            return ["基本设备管理", "基础统计", "7天数据"]
        case .premium:
            return ["完整设备管理", "高级统计", "30天数据", "数据导出"]
        case .vip:
            return ["完整设备管理", "高级统计", "完整数据", "数据导出", "年度回顾"]
        case .svip:
            return ["完整设备管理", "高级统计", "完整数据", "数据导出", "年度回顾", "自定义主题"]
        case .lifetime:
            return ["所有功能已解锁", "永久有效", "优先支持", "Beta 功能"]
        }
    }
}

// 会员服务 - 全开模式
class MembershipService: ObservableObject {
    static let shared = MembershipService()
    
    @Published var membershipLevel: MembershipLevel = .lifetime
    @Published var isMember: Bool = true
    @Published var expiresAt: Date? = nil
    
    // 所有功能全开
    var canAccessAdvancedStats: Bool { true }
    var canExportData: Bool { true }
    var canAccessAnnualRecap: Bool { true }
    var canUseCustomThemes: Bool { true }
    var canAccessBetaFeatures: Bool { true }
    var canRemoveAds: Bool { true }
    var maxDevices: Int { 999 }
    var dataRetentionDays: Int { 9999 }
    
    private init() {
        checkMembershipStatus()
    }
    
    func checkMembershipStatus() {
        // 模拟会员状态检查 - 始终返回最高等级
        self.membershipLevel = .lifetime
        self.isMember = true
        self.expiresAt = nil // nil 表示永久
    }
    
    func refreshMembership() {
        checkMembershipStatus()
    }
}
