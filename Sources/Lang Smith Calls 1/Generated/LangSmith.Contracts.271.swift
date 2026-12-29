public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Mcp {
    public struct Proxy: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Mcp {
    public var proxy: LangSmith.Path.V1.Mcp.Proxy { .init(contract: contract) }
}

extension LangSmith.Path.V1.Mcp.Proxy {
    public func get(url: String, acceptStream: Bool? = nil, timeout: Int64? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.mcp.proxy.get(LangSmithContracts3.V1.Mcp.Proxy.RequestValues.GetQuery(url: url, acceptStream: acceptStream, timeout: timeout))
    }

    public func callAsFunction(
        url: String,
        method: LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction.Method? = nil,
        headers: [String: String]? = nil,
        timeout: Int64? = nil,
        body: JSON? = nil,
        oauthProviderId: String? = nil,
        lsUserId: String? = nil,
        agentId: String? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.mcp.proxy(
            LangSmithContracts3.V1.Mcp.Proxy.RequestValues.CallAsFunction(
                url: url,
                method: method,
                headers: headers,
                timeout: timeout,
                body: body,
                oauthProviderId: oauthProviderId,
                lsUserId: lsUserId,
                agentId: agentId
            )
        )
    }
}
