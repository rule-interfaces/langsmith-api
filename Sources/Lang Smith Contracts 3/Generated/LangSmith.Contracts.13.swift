public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Charts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Charts.Preview.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.SingleCustomChartResponseBase
        }
    }
}

extension LangSmithContracts3.V1.Charts.Preview: HTTP.Interface {}

extension LangSmithContracts3.V1.Charts.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/charts/preview"
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Preview.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Charts.Preview {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Charts.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var bucketInfo: LangSmith.CustomChartsRequestBase
        public var chart: LangSmith.CustomChartCreatePreview

        public init(bucketInfo: LangSmith.CustomChartsRequestBase, chart: LangSmith.CustomChartCreatePreview) {
            self.bucketInfo = bucketInfo
            self.chart = chart
        }
    }
}
