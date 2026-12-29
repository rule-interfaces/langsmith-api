public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.Orgs.Current {
    public struct DataPlanes: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Orgs.Current {
    public var dataPlanes: LangSmith.Path.Orgs.Current.DataPlanes { .init(contract: contract) }
}

extension LangSmith.Path.Orgs.Current.DataPlanes {
    public func get(view: LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery.View? = nil) async throws(LangSmith.Failure) -> LangSmith.DataPlanesListPublicDataPlanesResponse {
        try await self.contract.orgs.current.dataPlanes.get(LangSmithContracts.API.Orgs.Current.DataPlanes.Request.GetQuery(view: view))
    }

    public func create(_ request: LangSmith.DataPlanesCreateDataPlaneRequest) async throws(LangSmith.Failure) -> LangSmith.DataPlanesPublicDataPlane {
        try await self.contract.orgs.current.dataPlanes.create(request)
    }
}
