# frozen_string_literal: true

# main 的逻辑组件按宿主源码归组，编译归属仍由 Xcode 工程决定。
# JobsWallet、LMJDropdownMenuExtra、RACExtra、ZMJCellExtra 仅有手工第三方目录，不注册为自建组件。
module JobsMainSources
  MIX = 'Libs/OCBaseConfig/JobsMixFunc'
  UI = 'Libs/JobsOCBaseCustomizeUIKitCore'
  EXTRA = 'Libs/JobsOCBaseCustomize3rdCore'
  OBJECT = "#{UI}/NSObject/BaseObject"
  CATEGORY = "#{UI}/NSObject/NSObject+Category"
  DEFS = 'Libs/OCBaseConfig/JobsOCDefs'
  COMMON = 'JobsOCBaseConfigDemo/业务逻辑/Common'
  DEMO = 'JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表'
  BUSINESS = "#{DEMO}/Section@业务模块与页面"
  OTHER = "#{DEMO}/Section@补充资料与示例"
  DATABASE = "#{DEMO}/Demo@数据库"

  module_function

  def paths(root, names)
    names.map { |name| "#{root}/#{name}" }
  end

  def entries
    modules = {}
    %w[
      FMDatabaseExtra JobsAsyncMediaGrid JobsAsyncUIKit JobsAvatarInitials JobsBasePopupView
      JobsBioKit JobsBitsMonitor JobsBluetooth JobsClockView JobsCountdownBtn JobsCryptography
      JobsCustomView JobsDebugPanel JobsDropDownListView JobsFiltrationView JobsFuseAnimation
      JobsHotLabel JobsIconfont JobsImageNumberView JobsImageRotation JobsLanMgr
      JobsLinkageMenuView JobsMediaGrid JobsMenuView JobsNavBar JobsOCCalendar JobsOCCallKit
      JobsOCComment JobsOCDeviceGuard JobsOCExcel JobsOCGraphicCaptcha JobsOCKeyboardMgr
      JobsOCMarkdown JobsOCNumberStepper JobsOCOpen JobsOCPatch JobsOCSearcher
      JobsOCSkeletonView JobsOCSnowflake JobsOCSplash JobsOCStabilitySupport JobsOCTimerMgr
      JobsOCVideoRecorder JobsOCWebSocket JobsRandomUtils JobsScreenCapture
      JobsUploadingProgressView JobsViewNavigator
    ].each { |name| modules[name] = ["#{MIX}/#{name}"] }

    %w[FileFolderHandleTool JobsAppTools JobsMonitorNetwoking JobsNetWorkTools This].each do |name|
      modules[name] = ["#{OBJECT}/#{name}"]
    end
    %w[
      AFSecurityPolicy FSCalendar GKCustomNavigationBar HTMLDocument
      HXPhotoManager HXPhotoView IQKeyboardManager JXCategoryView MGSwipeTableCell
      MJRefresh Reachability SRWebSocket SZTextView WHToast YTKNetwork
    ].each { |name| modules["#{name}Extra"] = ["#{EXTRA}/#{name}"] }
    modules['BRPickerViewExtra'] = paths("#{EXTRA}/BRPickerView", %w[BRPickerStyle BRTextPickerView BRPickerViewExtra.h]) +
                                  ["#{CATEGORY}/NSObject+BRPickerView"]
    modules['ZFPlayerExtra'] = paths("#{EXTRA}/ZFPlayer", %w[ZFAVPlayerManager ZFDouYinControlView ZFIJKPlayerManager ZFPlayerExtra ZFPlayerExtras])
    modules['WHToastExtra'] << "#{CATEGORY}/NSObject+3rd/NSObject+WHToast"
    modules['YTKNetworkExtra'] << "#{COMMON}/网络请求/NSObject+YTKNetwork"
    modules['MJRefreshExtra'].concat(paths("#{UI}/UIViewController/UIViewController+Category/UIViewController+3rd/UIViewController+MJRefresh",
                                         %w[LOTAnimationMJRefreshFooter LOTAnimationMJRefreshHeader]))

    modules.merge!(shared)
    modules.merge!(features)
    modules.merge!(embedded)
    modules.sort.to_h
  end

  # UIKit 通用分类分散在各系统类型下。只收录所属类别，避免整棵目录吞入 BaseUI、DSL 和其他组件。
  def categories
    paths(UI, %w[
      JobsByOCPods.h UIKits.h JobsBaseCustomizeUIKitCoreHeader.h
      CAAnimation CABasicAnimation CALayer CAPropertyAnimation NSArray/NSArray+Category/NSArray+Extra
      NSBundle NSCache NSData/NSData+Extra NSDate NSDateFormatter NSDictionary NSFormatter
      NSMutableArray NSMutableDictionary NSMutableSet NSNotificationCenter NSNumber NSPointerArray
      NSString/NSString+CAAnimation NSString/NSString+CALayer NSString/NSString+CIFilter
      NSString/NSString+Debug NSString/NSString+Sys NSString/NSString+Toast NSURL/NSURL+Category/NSURL+Extra
      NSURLRequest NSUserDefaults NSValue PDFDocument UIActivityIndicatorView UIBezierPath/UIBezierPath+Extra
      UIButtonConfiguration UICollectionViewCell/UICollectionViewCell+Category
      UIColor/UIColor+Category/UIColor+Extra UIContextMenuInteraction UIFont/UIFont+Extra
      UIGestureRecognizer/UIGestureRecognizer+Extra UIImage/UIImage+Extra UIImpactFeedbackGenerator
      UINavigationController/UINavigationController+Category UIProgressView/UIProgressView+Category/UIProgressView+Extra
      UISlider UISwitch UITabBarController UITableViewCell/UITableViewCell+Category
      UITableViewHeaderFooterView/UITableViewHeaderFooterView+Category UITextItem
      UITextView/UITextView+Category/UITextView+IndicateWordLimit UITextView/UITextView+Extra
      UIView/UIView+Extra UIWindow UNNotificationRequest WKWebsiteDataStore
    ]) + {
      'NSObject' => %w[Algorithm ChangeAppicon Data DeployCell Extra Measure NSMutableParagraphStyle
                       Notification OpenURL Path PopViewToLogOut Queue RegularExpression Shake Sound
                       UIScrollViewDelegate UNUserNotificationCenterDelegate UserNotifications UsrInfo image],
      'NSString' => %w[Check Conversion Eomji FilteringSpecialCharacters Path Replace Statistics URL],
      'UIButton' => %w[Animation Extra FillColor ImageTitleSpacing JobsStepView Timer],
      'UICollectionView' => %w[Func JobsRegisterClass RegistrationTracking],
      'UIControl' => %w[Extra XY],
      'UIImage' => %w[Overlay SYS Tailor YBGIF],
      'UILabel' => %w[Gesture Measure Scroll],
      'UIScrollView' => %w[AnimationKit UIScrollViewProtocol],
      'UITableView' => %w[Extra RegisterClass WWFoldableTableView],
      'UITextField' => %w[Animation Extra Placeholder],
      'UIView' => %w[AOP Animation AutoSelfAdaptionSize BackgroundImage BackgroundLabel Chain EmptyData
                     Gradient JHGestureBlock Masonry Measure Navigator Refresh UIBackgroundConfig ZFPlayer]
    }.flat_map do |name, features|
      features.map { |suffix| "#{UI}/#{name}/#{name}+Category/#{name}+#{suffix}" }
    end
  end

  def shared
    {
      'JobsAppIconRibbon' => ['Libs/构建工具/JobsAppIconRibbon'],
      'JobsBlock' => ['Libs/OCBaseConfig/JobsBlock',
                      "#{CATEGORY}/NSObject+CallBackInfoByBlock/NSObject+CallBackInfoByBlock.h",
                      "#{CATEGORY}/NSObject+CallBackInfoByBlock/NSObject+CallBackInfoByBlock.m"],
      'JobsByOCPods' => categories,
      'JobsCallBackBlockDSL' => ["#{CATEGORY}/NSObject+CallBackInfoByBlock/JobsCallBackBlockDSL"],
      'JobsClass' => ["#{UI}/JobsClass.h", "#{CATEGORY}/NSObject+Class"],
      'JobsDeviceInfo' => ["#{UI}/JobsDeviceInfo.h"] + paths(CATEGORY, %w[NSObject+CurrentDevice NSObject+ID NSObject+SysInfo]),
      'JobsGetWindow' => ["#{MIX}/JobsGetWindow", "#{DEFS}/Core/JobsGetWindow"],
      'JobsMakes' => ["#{UI}/JobsMakes.h", "#{DEFS}/Support/UIKit/NSString/NSString+Extra"],
      'JobsOCDefs' => paths(DEFS, %w[JobsDefines.h Core/JobsDefines Core/JobsTheme Core/MacroDef_App Core/MacroDef_Others Core/MacroDef_Size Core/MacroDef_Sys]),
      'JobsOCProtocols' => ["#{UI}/BaseProtocol"],
      'JobsOCRuntimeKits' => [
        "#{MIX}/JobsWeakAssociation", "#{OBJECT}/JobsModel/Others/DynamicInvoke", "#{OBJECT}/JobsSEL_IMP",
        "#{CATEGORY}/NSObject+DynamicInvoke", "#{CATEGORY}/NSObject+RunrtimeGet"
      ],
      'JobsOCTimer' => ["#{OBJECT}/JobsTImer"],
      'JobsStringUtils' => ["#{MIX}/JobsStringUtils", "#{DEFS}/Core/JobsStringUtils.h"],
      'JobsTimeUtils' => ["#{CATEGORY}/NSObject+Time", "#{UI}/NSString/NSString+Category/NSString+Time"],
      'JobsOCDSL' => ['Libs/JobsOCDSL', "#{EXTRA}/Texture", "#{UI}/NSMutableParagraphStyle/NSMutableParagraphStyle+DSL",
                      "#{UI}/UIView/UIView+Category/UIView+Gesture", "#{UI}/UIButton/UIButton+Category/UIButton+SDWebImage",
                      "#{UI}/UIImageView/UIImageView+Category/UIImageView+SDWebImage"] +
        %w[UICollectionView UIControl UILabel UIProgressView UIScrollView UITableView UITextField UIView].map do |name|
          "#{UI}/#{name}/#{name}+Category/#{name}+DSL"
        end,
      'JobsBaseUI' => ["#{MIX}/Debug/DebugTools"] + paths(UI, %w[
        JobsBaseUI.h NSObject/BaseObject/JobsControlTarget NSObject/BaseObject/JobsKeychainHelper
        NSObject/BaseObject/JobsTuple UIButton/BaseButtoms UICollectionReusableView/BaseCollectionReusableView
        UICollectionReusableView/JobsHeaderFooterView UICollectionView/BaseCollectionView
        UICollectionViewCell/BaseCollectionViewCell UICollectionViewFlowLayout/BaseCollectionViewFlowLayout
        UIImageView/BaseImageView UILabel/BaseLabel UINavigationBar/BaseNavigationBar
        UINavigationController/BaseNavigationVC UIScrollView/BaseScrollView UITableView/BaseTableView
        UITableViewCell/JobsBaseTableViewCell UITableViewHeaderFooterView/UITableViewBaseHeaderFooterView
        UITextField/BaseTextField UITextView/BaseTextView UITextView/JobsTextView UIView/UIBaseView UIViewController/BaseVC
      ])
    }
  end

  # 登录注册的基类由 NSObject/BaseObject 提供，宿主没有编入 DoorInputView 下的旧副本。
  def door
    root = "#{MIX}/JobsAppDoor"
    inputs = "#{root}/登录注册模块公共件/View/输入框样式/DoorInputView"
    paths(root, %w[JobsAppDoor.h JobsAppDoorStyle2 Resource View ViewController
                   登录注册模块公共件/Resource 登录注册模块公共件/配置文件 登录注册模块公共件/View/JobsAppDoorLogoContentView]) +
      ["#{OBJECT}/JobsModel/输入框样式基类/JobsAppDoorInputViewBaseStyle",
       "#{inputs}/JobsAppDoorInputViewHeader.h", "#{inputs}/JobsDoorInputViewProtocol.h"] +
      (1..10).map { |number| "#{inputs}/输入框样式_#{number}" }
  end

  def features
    transition = "#{MIX}/JobsNavigationTransitionMgr"
    {
      'FDFullscreenPopGesture' => ["#{MIX}/手势滑动返回/UINavigationController+FDFullscreenPopGesture"],
      'JobsAPIs' => [
        "#{MIX}/JobsAPIs", "#{CATEGORY}/NSObject+DeviceIP",
        "#{COMMON}/网络请求/App 的所有网络请求Api/YTKNetwork.API/JobsBaseApi",
        "#{DEMO}/Demo@探究猿题库网络框架（YTKNetwork）/Api/UploadImageApi"
      ],
      'JobsAppDoor' => door,
      'JobsDebug' => ["#{MIX}/Debug/DebugLogDescription"],
      'JobsGestureLock' => paths("#{MIX}/GestureLock", %w[JobsGestureLock.h JobsGestureLockConfiguration JobsGestureLockIndicator JobsGestureLockResource JobsGestureLockStorage JobsGestureLockVC JobsGestureLockView]),
      'JobsLoadingImage' => ["#{UI}/UIImage/JobsLoadingImage.h", "#{MIX}/JobsLoadingImage"],
      'JobsLocker' => ["#{MIX}/JobsLocker/JobsLocker+Once", "#{MIX}/JobsLocker/JobsLockerUmbrella.h", "#{OBJECT}/JobsLocker"],
      'JobsNavigationTransitionMgr' => paths(transition, %w[JobsNavigationTransitionMgr JobsNavigationTransitionMgrHeader.h]),
      'JobsPresentTransitionMgr' => paths(transition, %w[JobsPresentTransitionMgr JobsPresentTransitionMgrHeader.h UIViewController+JobsPresentTransition]),
      'JobsOCRefresher' => ["#{UI}/UIScrollView/UIScrollView+Category/UIScrollView+JobsOCRefresher"],
      'JobsOCTools' => paths(MIX, %w[
        JobsOCTools.h CustomerContactStyle JobsAdNoticeView JobsOCCrashLog JobsPageTBV
        JobsShowNumView JobsStepView JobsTitleView01 JobsToggleView JobsUserHeaderDataChoice JobsWelcomeVC
        UITabBarCtr/JobsCustomTabBarCtr UITabBarCtr/UITabBarCtrExtra 图形验证码 在指定的y区间内滑动视图 广告或者公示弹出框
      ]),
      'JobsOCUILabelScrolling' => ["#{UI}/UILabel/UILabel+Category/UILabel+Scrolling"],
      'JobsProgressBar' => ["#{UI}/UIProgressView/JobsProgressBar"],
      'JobsRichTextUtils' => ["#{MIX}/JobsRichTextUtils", "#{UI}/NSAttributedString", "#{CATEGORY}/NSObject+RichText"],
      'JobsSuspend' => [
        "#{MIX}/JobsSuspend", "#{UI}/UIView/UIView+Category/UIView+SuspendView",
        "#{UI}/UIViewController/UIViewController+Category/UIViewController+Sys/UIViewController+SuspendBtn"
      ],
      'JobsTabBarCtrl' => ["#{MIX}/UITabBarCtr/JobsTabBarCtrl"],
      'JobsViewPush' => ["#{MIX}/JobsSideDrawer", "#{UI}/UIView/UIView+Category/UIView+JobsViewPush"],
      'SYSAlertControllerExtra' => ["#{CATEGORY}/NSObject+Alert/NSObject+SYSAlertController"],
      'TFPopupExtra' => ["#{CATEGORY}/NSObject+3rd/NSObject+TFPopup",
                         "#{UI}/UIViewController/UIViewController+Category/UIViewController+3rd/UIViewController+TFPopupView"],
      'UIBaseTextFieldDSL' => ["#{UI}/UITextField/UIBaseTextFieldDSL"]
    }
  end

  def embedded
    model = "#{COMMON}/JobsModel"
    list = "#{COMMON}/JobsOCEditableList"
    timer = "#{DEMO}/Section@Timer/Demo@JobsTimer"
    {
      'JobsContactIndex' => paths("#{BUSINESS}/Demo@联系人字母索引", %w[JobsContactIndexView JobsIndexedContactsViewController]),
      'JobsLuckyEnvelopeRain' => ["#{timer}/JobsLuckyEnvelopeRain"],
      'JobsMarqueeView' => ["#{timer}/JobsMarqueeView"],
      'JobsMobileDB' => ["#{DATABASE}/JobsMobileDB/JMDBDemoBridge"],
      'JobsModel' => ["#{MIX}/JobsModel"] + paths(model, %w[JobsModel.h DAO Json处理 UIKit数据束 富文本处理]) +
        paths("#{model}/3rd", %w[3rd.h BRStringPickerViewModel GTCaptcha4Model GTCaptcha4ResultModel HXPhotoPickerModel
                                MJRefreshConfigModel MasonryModel RACModel SDWebImageModel SPAlertControllerConfig SYSAlertControllerConfig]),
      'JobsModelDSL' => paths(model, %w[JobsModelDSL JobsModelDSL.h]),
      'JobsOCAudioRecorder' => ["#{OTHER}/录音与本地音频管理/Core/JobsOCAudioRecorder"],
      'JobsOCAvatarHistory' => ["#{BUSINESS}/Demo@头像伸缩与历史/JobsOCAvatarHistoryView"],
      'JobsOCCountryCodeCtrl' => ["#{OTHER}/Demo@JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrl"],
      'JobsOCEditableList' => ["#{list}/JobsOCEditableList.h"] + paths("#{list}/Core", %w[
        JobsOCEditableListModel JobsOCEditableListRowView JobsOCEditableListView JobsOCListAction JobsOCListDeleteConfirmation JobsOCListItem
      ]),
      'JobsOCListCellContextMenu' => ["#{list}/Core/JobsOCListCellContextMenuBuilder"],
      'JobsOCListCellSwipeActions' => ["#{list}/Core/JobsOCListCellSwipeActionsView"],
      'JobsOCMediaSourceSheet' => ["#{COMMON}/JobsOCMediaSourceSheet"],
      'JobsOCVoicePlayback' => paths("#{BUSINESS}/Demo@语音消息与倍速播放", %w[JobsOCVoicePlaybackBar JobsOCVoiceWaveformView]),
      'JobsObjectBox' => paths("#{DATABASE}/ObjectBox", %w[Model Store]),
      'JobsRustOCR' => paths("#{DEMO}/Demo@RustOCR/SDK/JobsRustOCR", %w[Core Resource])
    }
  end
end
