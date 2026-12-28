public import LangSmith_Calls_1

extension LangSmith.Path {
    public struct AwsMarketplace: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var awsMarketplace: LangSmith.Path.AwsMarketplace { .init(contract: contract) }
}
