public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneProvisioningSettings: Hashable, Sendable, JSON.Coded {
        public var additionalTags: [String: String]?
        public var azureEntraTenantId: String?
        public var byoiam: LangSmith.DataPlanesDataPlaneBYOIAMSettings?
        public var byovpc: LangSmith.DataPlanesDataPlaneBYOVPCSettings?
        public var cloud: LangSmith.DataPlanesDataPlaneProvisioningSettings.Cloud?
        public var gcpProjectId: String?
        public var isEksApiPrivatelinkDisabled: Bool?
        public var isGcpByoiamEnabled: Bool?
        public var isPublicLoadBalancer: Bool?
        public var isSandboxesEnabled: Bool?
        public var loadBalancerType: LangSmith.DataPlanesDataPlaneProvisioningSettings.LoadBalancerType?
        public var provisionerServiceAccount: String?
        public var resourceGroupId: String?
        public var roleArn: String?
        public var traceStorage: LangSmith.DataPlanesDataPlaneProvisioningSettings.TraceStorage?
        public var vpcCidr: String?

        public init(
            additionalTags: [String: String]? = nil,
            azureEntraTenantId: String? = nil,
            byoiam: LangSmith.DataPlanesDataPlaneBYOIAMSettings? = nil,
            byovpc: LangSmith.DataPlanesDataPlaneBYOVPCSettings? = nil,
            cloud: LangSmith.DataPlanesDataPlaneProvisioningSettings.Cloud? = nil,
            gcpProjectId: String? = nil,
            isEksApiPrivatelinkDisabled: Bool? = nil,
            isGcpByoiamEnabled: Bool? = nil,
            isPublicLoadBalancer: Bool? = nil,
            isSandboxesEnabled: Bool? = nil,
            loadBalancerType: LangSmith.DataPlanesDataPlaneProvisioningSettings.LoadBalancerType? = nil,
            provisionerServiceAccount: String? = nil,
            resourceGroupId: String? = nil,
            roleArn: String? = nil,
            traceStorage: LangSmith.DataPlanesDataPlaneProvisioningSettings.TraceStorage? = nil,
            vpcCidr: String? = nil
        ) {
            self.additionalTags = additionalTags
            self.azureEntraTenantId = azureEntraTenantId
            self.byoiam = byoiam
            self.byovpc = byovpc
            self.cloud = cloud
            self.gcpProjectId = gcpProjectId
            self.isEksApiPrivatelinkDisabled = isEksApiPrivatelinkDisabled
            self.isGcpByoiamEnabled = isGcpByoiamEnabled
            self.isPublicLoadBalancer = isPublicLoadBalancer
            self.isSandboxesEnabled = isSandboxesEnabled
            self.loadBalancerType = loadBalancerType
            self.provisionerServiceAccount = provisionerServiceAccount
            self.resourceGroupId = resourceGroupId
            self.roleArn = roleArn
            self.traceStorage = traceStorage
            self.vpcCidr = vpcCidr
        }
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings.Cloud {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "AZURE": .azure
            case "GCP": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .azure: "AZURE"
        case .gcp: "GCP"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings.LoadBalancerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NLB": .nlb
            case "ALB": .alb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nlb: "NLB"
        case .alb: "ALB"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings.TraceStorage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLICKHOUSE": .clickhouse
            case "SMITHDB": .smithdb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clickhouse: "CLICKHOUSE"
        case .smithdb: "SMITHDB"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings {
    public enum Cloud: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings {
    public enum LoadBalancerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nlb
        case alb
        case other(String)
    }
}

extension LangSmith.DataPlanesDataPlaneProvisioningSettings {
    public enum TraceStorage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickhouse
        case smithdb
        case other(String)
    }
}
