public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Likes: Likes.Interface, Sendable {
        public protocol Interface {
            func create(owner: String, repo: String, _ request: LangSmithContracts3.V1.Likes.Request.Create) async throws(LangSmith.Failure) -> LangSmith.LikeRepoResponse
        }
    }
}

extension LangSmithContracts3.V1.Likes: HTTP.Interface {}

extension LangSmithContracts3.V1.Likes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/likes"
        \.owner
        \.repo
        HTTP.Body.json(LangSmithContracts3.V1.Likes.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.Likes {
    public enum Request {}
}

extension LangSmithContracts3.V1.Likes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var like: Bool

        public init(like: Bool) {
            self.like = like
        }
    }
}
