public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneRequestAzure: Hashable, Sendable, JSON.Coded {
        public var azureEntraTenantId: String
        public var name: String
        public var region: String
        public var resourceGroupId: String
        public var vpcCidr: String
        public var additionalTags: [LangSmith.AzureResourceTag]?
        public var byoiam: LangSmith.DataPlanesDataPlaneBYOIAMSettings?
        public var customHostname: String?
        public var privateLink: Bool?
        public var publicLoadBalancer: Bool?
        public var sandboxesEnabled: Bool?
        public var tier: LangSmith.DataPlanesCreateDataPlaneRequestAzure.Tier?

        public init(
            azureEntraTenantId: String,
            name: String,
            region: String,
            resourceGroupId: String,
            vpcCidr: String,
            additionalTags: [LangSmith.AzureResourceTag]? = nil,
            byoiam: LangSmith.DataPlanesDataPlaneBYOIAMSettings? = nil,
            customHostname: String? = nil,
            privateLink: Bool? = nil,
            publicLoadBalancer: Bool? = nil,
            sandboxesEnabled: Bool? = nil,
            tier: LangSmith.DataPlanesCreateDataPlaneRequestAzure.Tier? = nil
        ) {
            self.azureEntraTenantId = azureEntraTenantId
            self.name = name
            self.region = region
            self.resourceGroupId = resourceGroupId
            self.vpcCidr = vpcCidr
            self.additionalTags = additionalTags
            self.byoiam = byoiam
            self.customHostname = customHostname
            self.privateLink = privateLink
            self.publicLoadBalancer = publicLoadBalancer
            self.sandboxesEnabled = sandboxesEnabled
            self.tier = tier
        }
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequestAzure.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROD": .prod
            case "DEV": .dev
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prod: "PROD"
        case .dev: "DEV"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequestAzure {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prod
        case dev
        case other(String)
    }
}
