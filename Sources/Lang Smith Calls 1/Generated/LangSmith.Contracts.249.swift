public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.BulkExports {
    public struct Destination: Sendable {
        package let contract: LangSmithContracts.API
        package let destinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.BulkExports {
    public func destination(_ destinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.BulkExports.Destination { .init(contract: contract, destinationId: destinationId) }
}

extension LangSmith.Path.V1.BulkExports.Destination {
    public func get() async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination { try await self.contract.v1.bulkExports.destinations.get(destinationId: self.destinationId) }

    public func update(
        credentials: LangSmith.BulkExportDestinationS3Credentials? = nil,
        awsRoleArn: String? = nil,
        gcpWorkloadIdentityProvider: String? = nil,
        gcpServiceAccountEmail: String? = nil,
        outboundIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.BulkExportDestination {
        try await self.contract.v1.bulkExports.destinations.update(
            destinationId: self.destinationId,
            LangSmithContracts3.V1.BulkExports.Destinations.Request.Update(
                credentials: credentials,
                awsRoleArn: awsRoleArn,
                gcpWorkloadIdentityProvider: gcpWorkloadIdentityProvider,
                gcpServiceAccountEmail: gcpServiceAccountEmail,
                outboundIdentityId: outboundIdentityId
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.bulkExports.destinations.delete(destinationId: self.destinationId) }
}
