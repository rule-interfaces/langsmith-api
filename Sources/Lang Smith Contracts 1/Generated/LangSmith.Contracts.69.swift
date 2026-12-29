public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Basic: Basic.Interface, Sendable {
        public protocol Interface {
            func update(_ request: LangSmithContracts1.V1.Orgs.Members.Basic.Request.Update) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Members.Basic: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Members.Basic.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/members/basic"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Members.Basic.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Members.Basic {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Members.Basic.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var fullName: String?

        public init(password: String? = nil, fullName: String? = nil) {
            self.password = password
            self.fullName = fullName
        }
    }
}
