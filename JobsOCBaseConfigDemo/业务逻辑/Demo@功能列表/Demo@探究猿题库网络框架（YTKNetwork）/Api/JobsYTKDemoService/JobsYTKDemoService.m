//
//  JobsYTKDemoService.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月24日，星期二.
//

#import "JobsYTKDemoService.h"

static NSString *const JobsYTKDemoBaseURL = @"https://httpbin.org/anything/jobs-ytk-demo";
static NSString *const JobsYTKDemoErrorDomain = @"JobsYTKDemoService";
static NSUInteger const JobsYTKDemoPreviewLength = 2000;

static const char *JobsYTKConnectHost = "httpbin.org";
static NSString *const JobsYTKConnectAuthority = @"httpbin.org:443";
static NSString *const JobsYTKConnectMarker = @"JobsYTKDemoConnect";
static NSString *const JobsYTKConnectStatusHeader = @"X-Jobs-Demo-Connect-Status";

@interface JobsYTKConnectProtocol : NSURLProtocol <NSURLSessionTaskDelegate>

Prop_strong()dispatch_queue_t transportQueue;
Prop_strong(nullable)dispatch_source_t deadline;
Prop_strong(nullable)nw_listener_t listener;
Prop_strong(nullable)nw_connection_t clientSocket;
Prop_strong(nullable)nw_connection_t upstreamSocket;
Prop_strong(nullable)NSURLSession *session;
Prop_strong(nullable)NSURLSessionDataTask *task;
Prop_assign()BOOL didConnect;
Prop_assign()BOOL finished;

@end

@implementation JobsYTKConnectProtocol

+(BOOL)canInitWithRequest:(NSURLRequest *)request{
    if (![NSURLProtocol propertyForKey:JobsYTKConnectMarker inRequest:request]) {
        return NO;
    }
    NSURL *url = request.URL;
    return [url.scheme.lowercaseString isEqualToString:@"https"] &&
        [url.host.lowercaseString isEqualToString:@(JobsYTKConnectHost)] &&
        (!url.port || url.port.integerValue == 443) &&
        [url.path hasPrefix:@"/anything/jobs-ytk-demo/"];
}

+(NSURLRequest *)canonicalRequestForRequest:(NSURLRequest *)request{
    return request;
}

-(void)startLoading{
    self.transportQueue = dispatch_queue_create("com.jobs.ytk.connect-demo", DISPATCH_QUEUE_SERIAL);
    dispatch_async(self.transportQueue, ^{
        [self startListener];
    });
}

-(void)stopLoading{
    if (self.transportQueue) {
        dispatch_async(self.transportQueue, ^{
            [self closeTransport];
        });
    }
}

-(void)startListener{
    nw_parameters_t parameters = nw_parameters_create_secure_tcp(NW_PARAMETERS_DISABLE_PROTOCOL,
                                                                 NW_PARAMETERS_DEFAULT_CONFIGURATION);
    nw_parameters_set_local_endpoint(parameters, nw_endpoint_create_host("127.0.0.1", "0"));
    self.listener = nw_listener_create(parameters);
    if (!self.listener) {
        [self failWithMessage:@"Unable to create the loopback listener."];
        return;
    }

    self.deadline = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, self.transportQueue);
    dispatch_source_set_timer(self.deadline, dispatch_time(DISPATCH_TIME_NOW, 18 * NSEC_PER_SEC),
                              DISPATCH_TIME_FOREVER, 0);
    @jobs_weakify(self)
    dispatch_source_set_event_handler(self.deadline, ^{
        @jobs_strongify(self)
        [self failWithMessage:@"The public HTTPS echo request timed out."];
    });
    dispatch_activate(self.deadline);

    nw_listener_set_queue(self.listener, self.transportQueue);
    nw_listener_set_state_changed_handler(self.listener, ^(nw_listener_state_t state, nw_error_t error) {
        @jobs_strongify(self)
        if (!self || self.finished) {
            return;
        }
        if (state == nw_listener_state_ready) {
            [self startPublicRequestOnProxyPort:nw_listener_get_port(self.listener)];
        } else if (state == nw_listener_state_failed) {
            [self failWithMessage:@"Unable to start the loopback listener."];
        }
    });
    nw_listener_set_new_connection_handler(self.listener, ^(nw_connection_t connection) {
        @jobs_strongify(self)
        if (!self || self.finished || self.clientSocket) {
            nw_connection_cancel(connection);
            return;
        }
        self.clientSocket = connection;
        nw_connection_set_queue(connection, self.transportQueue);
        nw_connection_start(connection);
        [self readConnectHead:NSMutableData.data];
    });
    nw_listener_start(self.listener);
}

