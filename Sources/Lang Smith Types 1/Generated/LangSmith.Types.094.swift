public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentGithubRepoInput: Hashable, Sendable, JSON.Coded {
        public var baseBranch: String?
        public var provider: LangSmith.AgentGithubRepoInput.Provider?
        public var repoUrl: String?
        public var subdir: String?

        public init(baseBranch: String? = nil, provider: LangSmith.AgentGithubRepoInput.Provider? = nil, repoUrl: String? = nil, subdir: String? = nil) {
            self.baseBranch = baseBranch
            self.provider = provider
            self.repoUrl = repoUrl
            self.subdir = subdir
        }
    }
}

extension LangSmith.AgentGithubRepoInput.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentGithubRepoInput {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}
