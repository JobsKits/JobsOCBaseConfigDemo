//
//  JobsObjectBoxDemoStore.swift
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import Foundation
import ObjectBox

@MainActor
@objc(JobsObjectBoxDemoStore)
public final class JobsObjectBoxDemoStore: NSObject {
    private static var instance: JobsObjectBoxDemoStore?

    @objc public let databasePath: String

    private let store: Store
    private let people: Box<JobsObjectBoxDemoPerson>

    private init(directory: URL) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        databasePath = directory.path
        store = try Store(directoryPath: databasePath)
        people = store.box(for: JobsObjectBoxDemoPerson.self)
        super.init()
    }

    @objc(sharedStoreWithError:)
    public static func sharedStore() throws -> JobsObjectBoxDemoStore {
        if let instance {
            return instance
        }

        let support = try FileManager.default.url(for: .applicationSupportDirectory,
                                                  in: .userDomainMask,
                                                  appropriateFor: nil,
                                                  create: true)
        let opened = try JobsObjectBoxDemoStore(
            directory: support.appendingPathComponent("objectbox-demo", isDirectory: true)
        )
        instance = opened
        return opened
    }

    @objc(allRecordsWithError:)
    public func allRecords() throws -> [JobsObjectBoxDemoRecord] {
        return try people.all()
            .sorted { $0.id > $1.id }
            .map { JobsObjectBoxDemoRecord(person: $0) }
    }

    @objc(insertName:age:error:)
    public func insert(name: String, age: Int32) throws {
        let trimmedName = try validatedName(name)
        try people.put(JobsObjectBoxDemoPerson(name: trimmedName, age: age), mode: .insert)
    }

    @objc(updateRecordID:name:age:error:)
    public func update(recordID: UInt64, name: String, age: Int32) throws {
        let trimmedName = try validatedName(name)
        try people.put(JobsObjectBoxDemoPerson(id: recordID, name: trimmedName, age: age), mode: .update)
    }

    @objc(deleteRecordID:error:)
    public func delete(recordID: UInt64) throws {
        guard try people.remove(EntityId<JobsObjectBoxDemoPerson>(recordID)) else {
            throw CocoaError(.fileNoSuchFile)
        }
    }

    private func validatedName(_ name: String) throws -> String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            throw CocoaError(.formatting)
        }
        return trimmed
    }
}