-(void)readConnectHead:(NSMutableData *)head{
    static uint32_t const maxHeadSize = 8192;
    @jobs_weakify(self)
    nw_connection_receive(self.clientSocket, 1, maxHeadSize - (uint32_t)head.length,
                          ^(dispatch_data_t data, nw_content_context_t context, bool complete, nw_error_t error) {
        @jobs_strongify(self)
        if (!self || self.finished) {
            return;
        }
        if (error || !data) {
            [self failWithMessage:@"The loopback client could not send its CONNECT request."];
            return;
        }

        const void *bytes = NULL;
        size_t length = 0;
        dispatch_data_t mapped = dispatch_data_create_map(data, &bytes, &length);
        [head appendBytes:bytes length:length];
        (void)mapped;
        NSData *delimiter = [@"\r\n\r\n" dataUsingEncoding:NSASCIIStringEncoding];
        NSRange end = [head rangeOfData:delimiter options:0 range:NSMakeRange(0, head.length)];
        if (end.location == NSNotFound) {
            if (complete || head.length == maxHeadSize) {
                [self failWithMessage:@"The CONNECT request header was invalid."];
            } else {
                [self readConnectHead:head];
            }
            return;
        }

        NSString *fields = [[NSString alloc] initWithData:[head subdataWithRange:NSMakeRange(0, end.location)]
                                                 encoding:NSASCIIStringEncoding];
        NSArray<NSString *> *startLine = [[fields componentsSeparatedByString:@"\r\n"].firstObject
                                         componentsSeparatedByString:@" "];
        if (startLine.count != 3 || ![startLine[0] isEqualToString:@"CONNECT"] ||
            ![startLine[1].lowercaseString isEqualToString:JobsYTKConnectAuthority] ||
            ![startLine[2] isEqualToString:@"HTTP/1.1"] || NSMaxRange(end) != head.length) {
            [self failWithMessage:@"This demo accepts only CONNECT httpbin.org:443."];
            return;
        }
        [self openPublicSocket];
    });
}

-(void)openPublicSocket{
    nw_parameters_t parameters = nw_parameters_create_secure_tcp(NW_PARAMETERS_DISABLE_PROTOCOL,
                                                                 NW_PARAMETERS_DEFAULT_CONFIGURATION);
    self.upstreamSocket = nw_connection_create(nw_endpoint_create_host(JobsYTKConnectHost, "443"), parameters);
    nw_connection_set_queue(self.upstreamSocket, self.transportQueue);
    @jobs_weakify(self)
    nw_connection_set_state_changed_handler(self.upstreamSocket, ^(nw_connection_state_t state, nw_error_t error) {
        @jobs_strongify(self)
        if (!self || self.finished) {
            return;
        }
        if (state == nw_connection_state_ready && !self.didConnect) {
            static const char reply[] = "HTTP/1.1 200 Connection Established\r\n\r\n";
            dispatch_data_t data = dispatch_data_create(reply, sizeof(reply) - 1, self.transportQueue,
                                                        DISPATCH_DATA_DESTRUCTOR_DEFAULT);
            nw_connection_send(self.clientSocket, data, NW_CONNECTION_DEFAULT_MESSAGE_CONTEXT, true, ^(nw_error_t sendError) {
                @jobs_strongify(self)
                if (!self || self.finished) {
                    return;
                }
                if (sendError) {
                    [self failWithMessage:@"The loopback client did not receive the CONNECT response."];
                    return;
                }
                self.didConnect = YES;
                [self relayFrom:self.clientSocket to:self.upstreamSocket];
                [self relayFrom:self.upstreamSocket to:self.clientSocket];
            });
        } else if (state == nw_connection_state_failed) {
            [self failWithMessage:@"The connection to the public echo server failed."];
        }
    });
    nw_connection_start(self.upstreamSocket);
}

