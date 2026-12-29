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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func list(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.Feedback]
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "datasets/feedback"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var run: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var key: [String]?
        public var session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var source: [LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Source]?
        public var limit: Int64?
        public var offset: Int64?
        public var user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var hasComment: Bool?
        public var hasScore: Bool?
        public var level: LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Level?

        public init(
            run: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            key: [String]? = nil,
            session: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            source: [LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Source]? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            user: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            hasComment: Bool? = nil,
            hasScore: Bool? = nil,
            level: LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Level? = nil
        ) {
            self.run = run
            self.key = key
            self.session = session
            self.source = source
            self.limit = limit
            self.offset = offset
            self.user = user
            self.hasComment = hasComment
            self.hasScore = hasScore
            self.level = level
        }
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case api
        case model
        case app
        case autoEval = "auto_eval"
    }
}

extension LangSmithContracts2.V1.Public.Datasets.Feedback.Request.ListQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case run
        case session
    }
}
