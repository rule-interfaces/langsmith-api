public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct ProductFeedbacks: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var productFeedbacks: LangSmith.Path.V1.Platform.ProductFeedbacks { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.ProductFeedbacks {
    public func create(
        category: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Category,
        message: String,
        source: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Source,
        client: LangSmith.ProductfeedbackClientContext? = nil,
        idempotencyKey: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ProductfeedbackProductFeedback {
        try await self.contract.v1.platform.productFeedbacks.create(
            LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create(category: category, message: message, source: source, client: client)
        ).body
    }

    public func createReply(
        category: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Category,
        message: String,
        source: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create.Source,
        client: LangSmith.ProductfeedbackClientContext? = nil,
        idempotencyKey: String? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders, LangSmith.ProductfeedbackProductFeedback> {
        try await self.contract.v1.platform.productFeedbacks.create(
            LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create(category: category, message: message, source: source, client: client)
        )
    }
}
