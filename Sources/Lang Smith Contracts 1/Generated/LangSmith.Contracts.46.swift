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
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs.Current.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restriction: Restriction.Interface, Sendable {
        public protocol Interface {
            func replace(
                roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.Role
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Restriction: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/orgs/current/roles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "restriction"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Request.Replace.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Restriction {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var isRestricted: Bool

        public init(isRestricted: Bool) {
            self.isRestricted = isRestricted
        }
    }
}
