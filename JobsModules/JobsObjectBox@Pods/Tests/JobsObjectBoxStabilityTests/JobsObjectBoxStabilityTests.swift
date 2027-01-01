//
//  JobsObjectBoxStabilityTests.swift
//  JobsObjectBox
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import XCTest
import JobsObjectBox

final class JobsObjectBoxStabilityTests: XCTestCase {
    @MainActor
    func testRecordCRUDPersistsTrimmedNamesAndRejectsBlankNames() async throws {
        let store = try JobsObjectBoxDemoStore.sharedStore()
        let name = "Stability-" + UUID().uuidString
        let initialCount = try store.allRecords().count
        XCTAssertThrowsError(try store.insert(name: "   ", age: 14))
        XCTAssertEqual(try store.allRecords().count, initialCount)
        try store.insert(name: "  " + name + "  ", age: 21)
        let record = try XCTUnwrap(store.allRecords().first { $0.name == name })
        defer {
            try? store.delete(recordID: record.recordID)
        }
        XCTAssertEqual(record.age, 21)

        let updatedName = name + "-updated"
        try store.update(recordID: record.recordID, name: updatedName, age: 23)
        let updated = try XCTUnwrap(store.allRecords().first { $0.recordID == record.recordID })
        XCTAssertEqual(updated.name, updatedName)
        XCTAssertEqual(updated.age, 23)

        try store.delete(recordID: record.recordID)
        XCTAssertFalse(try store.allRecords().contains { $0.recordID == record.recordID })
    }
}
