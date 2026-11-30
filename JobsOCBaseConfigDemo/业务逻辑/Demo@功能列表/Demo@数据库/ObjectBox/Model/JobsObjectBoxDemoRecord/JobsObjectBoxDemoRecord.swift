//
//  JobsObjectBoxDemoRecord.swift
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import Foundation

@objc(JobsObjectBoxDemoRecord)
@objcMembers
public final class JobsObjectBoxDemoRecord: NSObject {
    public let recordID: UInt64
    public let name: String
    public let age: Int32

    init(person: JobsObjectBoxDemoPerson) {
        recordID = person.id
        name = person.name
        age = person.age
        super.init()
    }
}
