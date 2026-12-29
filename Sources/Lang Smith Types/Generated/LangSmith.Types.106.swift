public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSnapshotResponse: Hashable, Sendable, JSON.Coded {
        public var architecture: LangSmith.SandboxesSnapshotResponse.Architecture?
        public var createdAt: String?
        public var createdBy: String?
        public var description: String?
        public var dockerImage: String?
        public var fsCapacityBytes: Int64?
        public var fsUsedBytes: Int64?
        public var id: String?
        public var imageDigest: String?
        public var included: [LangSmith.SandboxesSnapshotResponse.Included]?
        public var labels: [String: String]?
        public var memorySnapshotSizeBytes: Int64?
        public var mountConfig: LangSmith.SandboxesSandboxMountConfig?
        public var name: String?
        public var nestedVirtualization: Bool?
        public var proxyConfig: LangSmith.SandboxesProxyConfig?
        public var registryId: String?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var sourceSandboxId: String?
        public var startupCommand: LangSmith.SandboxesSnapshotResponse.StartupCommand?
        public var status: String?
        public var statusMessage: String?
        public var tags: [String]?
        public var updatedAt: String?

        public init(
            architecture: LangSmith.SandboxesSnapshotResponse.Architecture? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            dockerImage: String? = nil,
            fsCapacityBytes: Int64? = nil,
            fsUsedBytes: Int64? = nil,
            id: String? = nil,
            imageDigest: String? = nil,
            included: [LangSmith.SandboxesSnapshotResponse.Included]? = nil,
            labels: [String: String]? = nil,
            memorySnapshotSizeBytes: Int64? = nil,
            mountConfig: LangSmith.SandboxesSandboxMountConfig? = nil,
            name: String? = nil,
            nestedVirtualization: Bool? = nil,
            proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
            registryId: String? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            sourceSandboxId: String? = nil,
            startupCommand: LangSmith.SandboxesSnapshotResponse.StartupCommand? = nil,
            status: String? = nil,
            statusMessage: String? = nil,
            tags: [String]? = nil,
            updatedAt: String? = nil
        ) {
            self.architecture = architecture
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.dockerImage = dockerImage
            self.fsCapacityBytes = fsCapacityBytes
            self.fsUsedBytes = fsUsedBytes
            self.id = id
            self.imageDigest = imageDigest
            self.included = included
            self.labels = labels
            self.memorySnapshotSizeBytes = memorySnapshotSizeBytes
            self.mountConfig = mountConfig
            self.name = name
            self.nestedVirtualization = nestedVirtualization
            self.proxyConfig = proxyConfig
            self.registryId = registryId
            self.runConfig = runConfig
            self.sourceSandboxId = sourceSandboxId
            self.startupCommand = startupCommand
            self.status = status
            self.statusMessage = statusMessage
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.SandboxesSnapshotResponse.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amd64": .amd64
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amd64: "amd64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesSnapshotResponse.Included {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mounts": .mounts
            case "proxy_config": .proxyConfig
            case "env_vars": .envVars
            case "resources": .resources
            case "lifecycle": .lifecycle
            case "labels": .labels
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mounts: "mounts"
        case .proxyConfig: "proxy_config"
        case .envVars: "env_vars"
        case .resources: "resources"
        case .lifecycle: "lifecycle"
        case .labels: "labels"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesSnapshotResponse.StartupCommand {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.SandboxesSnapshotResponse {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension LangSmith.SandboxesSnapshotResponse {
    public enum Included: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mounts
        case proxyConfig
        case envVars
        case resources
        case lifecycle
        case labels
        case other(String)
    }
}

extension LangSmith.SandboxesSnapshotResponse {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
