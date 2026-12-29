public import Coder
public import IETF_RFC_3339
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox.NetworkLogs {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.NetworkLogs {
    public var query: LangSmith.Path.V2.Sandbox.NetworkLogs.Query { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.NetworkLogs.Query {
    public func callAsFunction(
        authVerdicts: [String]? = nil,
        cursor: String? = nil,
        destination: String? = nil,
        destinationPorts: [Int64]? = nil,
        directions: [String]? = nil,
        from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        httpStatuses: [Int64]? = nil,
        methods: [String]? = nil,
        outcomes: [String]? = nil,
        pageSize: Int64? = nil,
        parentActivityId: String? = nil,
        policyVerdicts: [String]? = nil,
        protocols: [String]? = nil,
        search: String? = nil,
        servicePorts: [Int64]? = nil,
        since: String? = nil,
        sources: [String]? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxapiNetworkHistoryQueryResponse {
        try await self.contract.v2.sandboxes.networkLogs.query(
            sandboxId: self.sandboxId,
            LangSmithContracts.API.V2.Sandboxes.NetworkLogs.Query.RequestValues.CallAsFunction(
                authVerdicts: authVerdicts,
                cursor: cursor,
                destination: destination,
                destinationPorts: destinationPorts,
                directions: directions,
                from: from,
                httpStatuses: httpStatuses,
                methods: methods,
                outcomes: outcomes,
                pageSize: pageSize,
                parentActivityId: parentActivityId,
                policyVerdicts: policyVerdicts,
                protocols: protocols,
                search: search,
                servicePorts: servicePorts,
                since: since,
                sources: sources,
                to: to,
                visibility: visibility
            )
        )
    }
}
