public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesRegistryResponse: Hashable, Sendable, JSON.Coded {
        public var authType: LangSmith.SandboxesRegistryResponse.AuthType?
        public var awsRoleArn: String?
        public var createdAt: String?
        public var createdBy: String?
        public var id: String?
        public var name: String?
        public var provider: LangSmith.SandboxesRegistryResponse.Provider?
        public var repositorySearchMode: LangSmith.SandboxesRegistryResponse.RepositorySearchMode?
        public var updatedAt: String?
        public var updatedBy: String?
        public var url: String?

        public init(
            authType: LangSmith.SandboxesRegistryResponse.AuthType? = nil,
            awsRoleArn: String? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            id: String? = nil,
            name: String? = nil,
            provider: LangSmith.SandboxesRegistryResponse.Provider? = nil,
            repositorySearchMode: LangSmith.SandboxesRegistryResponse.RepositorySearchMode? = nil,
            updatedAt: String? = nil,
            updatedBy: String? = nil,
            url: String? = nil
        ) {
            self.authType = authType
            self.awsRoleArn = awsRoleArn
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.name = name
            self.provider = provider
            self.repositorySearchMode = repositorySearchMode
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.url = url
        }
    }
}

extension LangSmith.SandboxesRegistryResponse.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCKER_CONFIG": .dockerConfig
            case "AWS_ROLE": .awsRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dockerConfig: "DOCKER_CONFIG"
        case .awsRole: "AWS_ROLE"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesRegistryResponse.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCKER_REGISTRY": .dockerRegistry
            case "HARBOR": .harbor
            case "GHCR": .ghcr
            case "ECR": .ecr
            case "GAR": .gar
            case "DOCKER_HUB": .dockerHub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dockerRegistry: "DOCKER_REGISTRY"
        case .harbor: "HARBOR"
        case .ghcr: "GHCR"
        case .ecr: "ECR"
        case .gar: "GAR"
        case .dockerHub: "DOCKER_HUB"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesRegistryResponse.RepositorySearchMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "SCOPED": .scoped
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .scoped: "SCOPED"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesRegistryResponse {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dockerConfig
        case awsRole
        case other(String)
    }
}

extension LangSmith.SandboxesRegistryResponse {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dockerRegistry
        case harbor
        case ghcr
        case ecr
        case gar
        case dockerHub
        case other(String)
    }
}

extension LangSmith.SandboxesRegistryResponse {
    public enum RepositorySearchMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case scoped
        case none
        case other(String)
    }
}
