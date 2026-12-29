public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneBYOVPCSettings: Hashable, Sendable, JSON.Coded {
        public var privateAppSubnetIds: [String]?
        public var privateDbSubnetIds: [String]?
        public var publicSubnetIds: [String]?
        public var vpcId: String?

        public init(privateAppSubnetIds: [String]? = nil, privateDbSubnetIds: [String]? = nil, publicSubnetIds: [String]? = nil, vpcId: String? = nil) {
            self.privateAppSubnetIds = privateAppSubnetIds
            self.privateDbSubnetIds = privateDbSubnetIds
            self.publicSubnetIds = publicSubnetIds
            self.vpcId = vpcId
        }
    }
}
