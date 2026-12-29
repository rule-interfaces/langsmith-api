public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revocation: Revocation.Interface, Sendable {
        public protocol Interface {
            func create(patId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse
            func delete(patId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/personal-access-tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "revocation"
    }
}

extension LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Revocation.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/orgs/current/personal-access-tokens"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "revocation"
    }
}
