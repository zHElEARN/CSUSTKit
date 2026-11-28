extension ChaoxingHelper {
    /// 作业状态
    public enum AssignmentStatus: BaseModel {
        /// 未提交
        case unsubmitted
        /// 待批阅
        case pendingReview
        /// 已完成
        case completed
        /// 待互评
        case pendingPeerReview
        /// 已互评
        case peerReviewed
        /// 学习通返回的其他状态
        case custom(String)

        private static let knownStatuses: [Self] = [
            .unsubmitted, .pendingReview, .completed, .pendingPeerReview, .peerReviewed,
        ]

        private static let actionRequiredStatuses: Set<Self> = [
            .unsubmitted, .pendingPeerReview,
        ]

        /// 学习通的状态文本
        public var text: String {
            switch self {
            case .unsubmitted: "未提交"
            case .pendingReview: "待批阅"
            case .completed: "已完成"
            case .pendingPeerReview: "待互评"
            case .peerReviewed: "已互评"
            case .custom(let statusText): statusText
            }
        }

        internal var requiresAction: Bool {
            Self.actionRequiredStatuses.contains(self)
        }

        internal init(text: String) {
            self = Self.knownStatuses.first { $0.text == text } ?? .custom(text)
        }
    }
}