-(void)relayFrom:(nw_connection_t)source to:(nw_connection_t)destination{
    @jobs_weakify(self)
    nw_connection_receive(source, 1, 32768,
                          ^(dispatch_data_t bytes, nw_content_context_t context, bool complete, nw_error_t error) {
        @jobs_strongify(self)
        if (!self || self.finished) {
            return;
        }
        if (error) {
            [self failWithMessage:@"The public echo tunnel closed while transferring data."];
            return;
        }
        if (!bytes && !complete) {
            [self relayFrom:source to:destination];
            return;
        }
        // 允许每个方向独立结束，并在发送成功后再读下一块。
        nw_connection_send(destination, bytes,
                           complete ? NW_CONNECTION_FINAL_MESSAGE_CONTEXT : NW_CONNECTION_DEFAULT_MESSAGE_CONTEXT,
                           true, ^(nw_error_t sendError) {
            @jobs_strongify(self)
            if (!self || self.finished) {
                return;
            }
            if (sendError) {
                [self failWithMessage:@"The public echo tunnel failed to forward data."];
            } else if (!complete) {
                [self relayFrom:source to:destination];
            }
        });
    });
}

-(void)startPublicRequestOnProxyPort:(uint16_t)port{
    NSURLSessionConfiguration *configuration = NSURLSessionConfiguration.ephemeralSessionConfiguration;
    configuration.protocolClasses = @[];
    configuration.HTTPCookieStorage = nil;
    configuration.URLCredentialStorage = nil;
    configuration.timeoutIntervalForResource = 17;
    if (@available(iOS 17.0, macOS 14.0, *)) {
        NSString *service = [NSString stringWithFormat:@"%u", port];
        nw_endpoint_t endpoint = nw_endpoint_create_host("127.0.0.1", service.UTF8String);
        nw_proxy_config_t proxy = nw_proxy_config_create_http_connect(endpoint, NULL);
        nw_proxy_config_set_failover_allowed(proxy, false);
        configuration.proxyConfigurations = @[proxy];
    } else {
        configuration.connectionProxyDictionary = @{
            @"HTTPEnable": @YES, @"HTTPProxy": @"127.0.0.1", @"HTTPPort": @(port),
            @"HTTPSEnable": @YES, @"HTTPSProxy": @"127.0.0.1", @"HTTPSPort": @(port)
        };
    }
    NSMutableURLRequest *request = self.request.mutableCopy;
    [NSURLProtocol removePropertyForKey:JobsYTKConnectMarker inRequest:request];
    self.session = [NSURLSession sessionWithConfiguration:configuration delegate:self delegateQueue:nil];
    @jobs_weakify(self)
    self.task = [self.session dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        @jobs_strongify(self)
        if (!self) {
            return;
        }
        dispatch_async(self.transportQueue, ^{
            if (self.finished) {
                return;
            }
            if (error) {
                [self finishWithError:error];
                return;
            }
            if (!self.didConnect || ![response isKindOfClass:NSHTTPURLResponse.class]) {
                [self failWithMessage:@"The public response did not arrive through the CONNECT tunnel."];
                return;
            }
            NSHTTPURLResponse *echo = (NSHTTPURLResponse *)response;
            NSMutableDictionary *headers = echo.allHeaderFields.mutableCopy;
            for (NSString *name in headers.allKeys) {
                if ([name caseInsensitiveCompare:JobsYTKConnectStatusHeader] == NSOrderedSame) {
                    [headers removeObjectForKey:name];
                }
            }
            headers[JobsYTKConnectStatusHeader] = @"200";
            NSHTTPURLResponse *result = [[NSHTTPURLResponse alloc] initWithURL:echo.URL statusCode:echo.statusCode
                                                                 HTTPVersion:nil headerFields:headers];
            [self closeTransport];
            [self.client URLProtocol:self didReceiveResponse:result cacheStoragePolicy:NSURLCacheStorageNotAllowed];
            if (data.length) {
                [self.client URLProtocol:self didLoadData:data];
            }
            [self.client URLProtocolDidFinishLoading:self];
        });
    }];
    [self.task resume];
}

