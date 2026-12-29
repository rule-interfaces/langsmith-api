public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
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
        _ headers: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders,
        _ request: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create
    ) async throws(LangSmith.Failure) -> LangSmith.ProductfeedbackProductFeedback {
        try await self.contract.v1.platform.productFeedbacks.create(headers, request).body
    }

    public func createReply(
        _ headers: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.CreateHeaders,
        _ request: LangSmithContracts4.V1.Platform.ProductFeedbacks.Request.Create
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.ProductFeedbacks.Reply.CreateHeaders, LangSmith.ProductfeedbackProductFeedback> {
        try await self.contract.v1.platform.productFeedbacks.create(headers, request)
    }
}
