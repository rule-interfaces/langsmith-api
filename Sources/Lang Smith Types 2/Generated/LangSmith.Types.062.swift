public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptOptimizationJobWithLogs: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.PromptOptimizationJobWithLogs.Status
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var algorithm: LangSmith.PromptOptimizationJobWithLogs.Algorithm
        public var config: LangSmith.PromptOptimizationJobWithLogs.Config
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var logs: [LangSmith.PromptOptimizationJobLog]
        public var results: [LangSmith.PromptOptimizationResult]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            repoId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: LangSmith.PromptOptimizationJobWithLogs.Status,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            algorithm: LangSmith.PromptOptimizationJobWithLogs.Algorithm,
            config: LangSmith.PromptOptimizationJobWithLogs.Config,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            logs: [LangSmith.PromptOptimizationJobLog],
            results: [LangSmith.PromptOptimizationResult]? = nil
        ) {
            self.id = id
            self.repoId = repoId
            self.status = status
            self.tenantId = tenantId
            self.algorithm = algorithm
            self.config = config
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.logs = logs
            self.results = results
        }
    }
}

extension LangSmith.PromptOptimizationJobWithLogs.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "running": .running
            case "successful": .successful
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .running: "running"
        case .successful: "successful"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension LangSmith.PromptOptimizationJobWithLogs.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promptim": .promptim
            case "demo": .demo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promptim: "promptim"
        case .demo: "demo"
        case .other(let value): value
        }
    }
}

extension LangSmith.PromptOptimizationJobWithLogs.Config {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && LangSmith.has(json, ["message_index", "task_description", "dataset_name", "evaluators", "num_epochs", "auto_commit"]) {
                    return .promptimConfig(try LangSmith.PromptimConfig.coder.parse(json: json))
                }
                if json.isObject && LangSmith.has(json, ["message_index", "metaprompt", "examples"]) { return .demoConfig(try LangSmith.DemoConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .promptimConfig(let value): try LangSmith.PromptimConfig.coder.json(value)
                case .demoConfig(let value): try LangSmith.DemoConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.PromptOptimizationJobWithLogs {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case running
        case successful
        case failed
        case other(String)
    }
}

extension LangSmith.PromptOptimizationJobWithLogs {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promptim
        case demo
        case other(String)
    }
}

extension LangSmith.PromptOptimizationJobWithLogs {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case promptimConfig(LangSmith.PromptimConfig)
        indirect case demoConfig(LangSmith.DemoConfig)
        case other(JSON)
    }
}
