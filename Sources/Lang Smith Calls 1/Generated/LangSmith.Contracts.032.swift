public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes.Boxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchDelete: BatchDelete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.SandboxesBatchDeleteResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes/boxes/batch-delete"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Boxes.BatchDelete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var names: [String]?

        public init(names: [String]? = nil) {
            self.names = names
        }
    }
}
