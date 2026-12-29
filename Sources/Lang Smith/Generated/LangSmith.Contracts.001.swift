public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.ProductFeedbacks {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform.ProductFeedbacks {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.ProductFeedbacks.Item { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Platform.ProductFeedbacks.Item {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ProductfeedbackProductFeedback { try await self.contract.v1.platform.productFeedbacks.get(id: self.id) }
}
