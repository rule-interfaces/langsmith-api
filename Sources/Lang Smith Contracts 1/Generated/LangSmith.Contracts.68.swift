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
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.OrganizationPGSchemaSlim]
            func delete(organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func claim(organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.Identity
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Pending: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Pending.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/pending"
    }
}

extension LangSmithContracts1.V1.Orgs.Pending.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/pending"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Pending.Claim: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/pending"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "claim"
    }
}
