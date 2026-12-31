public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneRequestAws: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: String
        public var roleArn: String
        public var additionalTags: [LangSmith.AwsResourceTag]?
        public var byoiam: LangSmith.DataPlanesCreateDataPlaneBYOIAMSettings?
        public var byovpc: LangSmith.DataPlanesDataPlaneBYOVPCSettings?
        public var customDomain: LangSmith.DataPlanesCreateDataPlaneCustomDomainAws?
        public var customerManagedKeys: LangSmith.DataPlanesCreateDataPlaneCMKSettings?
        public var eksApiPrivatelinkDisabled: Bool?
        public var ingress: LangSmith.DataPlanesDataPlaneIngressSettings?
        public var isSandboxesEnabled: Bool?
        public var loadBalancerType: LangSmith.DataPlanesCreateDataPlaneRequestAws.LoadBalancerType?
        public var publicLoadBalancer: Bool?
        public var tier: LangSmith.DataPlanesCreateDataPlaneRequestAws.Tier?
        public var traceStorage: LangSmith.DataPlanesCreateDataPlaneRequestAws.TraceStorage?
        public var vpcCidr: String?

        public init(
            name: String,
            region: String,
            roleArn: String,
            additionalTags: [LangSmith.AwsResourceTag]? = nil,
            byoiam: LangSmith.DataPlanesCreateDataPlaneBYOIAMSettings? = nil,
            byovpc: LangSmith.DataPlanesDataPlaneBYOVPCSettings? = nil,
            customDomain: LangSmith.DataPlanesCreateDataPlaneCustomDomainAws? = nil,
            customerManagedKeys: LangSmith.DataPlanesCreateDataPlaneCMKSettings? = nil,
            eksApiPrivatelinkDisabled: Bool? = nil,
            ingress: LangSmith.DataPlanesDataPlaneIngressSettings? = nil,
            isSandboxesEnabled: Bool? = nil,
            loadBalancerType: LangSmith.DataPlanesCreateDataPlaneRequestAws.LoadBalancerType? = nil,
            publicLoadBalancer: Bool? = nil,
            tier: LangSmith.DataPlanesCreateDataPlaneRequestAws.Tier? = nil,
            traceStorage: LangSmith.DataPlanesCreateDataPlaneRequestAws.TraceStorage? = nil,
            vpcCidr: String? = nil
        ) {
            self.name = name
            self.region = region
            self.roleArn = roleArn
            self.additionalTags = additionalTags
            self.byoiam = byoiam
            self.byovpc = byovpc
            self.customDomain = customDomain
            self.customerManagedKeys = customerManagedKeys
            self.eksApiPrivatelinkDisabled = eksApiPrivatelinkDisabled
            self.ingress = ingress
            self.isSandboxesEnabled = isSandboxesEnabled
            self.loadBalancerType = loadBalancerType
            self.publicLoadBalancer = publicLoadBalancer
            self.tier = tier
            self.traceStorage = traceStorage
            self.vpcCidr = vpcCidr
        }
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequestAws.LoadBalancerType {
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

extension LangSmith.DataPlanesCreateDataPlaneRequestAws.Tier {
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

extension LangSmith.DataPlanesCreateDataPlaneRequestAws.TraceStorage {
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

extension LangSmith.DataPlanesCreateDataPlaneRequestAws {
    public enum LoadBalancerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nlb
        case alb
        case other(String)
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequestAws {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prod
        case dev
        case other(String)
    }
}

extension LangSmith.DataPlanesCreateDataPlaneRequestAws {
    public enum TraceStorage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickhouse
        case smithdb
        case other(String)
    }
}
