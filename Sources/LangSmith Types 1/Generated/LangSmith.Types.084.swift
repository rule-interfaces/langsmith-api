public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentViewOverridesColumnOverride: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var colorGradient: [[JSON]]?
        public var colorMap: JSON?
        public var disableColors: Bool?
        public var hide: Bool?
        public var precision: Int64?

        public init(column: String, colorGradient: [[JSON]]? = nil, colorMap: JSON? = nil, disableColors: Bool? = nil, hide: Bool? = nil, precision: Int64? = nil) {
            self.column = column
            self.colorGradient = colorGradient
            self.colorMap = colorMap
            self.disableColors = disableColors
            self.hide = hide
            self.precision = precision
        }
    }
}
