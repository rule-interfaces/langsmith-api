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

extension LangSmithContracts3.V1.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Like: Like.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(owner: String, repo: String, parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
            func delete(owner: String, repo: String, parentCommentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Comments.Like: HTTP.Interface {}

extension LangSmithContracts3.V1.Comments.Like.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "like"
    }
}

extension LangSmithContracts3.V1.Comments.Like.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/comments"
        \.owner
        \.repo
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "like"
    }
}
