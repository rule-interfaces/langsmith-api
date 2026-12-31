public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxUsageCostTotals: Hashable, Sendable, JSON.Coded {
        public var lcu: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var lsu: Coder::Coder.Text<Decimal::Decimal.Format128>
        public var computeStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var storageStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            lcu: Coder::Coder.Text<Decimal::Decimal.Format128>,
            lsu: Coder::Coder.Text<Decimal::Decimal.Format128>,
            computeStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            memoryGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            storageGibHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            storageStandardUnits: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            vcpuHours: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.lcu = lcu
            self.lsu = lsu
            self.computeStandardUnits = computeStandardUnits
            self.memoryGibHours = memoryGibHours
            self.storageGibHours = storageGibHours
            self.storageStandardUnits = storageStandardUnits
            self.vcpuHours = vcpuHours
        }
    }
}
