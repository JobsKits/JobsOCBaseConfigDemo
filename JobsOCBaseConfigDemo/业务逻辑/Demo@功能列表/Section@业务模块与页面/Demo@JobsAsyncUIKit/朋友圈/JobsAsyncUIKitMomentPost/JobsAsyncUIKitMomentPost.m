//
//  JobsAsyncUIKitMomentPost.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitMomentPost.h"

@implementation JobsAsyncUIKitMomentPost

+ (instancetype)sampleWithIndex:(NSUInteger)index {
    NSArray<NSString *> *names = @[@"林遥", @"Nora", @"👩🏽‍💻 周远", @"叶舒", @"宋岚"];
    NSArray<NSString *> *assets = @[@"真人01", @"真人02", @"真人03", @"真人04", @"真人05",
                                    @"真人06", @"真人07", @"真人08", @"真人09"];
    NSArray<NSString *> *stories = @[
        @"周末与朋友见面，留了一组照片和短片。顺路去了巷口的店，慢慢喝完一杯咖啡。后来没有赶路，沿着河向北走了一段。路上说起今年想读的书，也把下次见面的日子敲定了。",
        @"",
        @"把旧照片重新整理了几页。看到以前写下的日期，很多小事才陆续想起来。原来那些年早就把最熟悉的街道走出了不同的路线。",
        @"终于读完借来的书。最后一章从城市写回童年，合上书时没有急着找下一本。",
        @"下班路上绕了两条街，记住了几家下次想去的小店。"
    ];
    NSArray<NSNumber *> *mediaCounts = @[@9, @1, @4, @0, @3];
    NSUInteger variant = index % stories.count;
    NSUInteger mediaCount = mediaCounts[variant].unsignedIntegerValue;
    NSMutableArray<NSString *> *media = [NSMutableArray arrayWithCapacity:mediaCount];
    for (NSUInteger item = 0; item < mediaCount; item++) {
        [media addObject:assets[(variant + item) % assets.count]];
    }
    if (variant == 0) {
        media[1] = @"开屏视频";
        media[2] = @"JobsAvatarVideoPreview";
    }
    JobsAsyncUIKitMomentPost *post = self.new;
    post.stableID = [NSString stringWithFormat:@"%lu", (unsigned long)(index + 1)];
    post.author = names[variant];
    NSUInteger minutes = (10 * 60 + 9 + 24 * 60 - (index % (24 * 30)) * 2) % (24 * 60);
    post.time = [NSString stringWithFormat:@"%02lu:%02lu", (unsigned long)(minutes / 60), (unsigned long)(minutes % 60)];
    post.body = stories[variant];
    post.media = media.copy;
    post.comments = variant == 0 ? @[@"小岚：改天带我一起去。", @"宁宁：很喜欢这组照片。"] : @[];
    post.likeCount = variant == 1 ? 0 : (index * 3 + 2) % 19;
    return post;
}

@end
