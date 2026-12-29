public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Login: Login.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.BasicAuthResponse
        }
    }
}

extension LangSmithContracts3.V1.Login: HTTP.Interface {}

extension LangSmithContracts3.V1.Login.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/login"
    }
}