-(void)URLSession:(NSURLSession *)session
              task:(NSURLSessionTask *)task
willPerformHTTPRedirection:(NSHTTPURLResponse *)response
        newRequest:(NSURLRequest *)request
 completionHandler:(void (^)(NSURLRequest * _Nullable))completionHandler{
    // 只转发固定回显路径，重定向由外层展示。
    completionHandler(nil);
}

-(void)closeTransport{
    if (self.finished) {
        return;
    }
    self.finished = YES;
    if (self.deadline) {
        dispatch_source_cancel(self.deadline);
        self.deadline = nil;
    }
    if (self.listener) {
        nw_listener_cancel(self.listener);
        self.listener = nil;
    }
    if (self.clientSocket) {
        nw_connection_cancel(self.clientSocket);
        self.clientSocket = nil;
    }
    if (self.upstreamSocket) {
        nw_connection_cancel(self.upstreamSocket);
        self.upstreamSocket = nil;
    }
    [self.session invalidateAndCancel];
    self.session = nil;
    self.task = nil;
}

-(void)finishWithError:(NSError *)error{
    if (self.finished) {
        return;
    }
    [self closeTransport];
    [self.client URLProtocol:self didFailWithError:error];
}

-(void)failWithMessage:(NSString *)message{
    [self finishWithError:[NSError errorWithDomain:JobsYTKDemoErrorDomain
                                              code:2
                                          userInfo:@{NSLocalizedDescriptionKey: message}]];
}

@end

void JobsYTKDemoInstallConnectTransport(NSURLSessionConfiguration *configuration) {
    NSMutableArray<Class> *classes = configuration.protocolClasses.mutableCopy ?: NSMutableArray.array;
    if (![classes containsObject:JobsYTKConnectProtocol.class]) {
        [classes insertObject:JobsYTKConnectProtocol.class atIndex:0];
        configuration.protocolClasses = classes;
    }
}


NSString *JobsYTKDemoVerbName(JobsYTKDemoVerb verb) {
    NSArray<NSString *> *methods = @[@"GET", @"POST", @"PUT", @"DELETE", @"PATCH", @"HEAD", @"OPTIONS", @"CONNECT", @"TRACE"];
    if (verb < 0 || verb >= (NSInteger)methods.count) {
        return @"";
    }
    return methods[(NSUInteger)verb];
}

NSString *JobsYTKDemoEndpointDescription(JobsYTKDemoVerb verb) {
    if (verb == JobsYTKDemoVerbCONNECT) {
        return [NSString stringWithFormat:@"CONNECT %@ → GET %@/{stage}",
                                          JobsYTKConnectAuthority, JobsYTKDemoBaseURL];
    }
    return [NSString stringWithFormat:@"%@ %@/{stage}", JobsYTKDemoVerbName(verb), JobsYTKDemoBaseURL];
}

static BOOL JobsYTKDemoUsesJSON(JobsYTKDemoVerb verb) {
    return verb == JobsYTKDemoVerbPOST || verb == JobsYTKDemoVerbPUT || verb == JobsYTKDemoVerbPATCH;
}

static NSDictionary<NSString *, id> *JobsYTKDemoResponseJSON(NSData *data) {
    if (data.length == 0 || data.length > 64 * 1024) {
        return nil;
    }
    id json = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
    return [json isKindOfClass:NSDictionary.class] ? json : nil;
}

