public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func get(
                sandboxId: String,
                _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery,
                _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]>
            func head(
                sandboxId: String,
                _ query: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery,
                _ headers: LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/sandboxes/boxes/{}",
            "api/v2/sandboxes/browsers/{}",
            "api/v2/sandboxes/registries/{}",
            "api/v2/sandboxes/snapshots-by-name/{}",
            "api/v2/sandboxes/snapshots/{}",
            "api/v2/sandboxes/volumes/{}"
        )
        "api/v2/sandboxes"
        \.sandboxId
        "download"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Download.Request.GetQuery.self)
        HTTP.Header.record(LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Octets>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Octets()), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/v2/sandboxes"
        \.sandboxId
        "download"
        HTTP.Query.form(LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadQuery.self)
        HTTP.Header.record(LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts.API.V2.Sandboxes.Download.Request.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}
