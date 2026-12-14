//
//  JobsOCMarkdownDocumentsDemoVC.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月30日，星期四.
//  Copyright © 2026 Jobs. All rights reserved.
//

#import <UIKit/UIKit.h>

#if __has_include(<JobsByOCPods/JobsByOCPods.h>)
#import <JobsByOCPods/JobsByOCPods.h>
#else
#import "JobsByOCPods.h"
#endif

#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif

#if __has_include(<JobsBlock/JobsBlock.h>)
#import <JobsBlock/JobsBlock.h>
#else
#import "JobsBlock.h"
#endif

#if __has_include(<JobsBaseUI/JobsBaseUI.h>)
#import <JobsBaseUI/JobsBaseUI.h>
#else
#import "JobsBaseUI.h"
#endif

#if __has_include(<JobsOCMarkdown/JobsOCMarkdown.h>)
#import <JobsOCMarkdown/JobsOCMarkdown.h>
#else
#import "JobsOCMarkdown.h"
#endif

#if __has_include(<JobsOCSearcher/JobsOCSearcher.h>)
#import <JobsOCSearcher/JobsOCSearcher.h>
#else
#import "JobsOCSearcher.h"
#endif

#if __has_include(<JobsOCDSL/JobsOCDSL.h>)
#import <JobsOCDSL/JobsOCDSL.h>
#else
#import "JobsOCDSL.h"
#endif

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCMarkdownDocumentsDemoVC : BaseViewController

// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_BEGIN JobsOCMarkdownDocumentsDemoVC
-(JobsRetJobsOCMarkdownDocumentsDemoVCByNSArrayJobsOCMarkdownDocumentBlock _Nonnull)byVisibleDocuments;
-(JobsRetJobsOCMarkdownDocumentsDemoVCByNSErrorBlock _Nonnull)byCatalogError;
// JOBS_PROPERTY_DSL_DECLARATION_AUTOGEN_END JobsOCMarkdownDocumentsDemoVC

@end

NS_ASSUME_NONNULL_END
