public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            var bulk: LangSmithContracts2.V1.Examples.Validate.Bulk { get }
            func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.ExampleValidationResult
        }
    }
}

extension LangSmithContracts2.V1.Examples.Validate: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/examples/validate"
    }
}
