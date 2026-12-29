public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct BulkExports: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var bulkExports: LangSmith.Path.V1.BulkExports { .init(contract: contract) }
}

extension LangSmith.Path.V1.BulkExports {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(LangSmith.Failure) -> [LangSmith.BulkExport] {
        try await self.contract.v1.bulkExports.list(LangSmithContracts3.V1.BulkExports.Request.ListQuery(limit: limit, offset: offset))
    }

    public func create(
        bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        allExperiments: Bool? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filter: String? = nil,
        formatVersion: LangSmithContracts3.V1.BulkExports.Request.Create.FormatVersion? = nil,
        compression: LangSmithContracts3.V1.BulkExports.Request.Create.Compression? = nil,
        isRollupDisabled: Bool? = nil,
        intervalHours: Int64? = nil,
        exportFields: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.BulkExport {
        try await self.contract.v1.bulkExports.create(
            LangSmithContracts3.V1.BulkExports.Request.Create(
                bulkExportDestinationId: bulkExportDestinationId,
                startTime: startTime,
                sessionId: sessionId,
                allExperiments: allExperiments,
                endTime: endTime,
                filter: filter,
                formatVersion: formatVersion,
                compression: compression,
                isRollupDisabled: isRollupDisabled,
                intervalHours: intervalHours,
                exportFields: exportFields
            )
        )
    }
}
