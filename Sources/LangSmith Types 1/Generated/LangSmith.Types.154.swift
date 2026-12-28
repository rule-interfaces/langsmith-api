public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesIssueValidationResult: Hashable, Sendable, JSON.Coded {
        public var activeRevisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var outcome: LangSmith.IssuesIssueValidationResult.Outcome?
        public var reason: String?
        public var rootTraceIds: [String]?

        public init(
            activeRevisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            outcome: LangSmith.IssuesIssueValidationResult.Outcome? = nil,
            reason: String? = nil,
            rootTraceIds: [String]? = nil
        ) {
            self.activeRevisionId = activeRevisionId
            self.baselineExperimentId = baselineExperimentId
            self.completedAt = completedAt
            self.datasetId = datasetId
            self.deploymentId = deploymentId
            self.outcome = outcome
            self.reason = reason
            self.rootTraceIds = rootTraceIds
        }
    }
}

extension LangSmith.IssuesIssueValidationResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reproduced": .reproduced
            case "not_reproduced": .notReproduced
            case "inconclusive": .inconclusive
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reproduced: "reproduced"
        case .notReproduced: "not_reproduced"
        case .inconclusive: "inconclusive"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension LangSmith.IssuesIssueValidationResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reproduced
        case notReproduced
        case inconclusive
        case error
        case other(String)
    }
}