static NSDictionary<NSString *, NSString *> *JobsYTKDemoResponseHeaders(NSDictionary *headers) {
    NSMutableDictionary<NSString *, NSString *> *result = NSMutableDictionary.dictionary;
    [headers enumerateKeysAndObjectsUsingBlock:^(id key, id value, BOOL *stop) {
        NSString *name = [key description];
        NSString *normalized = name.lowercaseString;
        if ([normalized isEqualToString:@"set-cookie"] || [normalized isEqualToString:@"cookie"] ||
            [normalized isEqualToString:@"authorization"] || [normalized isEqualToString:@"proxy-authorization"] ||
            [name caseInsensitiveCompare:JobsYTKConnectStatusHeader] == NSOrderedSame) {
            return;
        }
        result[name] = [value description];
    }];
    return result.copy;
}

@interface JobsYTKDemoEchoRequest : YTKRequest

Prop_assign()JobsYTKDemoVerb verb;
Prop_copy()NSString *stage;
Prop_copy()NSString *input;
Prop_copy()NSString *inputSource;
Prop_assign()NSTimeInterval startedAt;
Prop_assign()NSTimeInterval finishedAt;
Prop_strong()NSError *failure;

-(instancetype)initWithVerb:(JobsYTKDemoVerb)verb
                       stage:(NSString *)stage
                       input:(NSString *)input
                 inputSource:(NSString *)inputSource;

@end

@implementation JobsYTKDemoEchoRequest

-(instancetype)initWithVerb:(JobsYTKDemoVerb)verb
                       stage:(NSString *)stage
                       input:(NSString *)input
                 inputSource:(NSString *)inputSource{
    self = [super init];
    if (self) {
        _verb = verb;
        _stage = stage.copy;
        _input = input.copy;
        _inputSource = inputSource.copy;
    }
    return self;
}

-(NSString *)requestUrl{
    return [NSString stringWithFormat:@"%@/%@", JobsYTKDemoBaseURL, self.stage];
}

-(NSTimeInterval)requestTimeoutInterval{
    return self.verb == JobsYTKDemoVerbCONNECT ? 20 : 12;
}

-(YTKResponseSerializerType)responseSerializerType{
    return YTKResponseSerializerTypeHTTP;
}

-(NSURLRequest *)buildCustomUrlRequest{
    NSURLComponents *components = [NSURLComponents componentsWithString:self.requestUrl];
    BOOL useJSON = JobsYTKDemoUsesJSON(self.verb);
    if (!useJSON) {
        components.queryItems = @[[NSURLQueryItem queryItemWithName:@"input" value:self.input]];
    }

    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:components.URL
                                                           cachePolicy:NSURLRequestReloadIgnoringLocalCacheData
                                                       timeoutInterval:self.requestTimeoutInterval];
    if (self.verb == JobsYTKDemoVerbCONNECT) {
        request.HTTPMethod = @"GET";
        [NSURLProtocol setProperty:@YES forKey:JobsYTKConnectMarker inRequest:request];
    } else {
        request.HTTPMethod = JobsYTKDemoVerbName(self.verb);
    }
    request.HTTPShouldHandleCookies = NO;
    [request setValue:@"application/json" forHTTPHeaderField:@"Accept"];
    [request setValue:@"no-store" forHTTPHeaderField:@"Cache-Control"];
    if (useJSON) {
        request.HTTPBody = [NSJSONSerialization dataWithJSONObject:@{@"input": self.input} options:0 error:NULL];
        [request setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    }
    return request;
}

-(void)start{
    self.startedAt = NSProcessInfo.processInfo.systemUptime;
    [super start];
}

-(void)requestCompleteFilter{
    [super requestCompleteFilter];
    self.finishedAt = NSProcessInfo.processInfo.systemUptime;
}

-(void)requestFailedFilter{
    [super requestFailedFilter];
    self.finishedAt = NSProcessInfo.processInfo.systemUptime;
    self.failure = self.error;
}

@end

static void JobsYTKDemoForwardResponse(JobsYTKDemoEchoRequest *first, JobsYTKDemoEchoRequest *second) {
    NSDictionary<NSString *, id> *json = JobsYTKDemoResponseJSON(first.responseData);
    id echoed = json[@"json"];
    if (![echoed isKindOfClass:NSDictionary.class]) {
        echoed = json[@"args"];
    }
    id value = [echoed isKindOfClass:NSDictionary.class] ? echoed[@"input"] : nil;
    if ([value isKindOfClass:NSString.class] && [value length] > 0 && [value length] <= 512) {
        second.input = value;
        second.inputSource = @"response.echo";
        return;
    }

    NSString *date = [first.response valueForHTTPHeaderField:@"Date"];
    if (date.length > 0 && date.length <= 512) {
        second.input = date;
        second.inputSource = @"response.headers.Date";
        return;
    }
    second.input = [NSString stringWithFormat:@"%ld", (long)first.responseStatusCode];
    second.inputSource = @"response.status";
}

