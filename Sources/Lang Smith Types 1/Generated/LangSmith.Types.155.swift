public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentGithubRepo: Hashable, Sendable, JSON.Coded {
        public var baseBranch: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var provider: LangSmith.AgentGithubRepo.Provider?
        public var repoUrl: String?
        public var subdir: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            baseBranch: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            provider: LangSmith.AgentGithubRepo.Provider? = nil,
            repoUrl: String? = nil,
            subdir: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.baseBranch = baseBranch
            self.createdAt = createdAt
            self.id = id
            self.provider = provider
            self.repoUrl = repoUrl
            self.subdir = subdir
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.AgentGithubRepo.Provider {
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

extension LangSmith.AgentGithubRepo {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}
