//
//  JobsWidgetCenterBridge.swift
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月22日，星期三.
//

import Foundation
import WidgetKit

@objc(JobsWidgetCenterBridge)
final class JobsWidgetCenterBridge: NSObject {
    @objc(jobsReloadTimelines)
    class func jobsReloadTimelines() -> @convention(block) () -> Void {
        {
            WidgetCenter.shared.reloadTimelines(ofKind: JobsOCWidgetSharedStore.widgetKind())
        }
    }
}
