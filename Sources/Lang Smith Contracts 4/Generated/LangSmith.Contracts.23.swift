public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Hub.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directories: Directories.Interface, Sendable {
        public protocol Interface {
            var commits: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Commits { get }
            func get(
                owner: String,
                repo: String,
                _ query: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.DirectoryGetDirectoryResponse
            func delete(owner: String, repo: String, _ query: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/hub/repos"
        \.owner
        \.repo
        "directories"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/hub/repos"
        \.owner
        \.repo
        "directories"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var commit: String?

        public init(commit: String? = nil) {
            self.commit = commit
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var repoType: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery.RepoType?

        public init(repoType: LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery.RepoType? = nil) {
            self.repoType = repoType
        }
    }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery.RepoType {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Platform.Hub.Repos.Directories.Request.DeleteQuery {
    public enum RepoType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent
        case skill
    }
}
