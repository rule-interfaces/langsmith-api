public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken.Datasets {
    public struct Run: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Datasets {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ShareToken.Datasets.Run { .init(contract: contract, shareToken: shareToken, runId: runId) }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Run {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(excludeS3StoredAttributes: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.RunPublicDataset {
        try await self.contract.v1.`public`.datasets.runs.get(
            shareToken: self.shareToken,
            runId: self.runId,
            LangSmithContracts2.V1.Public.Datasets.Runs.Request.GetQuery(excludeS3StoredAttributes: excludeS3StoredAttributes)
        )
    }
}
