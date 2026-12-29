public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptimizationJobs: OptimizationJobs.Interface, Sendable {
        public protocol Interface {
            var logs: LangSmithContracts3.V1.Repos.OptimizationJobs.Logs { get }
            func list(owner: String, repo: String) async throws(LangSmith.Failure) -> [LangSmith.PromptOptimizationJob]
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJob
            func get(owner: String, repo: String, jobId: String) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobWithLogs
            func update(
                owner: String,
                repo: String,
                jobId: String,
                _ request: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJob
            func delete(owner: String, repo: String, jobId: String) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
        HTTP.Body.json(LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs {
    public enum Request {}
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algorithm: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Algorithm
        public var config: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Config

        public init(algorithm: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Algorithm, config: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Config) {
            self.algorithm = algorithm
            self.config = config
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update.Status?
        public var result: LangSmith.PromptOptimizationResult?

        public init(status: LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update.Status? = nil, result: LangSmith.PromptOptimizationResult? = nil) {
            self.status = status
            self.result = result
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Algorithm {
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

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create.Config {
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

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promptim
        case demo
        case other(String)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case promptimConfig(LangSmith.PromptimConfig)
        indirect case demoConfig(LangSmith.DemoConfig)
        case other(JSON)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update.Status {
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

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case running
        case successful
        case failed
        case other(String)
    }
}
