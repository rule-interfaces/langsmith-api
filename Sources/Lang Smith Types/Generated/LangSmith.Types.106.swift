public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxResponse: Hashable, Sendable, JSON.Coded {
        public var accessDelegation: LangSmith.SandboxesAccessDelegation?
        public var architecture: LangSmith.SandboxesSandboxResponse.Architecture?
        public var cpuMillicores: Int64?
        public var createdAt: String?
        public var createdBy: String?
        public var dataplaneUrl: String?
        public var deleteAfterStopSeconds: Int64?
        public var fsCapacityBytes: Int64?
        public var id: String?
        public var idleTtlSeconds: Int64?
        public var labels: [String: String]?
        public var memBytes: Int64?
        public var mountConfig: LangSmith.SandboxesSandboxMountConfig?
        public var name: String?
        public var nestedVirtualization: Bool?
        public var persistent: Bool?
        public var preserveMemoryOnStop: Bool?
        public var proxyConfig: LangSmith.SandboxesProxyConfig?
        public var runConfig: LangSmith.SandboxapiRunConfig?
        public var sizeClass: String?
        public var snapshotId: String?
        public var startupCommand: LangSmith.SandboxesSandboxResponse.StartupCommand?
        public var status: String?
        public var statusMessage: String?
        public var stoppedAt: String?
        public var updatedAt: String?
        public var updatedBy: String?
        public var vcpus: Int64?
        public var volumes: [LangSmith.SandboxesSandboxVolumeResponse]?

        @inline(never)
        public init(
            accessDelegation: LangSmith.SandboxesAccessDelegation? = nil,
            architecture: LangSmith.SandboxesSandboxResponse.Architecture? = nil,
            cpuMillicores: Int64? = nil,
            createdAt: String? = nil,
            createdBy: String? = nil,
            dataplaneUrl: String? = nil,
            deleteAfterStopSeconds: Int64? = nil,
            fsCapacityBytes: Int64? = nil,
            id: String? = nil,
            idleTtlSeconds: Int64? = nil,
            labels: [String: String]? = nil,
            memBytes: Int64? = nil,
            mountConfig: LangSmith.SandboxesSandboxMountConfig? = nil,
            name: String? = nil,
            nestedVirtualization: Bool? = nil,
            persistent: Bool? = nil,
            preserveMemoryOnStop: Bool? = nil,
            proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
            runConfig: LangSmith.SandboxapiRunConfig? = nil,
            sizeClass: String? = nil,
            snapshotId: String? = nil,
            startupCommand: LangSmith.SandboxesSandboxResponse.StartupCommand? = nil,
            status: String? = nil,
            statusMessage: String? = nil,
            stoppedAt: String? = nil,
            updatedAt: String? = nil,
            updatedBy: String? = nil,
            vcpus: Int64? = nil,
            volumes: [LangSmith.SandboxesSandboxVolumeResponse]? = nil
        ) {
            self.accessDelegation = accessDelegation
            self.architecture = architecture
            self.cpuMillicores = cpuMillicores
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.dataplaneUrl = dataplaneUrl
            self.deleteAfterStopSeconds = deleteAfterStopSeconds
            self.fsCapacityBytes = fsCapacityBytes
            self.id = id
            self.idleTtlSeconds = idleTtlSeconds
            self.labels = labels
            self.memBytes = memBytes
            self.mountConfig = mountConfig
            self.name = name
            self.nestedVirtualization = nestedVirtualization
            self.persistent = persistent
            self.preserveMemoryOnStop = preserveMemoryOnStop
            self.proxyConfig = proxyConfig
            self.runConfig = runConfig
            self.sizeClass = sizeClass
            self.snapshotId = snapshotId
            self.startupCommand = startupCommand
            self.status = status
            self.statusMessage = statusMessage
            self.stoppedAt = stoppedAt
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.vcpus = vcpus
            self.volumes = volumes
        }
    }
}

extension LangSmith.SandboxesSandboxResponse.Architecture {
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

extension LangSmith.SandboxesSandboxResponse.StartupCommand {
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

extension LangSmith.SandboxesSandboxResponse {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension LangSmith.SandboxesSandboxResponse {
    public enum StartupCommand: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
