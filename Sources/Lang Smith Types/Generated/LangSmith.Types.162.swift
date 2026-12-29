public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiMountSpec: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mountPath: String
        public var type: LangSmith.SandboxapiMountSpec.TypeValue
        public var azureBlob: LangSmith.SandboxapiAzureBlobMountSpec?
        public var cache: LangSmith.SandboxapiMountCacheSpec?
        public var contexthub: LangSmith.SandboxapiContextHubMountSpec?
        public var encryption: LangSmith.SandboxapiMountEncryptionSpec?
        public var gcs: LangSmith.SandboxapiGCSMountSpec?
        public var git: LangSmith.SandboxapiGitMountSpec?
        public var readOnly: Bool?
        public var refreshIntervalSeconds: Int64?
        public var s3: LangSmith.SandboxapiS3MountSpec?

        public init(
            id: String,
            mountPath: String,
            type: LangSmith.SandboxapiMountSpec.TypeValue,
            azureBlob: LangSmith.SandboxapiAzureBlobMountSpec? = nil,
            cache: LangSmith.SandboxapiMountCacheSpec? = nil,
            contexthub: LangSmith.SandboxapiContextHubMountSpec? = nil,
            encryption: LangSmith.SandboxapiMountEncryptionSpec? = nil,
            gcs: LangSmith.SandboxapiGCSMountSpec? = nil,
            git: LangSmith.SandboxapiGitMountSpec? = nil,
            readOnly: Bool? = nil,
            refreshIntervalSeconds: Int64? = nil,
            s3: LangSmith.SandboxapiS3MountSpec? = nil
        ) {
            self.id = id
            self.mountPath = mountPath
            self.type = type
            self.azureBlob = azureBlob
            self.cache = cache
            self.contexthub = contexthub
            self.encryption = encryption
            self.gcs = gcs
            self.git = git
            self.readOnly = readOnly
            self.refreshIntervalSeconds = refreshIntervalSeconds
            self.s3 = s3
        }
    }
}

extension LangSmith.SandboxapiMountSpec.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s3": .s3
            case "gcs": .gcs
            case "azure_blob": .azureBlob
            case "git": .git
            case "contexthub": .contexthub
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "s3"
        case .gcs: "gcs"
        case .azureBlob: "azure_blob"
        case .git: "git"
        case .contexthub: "contexthub"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiMountSpec {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case gcs
        case azureBlob
        case git
        case contexthub
        case other(String)
    }
}