static NSDictionary<NSString *, id> *JobsYTKDemoSnapshot(JobsYTKDemoEchoRequest *request) {
    BOOL started = request.startedAt > 0;
    NSString *state = @"notStarted";
    if (request.finishedAt > 0) {
        state = request.failure ? @"failed" : @"finished";
    } else if (started) {
        state = @"stopped";
    }

    NSMutableDictionary<NSString *, id> *json = [JobsYTKDemoResponseJSON(request.responseData) mutableCopy];
    [json removeObjectForKey:@"origin"];
    if ([json[@"headers"] isKindOfClass:NSDictionary.class]) {
        json[@"headers"] = JobsYTKDemoResponseHeaders(json[@"headers"]);
    }
    NSData *safeJSON = json ? [NSJSONSerialization dataWithJSONObject:json
                                                            options:NSJSONWritingPrettyPrinted | NSJSONWritingSortedKeys
                                                              error:NULL] : nil;
    NSString *body = safeJSON ? [[NSString alloc] initWithData:safeJSON encoding:NSUTF8StringEncoding] : request.responseString;
    if (body.length > JobsYTKDemoPreviewLength) {
        NSRange range = [body rangeOfComposedCharacterSequencesForRange:NSMakeRange(0, JobsYTKDemoPreviewLength)];
        body = [[body substringWithRange:range] stringByAppendingString:@"…"];
    }

    NSTimeInterval end = request.finishedAt > 0 ? request.finishedAt : NSProcessInfo.processInfo.systemUptime;
    NSMutableDictionary<NSString *, id> *snapshot = [@{
        @"phase": request.stage,
        @"method": JobsYTKDemoVerbName(request.verb),
        @"url": (request.originalRequest.URL ?: request.buildCustomUrlRequest.URL).absoluteString ?: @"",
        @"state": state,
        @"status": request.responseStatusCode > 0 ? @(request.responseStatusCode) : NSNull.null,
        @"request": @{@"input": request.input, @"inputSource": request.inputSource},
        @"responseHeaders": JobsYTKDemoResponseHeaders(request.responseHeaders),
        @"responseBody": body ?: @"",
        @"elapsedMS": started ? @(llround((end - request.startedAt) * 1000.0)) : NSNull.null
    } mutableCopy];
    if (request.verb == JobsYTKDemoVerbCONNECT) {
        NSString *status = [request.response valueForHTTPHeaderField:JobsYTKConnectStatusHeader];
        snapshot[@"tunnel"] = @{@"authority": JobsYTKConnectAuthority,
                                  @"status": status.integerValue > 0 ? @(status.integerValue) : NSNull.null};
    }
    if (request.failure) {
        snapshot[@"error"] = @{
            @"domain": request.failure.domain,
            @"code": @(request.failure.code),
            @"message": request.failure.localizedDescription
        };
    }
    return snapshot.copy;
}

@interface JobsYTKDemoRun () <YTKChainRequestDelegate, YTKBatchRequestDelegate>

Prop_strong()YTKChainRequest *chain;
Prop_strong()YTKBatchRequest *batch;
Prop_copy()NSArray<JobsYTKDemoEchoRequest *> *requests;
Prop_copy()JobsYTKDemoCompletion completion;

-(void)finishWithError:(NSError *)error;

@end

@implementation JobsYTKDemoRun

-(jobsByVoidBlock)cancel{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        self.completion = nil;
        [self.chain stop];
        [self.batch stop];
        self.chain = nil;
        self.batch = nil;
        self.requests = nil;
    };
}

