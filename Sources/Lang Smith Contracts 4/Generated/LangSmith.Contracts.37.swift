public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.Ops.Backfills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restart: Restart.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts4.V1.Platform.Ops.Backfills.Restart: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/ops/backfills/restart"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts4.V1.Platform.Ops.Backfills.Restart {
    public enum RequestValues {}
}

extension LangSmithContracts4.V1.Platform.Ops.Backfills.Restart.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var backfillName: String?

        public init(backfillName: String? = nil) {
            self.backfillName = backfillName
        }
    }
}
