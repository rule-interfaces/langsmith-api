public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.Orgs.Current {
    public struct DataPlane: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.Orgs.Current {
    public func dataPlane(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.Orgs.Current.DataPlane { .init(contract: contract, id: id) }
}

extension LangSmith.Path.Orgs.Current.DataPlane {
    public func get() async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane { try await self.contract.orgs.current.dataPlanes.get(id: self.id) }

    public func update(
        firewall: LangSmith.DataPlanesUpdateDataPlaneFirewallSettings? = nil,
        fleetOidc: LangSmith.DataPlanesUpdateDataPlaneFleetOIDCSettings? = nil,
        ingress: LangSmith.DataPlanesDataPlaneIngressSettings? = nil,
        maintenanceWindow: String? = nil,
        sandboxHosts: LangSmith.DataPlanesUpdateDataPlaneSandboxHostSettings? = nil,
        ttl: LangSmith.DataPlanesUpdateDataPlaneTTLSettings? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane {
        try await self.contract.orgs.current.dataPlanes.update(
            id: self.id,
            LangSmithContracts.API.Orgs.Current.DataPlanes.Request.Update(
                firewall: firewall,
                fleetOidc: fleetOidc,
                ingress: ingress,
                maintenanceWindow: maintenanceWindow,
                sandboxHosts: sandboxHosts,
                ttl: ttl
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane { try await self.contract.orgs.current.dataPlanes.delete(id: self.id) }
}
