public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesCreateDataPlaneRequestGCP: Hashable, Sendable, JSON.Coded {
        public var gcpProjectId: String
        public var name: String
        public var provisionerServiceAccount: String
        public var region: String
        public var vpcCidr: String
        public var byoiamEnabled: Bool?
        public var certificateSecretId: String?
        public var customHostname: String?
        public var imageRegistry: LangSmith.DataPlanesDataPlaneImageRegistry?
        public var mtuBytes: Int64?
        public var publicLoadBalancer: Bool?
        public var sandboxesEnabled: Bool?

        public init(
            gcpProjectId: String,
            name: String,
            provisionerServiceAccount: String,
            region: String,
            vpcCidr: String,
            byoiamEnabled: Bool? = nil,
            certificateSecretId: String? = nil,
            customHostname: String? = nil,
            imageRegistry: LangSmith.DataPlanesDataPlaneImageRegistry? = nil,
            mtuBytes: Int64? = nil,
            publicLoadBalancer: Bool? = nil,
            sandboxesEnabled: Bool? = nil
        ) {
            self.gcpProjectId = gcpProjectId
            self.name = name
            self.provisionerServiceAccount = provisionerServiceAccount
            self.region = region
            self.vpcCidr = vpcCidr
            self.byoiamEnabled = byoiamEnabled
            self.certificateSecretId = certificateSecretId
            self.customHostname = customHostname
            self.imageRegistry = imageRegistry
            self.mtuBytes = mtuBytes
            self.publicLoadBalancer = publicLoadBalancer
            self.sandboxesEnabled = sandboxesEnabled
        }
    }
}
