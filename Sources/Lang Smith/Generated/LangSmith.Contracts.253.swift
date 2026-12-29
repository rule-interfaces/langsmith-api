public import HTTP
public import HTTP_Router_Reply
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.AwsMarketplace {
    public struct Register: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.AwsMarketplace {
    public var register: LangSmith.Path.AwsMarketplace.Register { .init(contract: contract) }
}

extension LangSmith.Path.AwsMarketplace.Register {
    public func callAsFunction(xAmznMarketplaceToken: String) async throws(LangSmith.Failure) {
        _ = try await self.contract.awsMarketplace.register(LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction(xAmznMarketplaceToken: xAmznMarketplaceToken))
    }

    public func reply(xAmznMarketplaceToken: String) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.awsMarketplace.register(LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction(xAmznMarketplaceToken: xAmznMarketplaceToken))
    }
}
