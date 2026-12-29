public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeletion: Hashable, Sendable, JSON.Coded {
        public var status: LangSmith.OrganizationDeletion.Status
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastFailedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastError: String?

        public init(
            status: LangSmith.OrganizationDeletion.Status,
            requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastFailedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: String? = nil
        ) {
            self.status = status
            self.requestedAt = requestedAt
            self.lastFailedAt = lastFailedAt
            self.lastError = lastError
        }
    }
}

extension LangSmith.OrganizationDeletion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "RUNNING": .running
            case "RETRYING": .retrying
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .running: "RUNNING"
        case .retrying: "RETRYING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension LangSmith.OrganizationDeletion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case retrying
        case failed
        case other(String)
    }
}
