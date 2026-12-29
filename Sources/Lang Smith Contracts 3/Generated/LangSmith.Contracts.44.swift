public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptimizeJob: OptimizeJob.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.OptimizePromptResponse
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizeJob: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.OptimizeJob.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos/optimize-job"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizeJob {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var algorithm: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Algorithm
        public var config: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Config
        public var promptName: String

        public init(
            algorithm: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Algorithm,
            config: LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Config,
            promptName: String
        ) {
            self.algorithm = algorithm
            self.config = config
            self.promptName = promptName
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Algorithm {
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

extension LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction.Config {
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

extension LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promptim
        case demo
        case other(String)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizeJob.RequestValues.CallAsFunction {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case promptimConfig(LangSmith.PromptimConfig)
        indirect case demoConfig(LangSmith.DemoConfig)
        case other(JSON)
    }
}
