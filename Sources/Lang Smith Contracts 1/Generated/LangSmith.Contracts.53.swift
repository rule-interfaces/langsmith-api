public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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

extension LangSmithContracts1.V1.Orgs.Current.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalAccessTokens: PersonalAccessTokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.APIKeyGetResponse]
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/members/personal-access-tokens"
        HTTP.Query.form(LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.Request.ListQuery.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.workspaceIds = workspaceIds
        }
    }
}
