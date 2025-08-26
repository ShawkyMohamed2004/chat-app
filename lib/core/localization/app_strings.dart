class AppStrings {
  static bool _isArabic = true;

  static void updateLanguage(bool isArabic) {
    _isArabic = isArabic;
  }

  static bool get isArabic => _isArabic;

  // Common
  static String get appName => _isArabic ? 'الرئيسية' : 'Home';
  static String get welcome => _isArabic ? 'مرحباً' : 'Welcome';
  static String get settings => _isArabic ? 'الإعدادات' : 'Settings';
  static String get cancel => _isArabic ? 'إلغاء' : 'Cancel';
  static String get ok => _isArabic ? 'موافق' : 'OK';
  static String get save => _isArabic ? 'حفظ' : 'Save';
  static String get delete => _isArabic ? 'حذف' : 'Delete';
  static String get send => _isArabic ? 'إرسال' : 'Send';
  static String get search => _isArabic ? 'بحث' : 'Search';
  static String get loading => _isArabic ? 'جاري التحميل...' : 'Loading...';

  // Home Screen
  static String get noChatsYet =>
      _isArabic ? 'لا توجد محادثات حتى الآن' : 'No chats yet';
  static String get tapToStartChat => _isArabic
      ? 'اضغط على الزر أدناه لبدء محادثة جديدة'
      : 'Tap the button below to start a new chat';
  static String get newChat => _isArabic ? 'محادثة جديدة' : 'New Chat';
  static String get searchInChats =>
      _isArabic ? 'البحث في المحادثات...' : 'Search chats...';
  static String get noSearchResults =>
      _isArabic ? 'لا توجد نتائج بحث' : 'No search results';
  static String get newGroup => _isArabic ? 'مجموعة جديدة' : 'New Group';
  static String get newBroadcast =>
      _isArabic ? 'رسالة جماعية جديدة' : 'New Broadcast';
  static String get welcomeMessage => _isArabic
      ? 'ابدأ محادثة جديدة أو اختر من المحادثات الحالية'
      : 'Start a new chat or choose from current conversations';
  static String get contactInfo =>
      _isArabic ? 'معلومات جهة الاتصال' : 'Contact Info';

  // New Chat Dialog
  static String get startNewChat =>
      _isArabic ? 'بدء محادثة جديدة' : 'Start New Chat';
  static String get username => _isArabic ? 'اسم المستخدم' : 'Username';
  static String get email => _isArabic ? 'البريد الإلكتروني' : 'Email';
  static String get startChatting => _isArabic ? 'بدء المحادثة' : 'Start Chat';

  // Settings
  static String get profile => _isArabic ? 'البروفايل' : 'Profile';
  static String get language => _isArabic ? 'اللغة' : 'Language';
  static String get notifications => _isArabic ? 'الإشعارات' : 'Notifications';
  static String get privacy => _isArabic ? 'الخصوصية' : 'Privacy';
  static String get help => _isArabic ? 'المساعدة' : 'Help';
  static String get about => _isArabic ? 'حول التطبيق' : 'About App';
  static String get logout => _isArabic ? 'تسجيل الخروج' : 'Logout';
  static String get selectLanguage =>
      _isArabic ? 'اختر اللغة' : 'Select Language';
  static String get arabic => _isArabic ? 'العربية' : 'Arabic';
  static String get english => _isArabic ? 'English' : 'English';

  // Chat Screen
  static String get typeMessage =>
      _isArabic ? 'اكتب رسالة...' : 'Type a message...';
  static String get lastSeen => _isArabic ? 'آخر ظهور: الآن' : 'Last seen: now';
  static String get viewProfile => _isArabic ? 'عرض البروفايل' : 'View Profile';
  static String get sharedMedia =>
      _isArabic ? 'الوسائط المشتركة' : 'Shared Media';
  static String get muteNotifications =>
      _isArabic ? 'كتم الإشعارات' : 'Mute Notifications';
  static String get clearChat => _isArabic ? 'مسح المحادثة' : 'Clear Chat';
  static String get blockUser => _isArabic ? 'حظر' : 'Block';
  static String get clearChatConfirm => _isArabic
      ? 'هل أنت متأكد من مسح جميع الرسائل؟'
      : 'Are you sure you want to clear all messages?';

  // Group Screen
  static String get createGroup => _isArabic ? 'إنشاء' : 'Create';
  static String get groupName => _isArabic ? 'اسم المجموعة' : 'Group Name';
  static String get groupDescription =>
      _isArabic ? 'وصف المجموعة (اختياري)' : 'Group Description (Optional)';
  static String get members => _isArabic ? 'الأعضاء' : 'Members';
  static String get addMembers => _isArabic ? 'إضافة أعضاء' : 'Add Members';
  static String get addMember => _isArabic ? 'إضافة عضو' : 'Add Member';
  static String get selectedMembers =>
      _isArabic ? 'الأعضاء المحددين' : 'Selected Members';
  static String get pleaseEnterGroupName =>
      _isArabic ? 'يرجى إدخال اسم المجموعة' : 'Please enter group name';
  static String get pleaseAddMembers => _isArabic
      ? 'يرجى إضافة عضو واحد على الأقل'
      : 'Please add at least one member';
  static String get creatingGroup =>
      _isArabic ? 'جاري إنشاء المجموعة...' : 'Creating group...';

  // Broadcast Screen
  static String get recipients => _isArabic ? 'المستلمون' : 'Recipients';
  static String get addRecipients => _isArabic ? 'إضافة' : 'Add';
  static String get noRecipientsSelected =>
      _isArabic ? 'لم يتم تحديد أي مستلمين' : 'No recipients selected';
  static String get message => _isArabic ? 'الرسالة' : 'Message';
  static String get writeMessage =>
      _isArabic ? 'اكتب رسالتك هنا...' : 'Write your message here...';
  static String get addRecipient => _isArabic ? 'إضافة مستلم' : 'Add Recipient';
  static String get selectFromContacts =>
      _isArabic ? 'أو اختر من جهات الاتصال:' : 'Or select from contacts:';
  static String get pleaseWriteMessage =>
      _isArabic ? 'يرجى كتابة الرسالة' : 'Please write the message';
  static String get pleaseSelectRecipients => _isArabic
      ? 'يرجى تحديد مستلم واحد على الأقل'
      : 'Please select at least one recipient';
  static String get sendingMessage =>
      _isArabic ? 'جاري إرسال الرسالة...' : 'Sending message...';
  static String get messageSentTo =>
      _isArabic ? 'تم إرسال الرسالة إلى' : 'Message sent to';
  static String get recipients_ => _isArabic ? 'مستلمين' : 'recipients';

  // Chat Screen
  static String get image => _isArabic ? 'صورة' : 'Image';
  static String get video => _isArabic ? 'فيديو' : 'Video';
  static String get file => _isArabic ? 'ملف' : 'File';
  static String get location => _isArabic ? 'الموقع' : 'Location';
  static String get today => _isArabic ? 'اليوم' : 'Today';
  static String get yesterday => _isArabic ? 'أمس' : 'Yesterday';
  static String get clear => _isArabic ? 'مسح' : 'Clear';

  // Contact Profile Screen
  static String get call => _isArabic ? 'مكالمة' : 'Call';
  static String get videoCall => _isArabic ? 'فيديو' : 'Video';
  static String get messageContact => _isArabic ? 'رسالة' : 'Message';
  static String get info => _isArabic ? 'معلومات' : 'Info';
  static String get enable => _isArabic ? 'تفعيل' : 'Enable';
  static String get block => _isArabic ? 'حظر' : 'Block';
  static String get report => _isArabic ? 'إبلاغ' : 'Report';
  static String get lastSeenInfo =>
      _isArabic ? 'آخر ظهور: منذ 5 دقائق' : 'Last seen: 5 minutes ago';
  static String get onlineNow => _isArabic ? 'متصل الآن' : 'Online now';
  static String get mediaLinks =>
      _isArabic ? 'الوسائط والروابط والمستندات' : 'Media, Links & Documents';
  static String get items => _isArabic ? 'عنصر' : 'items';
  static String get muteNotificationsTitle =>
      _isArabic ? 'كتم الإشعارات' : 'Mute Notifications';
  static String get chatWallpaper =>
      _isArabic ? 'خلفية المحادثة' : 'Chat Wallpaper';

  // Default User Name
  static String get defaultUser => _isArabic ? 'مستخدم' : 'User';

  // Sample Contact Names for Broadcast
  static String get sampleContact1 => _isArabic ? 'أحمد محمد' : 'Ahmed Mohamed';
  static String get sampleContact2 => _isArabic ? 'فاطمة علي' : 'Fatma Ali';
  static String get sampleContact3 => _isArabic ? 'سارة حسن' : 'Sara Hassan';
  static String get sampleContact4 => _isArabic ? 'محمد أحمد' : 'Mohamed Ahmed';
}
