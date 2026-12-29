public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesLinearSync: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var issueId: String?
        public var lastAttemptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastError: String?
        public var lastSyncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linearIssueId: String?
        public var state: LangSmith.IssuesLinearSync.State?
        public var url: String?

        public init(
            identifier: String? = nil,
            issueId: String? = nil,
            lastAttemptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil,
            lastSyncedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linearIssueId: String? = nil,
            state: LangSmith.IssuesLinearSync.State? = nil,
            url: String? = nil
        ) {
            self.identifier = identifier
            self.issueId = issueId
            self.lastAttemptedAt = lastAttemptedAt
            self.lastError = lastError
            self.lastSyncedAt = lastSyncedAt
            self.linearIssueId = linearIssueId
            self.state = state
            self.url = url
        }
    }
}

extension LangSmith.IssuesLinearSync.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "synced": .synced
            case "failed": .failed
            case "auth_required": .authRequired
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .synced: "synced"
        case .failed: "failed"
        case .authRequired: "auth_required"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension LangSmith.IssuesLinearSync {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case synced
        case failed
        case authRequired
        case paused
        case other(String)
    }
}
