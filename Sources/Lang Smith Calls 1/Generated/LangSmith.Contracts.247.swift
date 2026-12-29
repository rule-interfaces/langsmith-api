import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.BulkExports {
    public struct Destinations: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.BulkExports {
    public var destinations: LangSmith.Path.V1.BulkExports.Destinations { .init(contract: contract) }
}

extension LangSmith.Path.V1.BulkExports.Destinations {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.BulkExportDestination] { try await self.contract.v1.bulkExports.destinations.list() }

    public func create(
        displayName: String,
        config: LangSmith.BulkExportDestinationS3Config,
        credentials: LangSmith.BulkExportDestinationS3Credentials? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination {
        try await self.contract.v1.bulkExports.destinations.create(LangSmithContracts3.V1.BulkExports.Destinations.Request.Create(displayName: displayName, config: config, credentials: credentials))
    }
}
