public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesProxyAzureWorkloadIdentityConfig: Hashable, Sendable, JSON.Coded {
        public var tenantId: String
        public var clientId: String
        public var subjectScope: String?
        public var resources: [LangSmith.SandboxesProxyAzureWorkloadIdentityConfig.Resources]?

        public init(tenantId: String, clientId: String, subjectScope: String? = nil, resources: [LangSmith.SandboxesProxyAzureWorkloadIdentityConfig.Resources]? = nil) {
            self.tenantId = tenantId
            self.clientId = clientId
            self.subjectScope = subjectScope
            self.resources = resources
        }
    }
}

extension LangSmith.SandboxesProxyAzureWorkloadIdentityConfig.Resources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "https://storage.azure.com": .httpsStorageAzureCom
            case "https://vault.azure.net": .httpsVaultAzureNet
            case "https://management.azure.com": .httpsManagementAzureCom
            case "https://cognitiveservices.azure.com": .httpsCognitiveservicesAzureCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpsStorageAzureCom: "https://storage.azure.com"
        case .httpsVaultAzureNet: "https://vault.azure.net"
        case .httpsManagementAzureCom: "https://management.azure.com"
        case .httpsCognitiveservicesAzureCom: "https://cognitiveservices.azure.com"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxesProxyAzureWorkloadIdentityConfig {
    public enum Resources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpsStorageAzureCom
        case httpsVaultAzureNet
        case httpsManagementAzureCom
        case httpsCognitiveservicesAzureCom
        case other(String)
    }
}
