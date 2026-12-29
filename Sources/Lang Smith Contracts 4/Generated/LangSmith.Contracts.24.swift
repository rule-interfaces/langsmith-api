public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Hub.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(
                owner: String,
                repo: String,
                commit: String,
                filePath: String
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders, [Byte]>
            func replace(
                owner: String,
                repo: String,
                commit: String,
                filePath: String,
                _ request: [Byte]
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders, LangSmith.DirectoryCommitResponse>
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/hub/repos"
        \.owner
        \.repo
        "files"
        \.commit
        \.filePath
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders>, HTTP.Reply.Octets>, LangSmith.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/platform/hub/repos"
        \.owner
        \.repo
        "files"
        \.commit
        \.filePath
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders>, HTTP.Reply.JSON<LangSmith.DirectoryCommitResponse.Codec>>,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(LangSmith.DirectoryCommitResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Files.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
