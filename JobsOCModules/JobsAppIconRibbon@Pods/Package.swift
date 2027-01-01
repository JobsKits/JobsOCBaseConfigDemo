// swift-tools-version: 5.9
//
//  Package.swift
//  JobsAppIconRibbon
//
//  Created by Jobs on 2026年12月7日，星期一.
//

import PackageDescription

let package = Package(
    name: "JobsAppIconRibbon",
    platforms: [.macOS(.v12)],
    products: [
        .executable(name: "jobs-app-icon-ribbon", targets: ["JobsAppIconRibbonGenerator"])
    ],
    targets: [
        .executableTarget(
            name: "JobsAppIconRibbonGenerator",
            path: "Scripts",
            exclude: ["JobsAppIconRibbon.sh"],
            sources: ["JobsAppIconRibbonGenerator.swift"]
        )
    ]
)
