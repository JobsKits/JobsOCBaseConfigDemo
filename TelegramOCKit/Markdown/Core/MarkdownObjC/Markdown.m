//
//  Markdown.m
//  MarkdownObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//  Based on Telegram-iOS 13.5 (4334a025cfdf), GPL v2. See COPYING.
//

#import "MarkdownObjC.h"

typedef NSDictionary<NSAttributedStringKey, id> TGStyle;

NSString *TGEscapedPlaintextForMarkdown(NSString *text) {
    NSCharacterSet *controls = [NSCharacterSet characterSetWithCharactersInString:@"[]()*_-\\"];
    NSMutableString *result = [NSMutableString stringWithCapacity:text.length];
    NSUInteger index = 0;
    while (index < text.length) {
        NSRange next = [text rangeOfCharacterFromSet:controls
                                             options:0
                                               range:NSMakeRange(index, text.length - index)];
        if (next.location == NSNotFound) {
            [result appendString:[text substringFromIndex:index]];
            break;
        }
        [result appendString:[text substringWithRange:NSMakeRange(index, next.location - index)]];
        [result appendString:@"\\"];
        [result appendString:[text substringWithRange:next]];
        index = NSMaxRange(next);
    }
    return result.copy;
}

NSParagraphStyle *TGParagraphStyleWithAlignment(NSTextAlignment alignment) {
    NSMutableParagraphStyle *paragraph = [NSMutableParagraphStyle new];
    paragraph.alignment = alignment;
    return paragraph.copy;
}

NSString *TGFoldMultipleLineBreaks(NSString *text) {
    return [text stringByReplacingOccurrencesOfString:@"(([\\n\\r]\\s*){2,})+"
                                          withString:@"\n\n"
                                             options:NSRegularExpressionSearch
                                               range:NSMakeRange(0, text.length)];
}

static TGStyle *TGStyleForSet(TGMarkdownAttributeSet *set, NSParagraphStyle *paragraph) {
    NSMutableDictionary *style = [@{NSFontAttributeName: set.font,
                                    NSForegroundColorAttributeName: set.textColor,
                                    NSParagraphStyleAttributeName: paragraph} mutableCopy];
    [style addEntriesFromDictionary:set.additionalAttributes];
    return style.copy;
}

static void TGAppend(NSMutableAttributedString *output, NSString *source, NSRange range, TGStyle *style) {
    if (!range.length) {
        return;
    }
    NSString *piece = [source substringWithRange:range];
    [output appendAttributedString:[[NSAttributedString alloc] initWithString:piece attributes:style]];
}

// 只接受紧邻的 ](，链接目标到第一个右括号为止。
static NSUInteger TGReadLink(NSString *source, NSRange rest, NSRange *title, NSRange *target) {
    NSRange square = [source rangeOfString:@"]" options:0 range:rest];
    NSUInteger end = NSMaxRange(rest);
    if (square.location == NSNotFound || NSMaxRange(square) >= end ||
        [source characterAtIndex:NSMaxRange(square)] != '(') {
        return NSNotFound;
    }
    NSUInteger start = NSMaxRange(square) + 1;
    NSRange close = [source rangeOfString:@")" options:0 range:NSMakeRange(start, end - start)];
    if (close.location == NSNotFound) {
        return NSNotFound;
    }
    *title = NSMakeRange(rest.location, square.location - rest.location);
    *target = NSMakeRange(start, close.location - start);
    return NSMaxRange(close);
}

NSAttributedString *TGParseMarkdownIntoAttributedString(NSString *text,
                                                       TGMarkdownAttributes *attributes,
                                                       NSTextAlignment alignment) {
    NSParagraphStyle *paragraph = TGParagraphStyleWithAlignment(alignment);
    TGStyle *body = TGStyleForSet(attributes.body, paragraph);
    TGStyle *bold = TGStyleForSet(attributes.bold, paragraph);
    TGStyle *link = TGStyleForSet(attributes.link, paragraph);
    NSCharacterSet *markers = [NSCharacterSet characterSetWithCharactersInString:@"[*"];
    NSMutableAttributedString *result = [[NSMutableAttributedString alloc] initWithString:@""];
    NSUInteger offset = 0;
    NSUInteger limit = text.length;
    while (offset < limit) {
        NSRange marker = [text rangeOfCharacterFromSet:markers options:0 range:NSMakeRange(offset, limit - offset)];
        NSUInteger stop = marker.location == NSNotFound ? limit : marker.location;
        TGAppend(result, text, NSMakeRange(offset, stop - offset), body);
        if (stop == limit) {
            break;
        }
        offset = NSMaxRange(marker);
        if ([text characterAtIndex:stop] == '[') {
            NSRange title;
            NSRange target;
            NSUInteger end = TGReadLink(text, NSMakeRange(offset, limit - offset), &title, &target);
            if (end != NSNotFound) {
                NSDictionary *extra = attributes.linkAttribute ? attributes.linkAttribute([text substringWithRange:target]) : nil;
                NSMutableDictionary *resolved = link.mutableCopy;
                if (extra) {
                    [resolved addEntriesFromDictionary:extra];
                }
                TGAppend(result, text, title, resolved);
                offset = end;
            }
            continue;
        }
        if (offset < limit && [text characterAtIndex:offset] == '*') {
            offset++;
            NSRange end = [text rangeOfString:@"**" options:0 range:NSMakeRange(offset, limit - offset)];
            if (end.location != NSNotFound) {
                TGAppend(result, text, NSMakeRange(offset, end.location - offset), bold);
                offset = NSMaxRange(end);
            } else if (offset < limit) {
                // 上游对未闭合粗体的回退会回读第二个星号，缩短尾部范围。
                // 如回退会拆开代理对，则按正文保留未闭合段落。
                if (CFStringIsSurrogateHighCharacter([text characterAtIndex:offset]) ||
                    CFStringIsSurrogateLowCharacter([text characterAtIndex:limit - 2])) {
                    TGAppend(result, text, NSMakeRange(stop, limit - stop), body);
                    break;
                }
                TGAppend(result, text, NSMakeRange(offset, 1), body);
                offset--;
                limit -= 2;
            }
            continue;
        }
        if (offset < text.length && [result.string hasSuffix:@"\\"]) {
            // 使用 UTF-16 范围，避免前文含表情时误删其他字符。
            [result deleteCharactersInRange:NSMakeRange(result.length - 1, 1)];
        }
        TGAppend(result, text, marker, body);
    }
    return result.copy;
}
