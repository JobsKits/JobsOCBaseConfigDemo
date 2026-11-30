//
//  JobsObjectBoxDemoPerson.swift
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import ObjectBox

// objectbox: entity
final class JobsObjectBoxDemoPerson: Entity {
    var id: Id = 0
    var name = ""
    var age: Int32 = 0

    init() {}

    init(id: Id = 0, name: String, age: Int32) {
        self.id = id
        self.name = name
        self.age = age
    }
}
