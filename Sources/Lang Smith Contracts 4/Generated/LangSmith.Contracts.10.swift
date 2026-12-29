public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.Datasets.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesDeletedResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Delete: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/datasets/examples/delete"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Delete {
    public enum RequestValues {}
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Delete.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var exampleIds: [String]
        public var hardDelete: Bool

        public init(exampleIds: [String], hardDelete: Bool) {
            self.exampleIds = exampleIds
            self.hardDelete = hardDelete
        }
    }
}
