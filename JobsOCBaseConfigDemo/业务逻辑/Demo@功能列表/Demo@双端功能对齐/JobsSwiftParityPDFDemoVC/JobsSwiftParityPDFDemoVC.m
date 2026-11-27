//
//  JobsSwiftParityPDFDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月23日，星期四.
//

#import "JobsSwiftParityPDFDemoVC.h"

@interface JobsSwiftParityPDFDemoVC ()

Prop_strong()PDFView *parityPDFView;

@end

@implementation JobsSwiftParityPDFDemoVC

-(JobsRetStrByVoidBlock _Nonnull)demoNavigationTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"PDF 浏览";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoDescription{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"使用 PDFKit DSL 装载本地 Terms of Use.pdf。";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoIconName{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"doc.richtext.fill";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)primaryActionTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"点我加载PDF";
    };
}

-(BOOL)showsInlineStatus {
    return NO;
}

-(jobsByVoidBlock _Nonnull)configureDemo{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        self.previewImageView.byHidden(YES);
        self.previewTitleLab.byHidden(YES);
        self.primaryActionBtn
            .jobsResetBtnTitleCor(UIColor.systemBlueColor)
            .jobsResetBtnBgCor(UIColor.clearColor)
            .byAccessibilityIdentifier(@"jobs.pdf.load");
        [self.primaryActionBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.previewView);
        }];
        [self.previewView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.contentView).inset(JobsWidth(30));
        }];
    };
}

-(jobsByVoidBlock _Nonnull)performPrimaryAction{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        NSURL *URL = [NSBundle.mainBundle URLForResource:@"Terms of Use"
                                           withExtension:@"pdf"];
        PDFDocument *document = URL ? PDFDocument.byURL(URL) : nil;
        if (!document) {
            @"无法打开 PDF".jobsTr().toast();
            return;
        }
        self.parityPDFView
            .byDocument(document)
            .byAutoScales(YES);
        [self.primaryActionBtn removeFromSuperview];
    };
}
#pragma mark —— LazyLoad
-(PDFView *)parityPDFView{
    if (!_parityPDFView) {
        _parityPDFView = PDFView.byPDFView()
            .byAutoScales(YES);
        _parityPDFView
            .addOn(self.previewView)
            .byAdd(^(MASConstraintMaker *make) {
                make.edges.equalTo(self.previewView).insets(UIEdgeInsetsMake(
                    JobsWidth(8),
                    JobsWidth(8),
                    JobsWidth(8),
                    JobsWidth(8)
                ));
            });
    }
    return _parityPDFView;
}

@end
