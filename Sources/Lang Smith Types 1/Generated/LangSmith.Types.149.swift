public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesIssueFixVerification: Hashable, Sendable, JSON.Coded {
        public var attempt: Int64?
        public var baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentDeploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var previewDeploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var previewExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var reason: String?
        public var rootTraceIds: [String]?
        public var status: LangSmith.IssuesIssueFixVerification.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attempt: Int64? = nil,
            baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentDeploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            previewDeploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            previewExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            reason: String? = nil,
            rootTraceIds: [String]? = nil,
            status: LangSmith.IssuesIssueFixVerification.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attempt = attempt
            self.baselineExperimentId = baselineExperimentId
            self.datasetId = datasetId
            self.parentDeploymentId = parentDeploymentId
            self.previewDeploymentId = previewDeploymentId
            self.previewExperimentId = previewExperimentId
            self.reason = reason
            self.rootTraceIds = rootTraceIds
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.IssuesIssueFixVerification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_preview": .awaitingPreview
            case "verifying": .verifying
            case "passed": .passed
            case "failed": .failed
            case "inconclusive": .inconclusive
            case "timeout": .timeout
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingPreview: "awaiting_preview"
        case .verifying: "verifying"
        case .passed: "passed"
        case .failed: "failed"
        case .inconclusive: "inconclusive"
        case .timeout: "timeout"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension LangSmith.IssuesIssueFixVerification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingPreview
        case verifying
        case passed
        case failed
        case inconclusive
        case timeout
        case error
        case other(String)
    }
}
