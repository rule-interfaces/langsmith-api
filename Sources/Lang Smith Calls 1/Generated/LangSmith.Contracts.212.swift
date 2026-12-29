public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Multipart: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var multipart: LangSmith.Path.V1.Runs.Multipart { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Multipart {
    public func create(
        postRunId: [String: HTTP.Body.Multipart.File] = [:],
        patchRunId: [String: HTTP.Body.Multipart.File] = [:],
        postRunIdInputs: [String: HTTP.Body.Multipart.File] = [:],
        patchRunIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
        feedbackRunId: [String: HTTP.Body.Multipart.File] = [:],
        attachmentRunIdFilename: [String: HTTP.Body.Multipart.File] = [:]
    ) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.runs.multipart.create(
            LangSmithContracts2.V1.Runs.Multipart.Request.Create(
                postRunId: postRunId,
                patchRunId: patchRunId,
                postRunIdInputs: postRunIdInputs,
                patchRunIdOutputs: patchRunIdOutputs,
                feedbackRunId: feedbackRunId,
                attachmentRunIdFilename: attachmentRunIdFilename
            )
        )
    }
}
