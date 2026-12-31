public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesPublicDataPlane: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String?
        public var createdAt: String?
        public var customDomain: LangSmith.DataPlanesDataPlaneCustomDomain?
        public var firewall: LangSmith.DataPlanesDataPlaneFirewallSettings?
        public var fleetOidc: LangSmith.DataPlanesDataPlaneFleetOIDCSettings?
        public var id: String?
        public var imageRegistry: LangSmith.DataPlanesDataPlaneImageRegistry?
        public var ingress: LangSmith.DataPlanesDataPlaneIngressSettings?
        public var maintenanceWindow: String?
        public var name: String?
        public var provisioningSettings: LangSmith.DataPlanesDataPlaneProvisioningSettings?
        public var region: String?
        public var sandboxHosts: LangSmith.DataPlanesDataPlaneSandboxHostSettings?
        public var status: LangSmith.DataPlanesPublicDataPlane.Status?
        public var statusUpdatedAt: String?
        public var ttl: LangSmith.DataPlanesDataPlaneTTLSettings?
        public var workspaces: [LangSmith.DataPlanesPublicDataPlaneWorkspace]?

        @inline(never)
        public init(
            apiUrl: String? = nil,
            createdAt: String? = nil,
            customDomain: LangSmith.DataPlanesDataPlaneCustomDomain? = nil,
            firewall: LangSmith.DataPlanesDataPlaneFirewallSettings? = nil,
            fleetOidc: LangSmith.DataPlanesDataPlaneFleetOIDCSettings? = nil,
            id: String? = nil,
            imageRegistry: LangSmith.DataPlanesDataPlaneImageRegistry? = nil,
            ingress: LangSmith.DataPlanesDataPlaneIngressSettings? = nil,
            maintenanceWindow: String? = nil,
            name: String? = nil,
            provisioningSettings: LangSmith.DataPlanesDataPlaneProvisioningSettings? = nil,
            region: String? = nil,
            sandboxHosts: LangSmith.DataPlanesDataPlaneSandboxHostSettings? = nil,
            status: LangSmith.DataPlanesPublicDataPlane.Status? = nil,
            statusUpdatedAt: String? = nil,
            ttl: LangSmith.DataPlanesDataPlaneTTLSettings? = nil,
            workspaces: [LangSmith.DataPlanesPublicDataPlaneWorkspace]? = nil
        ) {
            self.apiUrl = apiUrl
            self.createdAt = createdAt
            self.customDomain = customDomain
            self.firewall = firewall
            self.fleetOidc = fleetOidc
            self.id = id
            self.imageRegistry = imageRegistry
            self.ingress = ingress
            self.maintenanceWindow = maintenanceWindow
            self.name = name
            self.provisioningSettings = provisioningSettings
            self.region = region
            self.sandboxHosts = sandboxHosts
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.ttl = ttl
            self.workspaces = workspaces
        }
    }
}

extension LangSmith.DataPlanesPublicDataPlane.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requested": .requested
            case "provisioning": .provisioning
            case "provisioning_failed": .provisioningFailed
            case "active": .active
            case "updating": .updating
            case "inactive": .inactive
            case "deprovisioning": .deprovisioning
            case "deleted": .deleted
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "requested"
        case .provisioning: "provisioning"
        case .provisioningFailed: "provisioning_failed"
        case .active: "active"
        case .updating: "updating"
        case .inactive: "inactive"
        case .deprovisioning: "deprovisioning"
        case .deleted: "deleted"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension LangSmith.DataPlanesPublicDataPlane {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case provisioning
        case provisioningFailed
        case active
        case updating
        case inactive
        case deprovisioning
        case deleted
        case revoked
        case other(String)
    }
}
