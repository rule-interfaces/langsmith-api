public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Examples.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create() async throws(LangSmith.Failure) -> [LangSmith.ExampleValidationResult]
        }
    }
}

extension LangSmithContracts2.V1.Examples.Validate.Bulk: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Validate.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/examples/validate/bulk"
    }
}
