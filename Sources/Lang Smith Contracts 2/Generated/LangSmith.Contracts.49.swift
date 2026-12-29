public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func get(shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Public.Run.Request.GetShareTokenQuery) async throws(LangSmith.Failure) -> LangSmith.RunPublic
            func get(
                shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Public.Run.Request.GetShareTokenIdQuery
            ) async throws(LangSmith.Failure) -> LangSmith.RunPublic
        }
    }
}

extension LangSmithContracts2.V1.Public.Run: HTTP.Interface {}

extension LangSmithContracts2.V1.Public.Run.GetShareTokenQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "run"
        HTTP.Query.form(LangSmithContracts2.V1.Public.Run.Request.GetShareTokenQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Run.GetShareTokenId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/public/schemas/{}/message.json", "api/v1/public/schemas/{}/tooldef.json")
        "api/v1/public"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "run"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Public.Run.Request.GetShareTokenIdQuery.self)
    }
}

extension LangSmithContracts2.V1.Public.Run {
    public enum Request {}
}

extension LangSmithContracts2.V1.Public.Run.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetShareTokenQuery: Hashable, Sendable, Form.Coded {
        public var excludeS3StoredAttributes: Bool?

        public init(excludeS3StoredAttributes: Bool? = nil) {
            self.excludeS3StoredAttributes = excludeS3StoredAttributes
        }
    }
}

extension LangSmithContracts2.V1.Public.Run.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetShareTokenIdQuery: Hashable, Sendable, Form.Coded {
        public var excludeS3StoredAttributes: Bool?

        public init(excludeS3StoredAttributes: Bool? = nil) {
            self.excludeS3StoredAttributes = excludeS3StoredAttributes
        }
    }
}
