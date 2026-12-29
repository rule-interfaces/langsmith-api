public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1.Repos.OptimizationJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(owner: String, repo: String, jobId: String) async throws(LangSmith.Failure) -> [LangSmith.PromptOptimizationJobLog]
            func create(
                owner: String,
                repo: String,
                jobId: String,
                _ request: LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobLog
            func get(owner: String, repo: String, jobId: String, logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.PromptOptimizationJobLog
            func delete(owner: String, repo: String, jobId: String, logId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
        "logs"
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
        "logs"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
        "logs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        \.owner
        \.repo
        "optimization-jobs"
        \.jobId
        "logs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs {
    public enum Request {}
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var logType: LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create.LogType
        public var message: String
        public var data: JSON?

        public init(logType: LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create.LogType, message: String, data: JSON? = nil) {
            self.logType = logType
            self.message = message
            self.data = data
        }
    }
}

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create.LogType {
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

extension LangSmithContracts3.V1.Repos.OptimizationJobs.Logs.Request.Create {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case result
        case error
        case link
        case other(String)
    }
}