-(void)finishWithError:(NSError *)error{
    JobsYTKDemoCompletion completion = self.completion;
    if (!completion) {
        return;
    }
    NSMutableArray<NSDictionary<NSString *, id> *> *results = [NSMutableArray arrayWithCapacity:self.requests.count];
    for (JobsYTKDemoEchoRequest *request in self.requests) {
        [results addObject:JobsYTKDemoSnapshot(request)];
    }
    self.completion = nil;
    self.chain = nil;
    self.batch = nil;
    self.requests = nil;
    completion(results.copy, error);
}

-(void)chainRequestFinished:(YTKChainRequest *)chainRequest{
    [self finishWithError:nil];
}

-(void)chainRequestFailed:(YTKChainRequest *)chainRequest failedBaseRequest:(YTKBaseRequest *)request{
    [self finishWithError:request.error];
}

-(void)batchRequestFinished:(YTKBatchRequest *)batchRequest{
    [self finishWithError:nil];
}

-(void)batchRequestFailed:(YTKBatchRequest *)batchRequest{
    [self finishWithError:batchRequest.failedRequest.error];
}

@end

typedef JobsYTKDemoEchoRequest *(^JobsYTKDemoRequestByVerb)(JobsYTKDemoVerb verb);

@implementation JobsYTKDemoService

/// 演示读取与查询字符串回显。
+(JobsYTKDemoEchoRequest *)makeGETRequestForStage:(NSString *)stage
                                             input:(NSString *)input
                                            source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbGET
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示 JSON 请求体创建语义。
+(JobsYTKDemoEchoRequest *)makePOSTRequestForStage:(NSString *)stage
                                              input:(NSString *)input
                                             source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbPOST
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示完整替换语义，输入通过 JSON 请求体发送。
+(JobsYTKDemoEchoRequest *)makePUTRequestForStage:(NSString *)stage
                                             input:(NSString *)input
                                            source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbPUT
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示删除语义，输入通过查询参数发送。
+(JobsYTKDemoEchoRequest *)makeDELETERequestForStage:(NSString *)stage
                                                input:(NSString *)input
                                               source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbDELETE
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示部分修改语义，输入通过 JSON 请求体发送。
+(JobsYTKDemoEchoRequest *)makePATCHRequestForStage:(NSString *)stage
                                               input:(NSString *)input
                                              source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbPATCH
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示读取状态和响应头。
+(JobsYTKDemoEchoRequest *)makeHEADRequestForStage:(NSString *)stage
                                              input:(NSString *)input
                                             source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbHEAD
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示查询服务公开的请求方法。
+(JobsYTKDemoEchoRequest *)makeOPTIONSRequestForStage:(NSString *)stage
                                                 input:(NSString *)input
                                                source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbOPTIONS
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 通过真实 CONNECT 隧道读取固定公开接口的 HTTPS 回显。
+(JobsYTKDemoEchoRequest *)makeCONNECTRequestForStage:(NSString *)stage
                                                 input:(NSString *)input
                                                source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbCONNECT
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

/// 演示固定公开源站允许的请求回显，发送的内容为演示值。
+(JobsYTKDemoEchoRequest *)makeTRACERequestForStage:(NSString *)stage
                                               input:(NSString *)input
                                              source:(NSString *)source{
    return [JobsYTKDemoEchoRequest.alloc initWithVerb:JobsYTKDemoVerbTRACE
                                               stage:stage
                                               input:input
                                         inputSource:source];
}

