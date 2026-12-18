import Foundation
import IOKit
import Testing
@testable import GogglesLink

@Test("The USB probe matches DJI's vendor ID as an IOKit registry property")
func djiUSBMatching() throws {
    let query = try #require(SystemProbes.djiUSBMatching()) as NSDictionary
    let properties = try #require(query[kIOPropertyMatchKey] as? [String: Int])
    #expect(properties["idVendor"] == 0x2CA3)
    #expect(query["idVendor"] == nil)
}
