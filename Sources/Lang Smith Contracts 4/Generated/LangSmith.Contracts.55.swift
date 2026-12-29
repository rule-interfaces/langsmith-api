public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductFeedbacks: ProductFeedbacks.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders,
                _ request: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders, LangSmith.ProductfeedbackProductFeedback>
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ProductfeedbackProductFeedback
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/product-feedbacks"
        HTTP.Header.record(LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders>,
                HTTP.Reply.JSON<LangSmith.ProductfeedbackProductFeedback.Codec>
            >,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.ProductfeedbackProductFeedback.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/product-feedbacks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Category
        public var message: String
        public var source: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Source
        public var client: LangSmith.ProductfeedbackClientContext?

        public init(
            category: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Category,
            message: String,
            source: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Source,
            client: LangSmith.ProductfeedbackClientContext? = nil
        ) {
            self.category = category
            self.message = message
            self.source = source
            self.client = client
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUG": .bug
            case "FEATURE_REQUEST": .featureRequest
            case "USABILITY": .usability
            case "DOCUMENTATION": .documentation
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bug: "BUG"
        case .featureRequest: "FEATURE_REQUEST"
        case .usability: "USABILITY"
        case .documentation: "DOCUMENTATION"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGSMITH_CLI": .langsmithCli
            case "LANGSMITH_MCP": .langsmithMcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .langsmithCli: "LANGSMITH_CLI"
        case .langsmithMcp: "LANGSMITH_MCP"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bug
        case featureRequest
        case usability
        case documentation
        case other
        case otherValue(String)
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case langsmithCli
        case langsmithMcp
        case other(String)
    }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
