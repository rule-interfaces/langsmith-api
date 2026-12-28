public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFProduct: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var vendorName: String

        public init(name: String, vendorName: String) {
            self.name = name
            self.vendorName = vendorName
        }
    }
}