+(JobsYTKDemoEchoRequest *)makeRequestForVerb:(JobsYTKDemoVerb)verb
                                       stage:(NSString *)stage
                                       input:(NSString *)input
                                      source:(NSString *)source{
    switch (verb) {
        /// GET。
        case JobsYTKDemoVerbGET:
            return [self makeGETRequestForStage:stage input:input source:source];
        /// POST。
        case JobsYTKDemoVerbPOST:
            return [self makePOSTRequestForStage:stage input:input source:source];
        /// PUT。
        case JobsYTKDemoVerbPUT:
            return [self makePUTRequestForStage:stage input:input source:source];
        /// DELETE。
        case JobsYTKDemoVerbDELETE:
            return [self makeDELETERequestForStage:stage input:input source:source];
        /// PATCH。
        case JobsYTKDemoVerbPATCH:
            return [self makePATCHRequestForStage:stage input:input source:source];
        /// HEAD。
        case JobsYTKDemoVerbHEAD:
            return [self makeHEADRequestForStage:stage input:input source:source];
        /// OPTIONS。
        case JobsYTKDemoVerbOPTIONS:
            return [self makeOPTIONSRequestForStage:stage input:input source:source];
        /// CONNECT。
        case JobsYTKDemoVerbCONNECT:
            return [self makeCONNECTRequestForStage:stage input:input source:source];
        /// TRACE。
        case JobsYTKDemoVerbTRACE:
            return [self makeTRACERequestForStage:stage input:input source:source];
    }
    return nil;
}

+(JobsYTKDemoRequestByVerb)makeRelayFirstRequest{
    return ^JobsYTKDemoEchoRequest *(JobsYTKDemoVerb verb) {
        return [self makeRequestForVerb:verb stage:@"relay-1" input:@"jobs-relay-demo" source:@"demo"];
    };
}

+(JobsYTKDemoRequestByVerb)makeRelaySecondRequest{
    return ^JobsYTKDemoEchoRequest *(JobsYTKDemoVerb verb) {
        return [self makeRequestForVerb:verb stage:@"relay-2" input:@"" source:@"pending"];
    };
}

+(JobsYTKDemoRequestByVerb)makeParallelARequest{
    return ^JobsYTKDemoEchoRequest *(JobsYTKDemoVerb verb) {
        return [self makeRequestForVerb:verb stage:@"parallel-A" input:@"jobs-demo-A" source:@"demo"];
    };
}

+(JobsYTKDemoRequestByVerb)makeParallelBRequest{
    return ^JobsYTKDemoEchoRequest *(JobsYTKDemoVerb verb) {
        return [self makeRequestForVerb:verb stage:@"parallel-B" input:@"jobs-demo-B" source:@"demo"];
    };
}

+(JobsYTKDemoRun *)runRelayForVerb:(JobsYTKDemoVerb)verb
                       completion:(JobsYTKDemoCompletion)completion{
    JobsYTKDemoRun *run = JobsYTKDemoRun.new;
    run.completion = completion;
    if (!JobsYTKDemoVerbName(verb).length) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [run finishWithError:[NSError errorWithDomain:JobsYTKDemoErrorDomain code:1 userInfo:nil]];
        });
        return run;
    }

    JobsYTKDemoEchoRequest *first = self.makeRelayFirstRequest(verb);
    JobsYTKDemoEchoRequest *second = self.makeRelaySecondRequest(verb);
    run.requests = @[first, second];
    run.chain = YTKChainRequest.new;
    run.chain.delegate = run;
    [run.chain addRequest:first callback:^(YTKChainRequest *chain, YTKBaseRequest *request) {
        JobsYTKDemoForwardResponse((JobsYTKDemoEchoRequest *)request, second);
    }];
    [run.chain addRequest:second callback:nil];
    dispatch_async(dispatch_get_main_queue(), ^{
        [run.chain start];
    });
    return run;
}

+(JobsYTKDemoRun *)runParallelForVerb:(JobsYTKDemoVerb)verb
                          completion:(JobsYTKDemoCompletion)completion{
    JobsYTKDemoRun *run = JobsYTKDemoRun.new;
    run.completion = completion;
    if (!JobsYTKDemoVerbName(verb).length) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [run finishWithError:[NSError errorWithDomain:JobsYTKDemoErrorDomain code:1 userInfo:nil]];
        });
        return run;
    }
    JobsYTKDemoEchoRequest *first = self.makeParallelARequest(verb);
    JobsYTKDemoEchoRequest *second = self.makeParallelBRequest(verb);
    run.requests = @[first, second];
    run.batch = [YTKBatchRequest.alloc initWithRequestArray:run.requests];
    run.batch.delegate = run;
    dispatch_async(dispatch_get_main_queue(), ^{
        [run.batch start];
    });
    return run;
}

@end
