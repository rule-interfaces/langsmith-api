public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Platform {
    public struct Dataset: Sendable {
        package let contract: LangSmithContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform {
    public func dataset(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.Dataset { .init(contract: contract, datasetId: datasetId) }
}
