public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptOptimizationJobLog: Hashable, Sendable, JSON.Coded {
        public var logType: LangSmith.PromptOptimizationJobLog.LogType
        public var message: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: JSON?

        public init(
            logType: LangSmith.PromptOptimizationJobLog.LogType,
            message: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: JSON? = nil
        ) {
            self.logType = logType
            self.message = message
            self.id = id
            self.jobId = jobId
            self.createdAt = createdAt
            self.data = data
        }
    }
}

extension LangSmith.PromptOptimizationJobLog.LogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "result": .result
            case "error": .error
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .result: "result"
        case .error: "error"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension LangSmith.PromptOptimizationJobLog {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case result
        case error
        case link
        case other(String)
    }
}
