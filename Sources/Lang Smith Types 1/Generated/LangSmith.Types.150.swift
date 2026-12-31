public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct IssuesFix: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: LangSmith.IssuesFix.Provider
        public var repoUrl: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var branch: String?
        public var prNumber: Int64?
        public var providerWebBaseUrl: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            provider: LangSmith.IssuesFix.Provider,
            repoUrl: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            branch: String? = nil,
            prNumber: Int64? = nil,
            providerWebBaseUrl: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.provider = provider
            self.repoUrl = repoUrl
            self.updatedAt = updatedAt
            self.branch = branch
            self.prNumber = prNumber
            self.providerWebBaseUrl = providerWebBaseUrl
        }
    }
}

extension LangSmith.IssuesFix.Provider {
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

extension LangSmith.IssuesFix {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case gitlab
        case other(String)
    }
}
