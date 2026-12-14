//
//  JobsWCDBDemoStore.mm
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsWCDBDemoStore.h"

BOOL JobsWCDBDemoIsAvailable(void){
    return JOBS_WCDB_DEMO_AVAILABLE;
}

NSString *JobsWCDBDemoPath(void){
    NSURL *documents = [NSFileManager.defaultManager URLsForDirectory:NSDocumentDirectory
                                                            inDomains:NSUserDomainMask].firstObject;
    return [documents URLByAppendingPathComponent:@"demo_wcdb.sqlite"].path;
}

#if JOBS_WCDB_DEMO_AVAILABLE
static WCTDatabase *JobsWCDBDemoOpen(NSString * _Nullable * _Nonnull error){
    static WCTDatabase *database;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        database = [[WCTDatabase alloc] initWithPath:JobsWCDBDemoPath()];
    });
    if (![database rawExecute:@"CREATE TABLE IF NOT EXISTS demo_message (identifier INTEGER PRIMARY KEY AUTOINCREMENT, createdAt REAL NOT NULL, content TEXT NOT NULL)"]) {
        *error = database.error.description;
        return nil;
    }
    return database;
}
#endif

NSArray<NSObject *> *JobsWCDBDemoInsert(NSString * _Nullable * _Nonnull error){
#if JOBS_WCDB_DEMO_AVAILABLE
    WCTDatabase *database = JobsWCDBDemoOpen(error);
    if (!database) {
        return nil;
    }

    WCDB_GET_SCOPED_HANDLE(database, handle);
    if (![handle rawPrepare:@"INSERT INTO demo_message (createdAt, content) VALUES (?1, ?2)"]) {
        *error = handle.error.description;
        return nil;
    }
    NSTimeInterval createdAt = NSDate.date.timeIntervalSince1970;
    NSString *content = [NSUUID.UUID.UUIDString substringToIndex:8];
    [handle bindDouble:createdAt toIndex:1];
    [handle bindString:content toIndex:2];
    if (![handle step]) {
        *error = handle.error.description;
        return nil;
    }
    return @[@([handle getLastInsertedRowID]), @(createdAt), content];
#else
    return nil;
#endif
}

NSArray<NSArray<NSObject *> *> *JobsWCDBDemoQuery(NSString * _Nullable * _Nonnull error){
#if JOBS_WCDB_DEMO_AVAILABLE
    WCTDatabase *database = JobsWCDBDemoOpen(error);
    if (!database) {
        return nil;
    }

    WCDB_GET_SCOPED_HANDLE(database, handle);
    WCTColumnsXRows *result = nil;
    if ([handle rawPrepare:@"SELECT identifier, createdAt, content FROM demo_message ORDER BY identifier DESC LIMIT 20"]) {
        result = [handle allRows];
    }
    if (!result) {
        *error = handle.error.description;
        return nil;
    }
    NSMutableArray<NSArray<NSObject *> *> *rows = NSMutableArray.array;
    for (WCTOneRow *row in result) {
        [rows addObject:@[row[0].numberValue, row[1].numberValue, row[2].stringValue]];
    }
    return rows;
#else
    return nil;
#endif
}

BOOL JobsWCDBDemoClear(NSString * _Nullable * _Nonnull error){
#if JOBS_WCDB_DEMO_AVAILABLE
    WCTDatabase *database = JobsWCDBDemoOpen(error);
    if (!database) {
        return NO;
    }
    BOOL cleared = [database deleteFromTable:@"demo_message"];
    if (!cleared) {
        *error = database.error.description;
    }
    return cleared;
#else
    return NO;
#endif
}
