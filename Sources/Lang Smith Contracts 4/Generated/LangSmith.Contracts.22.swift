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
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Commits: Commits.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: String,
                repo: String,
                _ request: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Request.Create
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders, LangSmith.DirectoryCommitResponse>
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/hub/repos"
        \.owner
        \.repo
        "directories/commits"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders>,
                HTTP.Reply.JSON<LangSmith.DirectoryCommitResponse.Codec>
            >,
            LangSmith.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders.self), HTTP.Reply.JSON(LangSmith.DirectoryCommitResponse.coder)),
            or: LangSmith.Failure.refusal
        )
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: [String: LangSmith.DirectoryDirectoryEntryInput]?
        public var parentCommit: String?
        public var skipWebhooks: Bool?

        public init(files: [String: LangSmith.DirectoryDirectoryEntryInput]? = nil, parentCommit: String? = nil, skipWebhooks: Bool? = nil) {
            self.files = files
            self.parentCommit = parentCommit
            self.skipWebhooks = skipWebhooks
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits {
    public enum Reply {}
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
