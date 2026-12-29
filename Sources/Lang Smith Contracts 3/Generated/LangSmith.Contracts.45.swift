public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owners: Owners.Interface, Sendable {
        public protocol Interface {
            func get(owner: String, repo: String) async throws(LangSmith.Failure) -> LangSmith.ListRepoOwnersResponse
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.Owners.Request.Create) async throws(LangSmith.Failure) -> LangSmith.RepoOwner
            func delete(owner: String, repo: String, _ request: LangSmithContracts3.V1.Repos.Owners.Request.Delete) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Repos.Owners: HTTP.Interface {}

extension LangSmithContracts3.V1.Repos.Owners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/repos"
        \.owner
        \.repo
        "owners"
    }
}

extension LangSmithContracts3.V1.Repos.Owners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/repos"
        \.owner
        \.repo
        "owners"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Owners.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Repos.Owners.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/repos"
        \.owner
        \.repo
        "owners"
        HTTP.Body.json(LangSmithContracts3.V1.Repos.Owners.Request.Delete.self)
    }
}

extension LangSmithContracts3.V1.Repos.Owners {
    public enum Request {}
}

extension LangSmithContracts3.V1.Repos.Owners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension LangSmithContracts3.V1.Repos.Owners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.identityId = identityId
        }
    }
}
