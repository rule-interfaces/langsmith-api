public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Runs.Batch.Request.Create) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts2.V1.Runs.Batch: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/batch"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Batch.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Batch {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var patch: [LangSmith.RunsRun]?
        public var post: [LangSmith.RunsRun]?

        public init(patch: [LangSmith.RunsRun]? = nil, post: [LangSmith.RunsRun]? = nil) {
            self.patch = patch
            self.post = post
        }
    }
}
