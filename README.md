# 🍽️ تطبيق قائمة مطعم ندى (Nada Restaurant Menu App)

---

## 📌 معلومات المشروع | Project Information

* **اسم الطالبة (Student Name):** ندى | Nada
* **اسم التطبيق (App Name):** قائمة مطعم ندى | Nada Restaurant Menu
* **فكرة التطبيق (App Idea):** تطبيق قائمة مطعم تفاعلي متكامل باللغة العربية مع دعم التصفح والبحث والسلة وحساب التكلفة وتأكيد الطلبات مع مؤقت زمني.
* **لغة التطبيق وواجهته (App Language & Direction):** اللغة العربية (من اليمين إلى اليسار - RTL Layout).

---

## 🇸🇦 القسم الأول: التوثيق باللغة العربية

### 1. فكرة التطبيق
تطبيق **مطعم ندى** هو تطبيق Flutter متكامل يتيح للمستخدمين استعراض أشهى المأكولات والأطباق المقسمة حسب الفئات (أطباق رئيسية، برجر، مقبلات، مشروبات، حلويات)، ومتابعة إضافة المنتجات إلى سلة الطلبات وتعديل كمياتها، ثم تأكيد الطلب واحتساب الرسوم الإضافية وتتبع حالة التوصيل مع عد تنازلي.

---

### 2. قائمة شاشات التطبيق (8 شاشات متكاملة)

1. **الشاشة الافتتاحية (Splash Screen):**
   * تعرض اسم التطبيق "مطعم ندى" واسم الطالبة "ندى | Nada" باللغة العربية والإنجليزية.
   * تحتوي على شعار متحرك (Animation) وتنتقل تلقائياً إلى شاشة تسجيل الدخول بعد 3 ثوانٍ.

2. **شاشة تسجيل الدخول (Login Screen):**
   * تسمح للمستخدم بتسجيل الدخول باستخدام اسم المستخدم وكلمة المرور.
   * تحفظ البيانات داخل الذاكرة (In-Memory).
   * تُظهر رسائل خطأ واضحة في الحالات الثلاث:
     * حقل فارغ.
     * اسم مستخدم مسجل مسبقاً.
     * بيانات دخول غير صحيحة.

3. **شاشة إنشاء حساب جديد (Register Screen):**
   * تتيح للمستخدم الجديد التسجيل بحفظ البيانات أثناء تشغيل التطبيق دون الحاجة لقاعدة بيانات خارجية.
   * تتحقق من عدم تكرار اسم المستخدم وتطابق كلمة المرور.

4. **شاشة أقسام المطعم والرئيسية (Categories & Home Screen - الشاشة 1):**
   * تعرض شريط ترحيبي بالطالبة والزائر، وأقسام المطعم الرئيسية بنظام الشبكة (Grid).
   * تحتوي على شريط بحث سريع وتصفية للأطباق النباتية.
   * تحتوي على قسم الأصناف الأكثر طلباً (Popular Items).
   * زر تبديل الوضع الليلي (Dark Mode) وأيقونة السلة مع عداد الأصناف.

5. **شاشة أصناف القسم المختار (Category Items Screen - الشاشة 2):**
   * تُنقل إليها بيانات القسم المختار (مثلاً: قسم البرجر أو الأطباق الرئيسية).
   * تعرض قائمة بالأطباق المتاحة تحت هذا القسم مع إمكانية البحث داخل القسم.

6. **شاشة تفاصيل الصنف (Item Details Screen - الشاشة 3):**
   * تُنقل إليها بيانات الصنف المختار (الصورة، الاسم، السعر، الوصف التفصيلي، السعرات الحرارية، وقت التحضير، والتقييم).
   * تحتوي على أزرار التحكم بالكمية (+ / -)، ومربع لإضافة ملاحظات خاصة بالطاهي.
   * زر إضافة إلى السلة مع رسالة تأكيد (SnackBar).

7. **شاشة سلة الطلبات (Cart Screen - الشاشة 4):**
   * تعرض الأصناف المضافة مع الكميات والأسعار المحدثة.
   * **الميزة الإضافية:** إظهار **رسالة تأكيد قبل الحذف (Delete Confirmation Dialog)** عند رغبة المستخدم في حذف أي صنف من السلة.
   * احتساب المجموع الفرعي، رسوم التوصيل، والمبلغ الإجمالي.

8. **شاشة ملخص وتأكيد الطلب (Order Summary & Tracking Screen - الشاشة 5):**
   * تعرض ملخص فاتورة الطلب، نموذج إدخال عنوان التوصيل ورقم الجوال، وطريقة الدفع (كاش / بطاقة).
   * عند تأكيد الطلب، تُفعل **مؤقت العد التنازلي (Countdown Timer)** الذي يحسب دقيقة بدقيقة وقت التوصيل المتوقع (30 دقيقة)، وتظهر بطاقة متابعة مراحل الطلب المتحركة.

---

### 3. الميزات الإضافية (Additional Features)

1. **مؤقت العد التنازلي التفاعلي (Countdown Timer):**
   * يحسب الوقت المتبقي لوصول الطلب بعد التأكيد بثوانٍ ودقائق حية ومباشرة.
2. **رسالة تأكيد قبل الحذف (Delete Confirmation Dialog):**
   * ظهور مربع حوار منبثق للتأكيد قبل إزالة أي صنف من سلة التسوق منعاً للحذف بالخطأ.
3. **البحث الحي والتصفية (Search & Filter):**
   * إمكانية البحث الفوري بالاسم أو الوصف، وتصفية الأطباق النباتية (Vegetarian Filter Chip).
4. **الوضع الليلي والنهاري (Dark & Light Mode Toggle):**
   * إمكانية التبديل بين الثيم المظلم والفتح بنقرة زر من الشريط العلوي.
5. **التأثيرات الحركية (Animations):**
   * حركات تكبير وظهور سلسة في الشاشة الافتتاحية وعند نجاح تأكيد الطلب.

---

## 🇬🇧 Section 2: English Documentation

### 1. App Idea
**Nada Restaurant Menu** is a feature-rich Flutter application crafted for browsing restaurant food categories, items, managing a shopping cart with real-time price calculation, and confirming orders with an active delivery countdown timer.

---

### 2. App Screens

1. **Splash Screen:** Displays app title "Nada Restaurant Menu" and student name "Nada | ندى" with smooth pulse animations.
2. **Login Screen:** Enables user authentication with in-memory state management and clear error validation popups (empty fields, unregistered user, wrong password).
3. **Register Screen:** Allows registration of new user accounts saved during runtime.
4. **Categories Screen (Screen 1):** Main dashboard showing categories, popular items, search & filter options, and theme toggle.
5. **Category Items Screen (Screen 2):** Lists menu items under a selected category, receiving data passed from the category screen.
6. **Item Details Screen (Screen 3):** Full preview of selected item (image, description, calories, prep time, rating, custom chef instructions, quantity selector).
7. **Cart Screen (Screen 4):** Shopping cart with quantity adjustment, price calculations, and a **Delete Confirmation Dialog** before item removal.
8. **Order Summary Screen (Screen 5):** Checkout form with payment selection, live **Delivery Countdown Timer**, and animated order progress steps.

---

### 3. Additional Features Summary
- **Live Search & Filter:** Instant item search and vegetarian filter option.
- **Delete Confirmation Dialog:** Warning alert modal before deleting cart items.
- **Delivery Countdown Timer:** Real-time countdown clock showing estimated arrival time.
- **Dark/Light Mode:** Toggleable theme mode across the entire app.
- **Animations:** Fluid visual transitions on splash screen and order placement.

---

## 📹 رابط فيديو التشغيل ومجلد اللقطات | Demo Video & Screenshots

**رابط فيديو التنفيذ**
[https://drive.google.com/file/d/1jYaDI8ZxVoOG3OjAXsxRnPCccvOLwOTN/view?usp=sharing]
- 
- 📸 **مجلد الصور (Screenshots Folder):** تجدون كافة لقطات الشاشات داخل مجلد `screenshots/` في الجذر الرئيسي للمشروع.


## 📹 Demo Video & Screenshots | فيديو التشغيل ولقطات الشاشة

### 🎬 Demo Video – فيديو تشغيل التطبيق

[Watch Demo Video](https://drive.google.com/file/d/1jYaDI8ZxVoOG3OjAXsxRnPCccvOLwOTN/view?usp=sharing)

### 📸 Application Screenshots – لقطات شاشة التطبيق

All application screenshots are available in the `screenshots/` directory.

#### 1. Splash Screen
![Splash Screen](screenshots/Screenshot_20261202_231220.png)

#### 2. Login Screen
![Login Screen](screenshots/Screenshot_20261202_231312.png)

#### 3. Register Screen
![Register Screen](screenshots/Screenshot_20261202_231332.png)

#### 4. Categories Screen
![Categories Screen](screenshots/Screenshot_20261202_231442.png)

#### 5. Category Items Screen
![Category Items Screen](screenshots/Screenshot_20261202_231650.png)

#### 6. Item Details Screen
![Item Details Screen](screenshots/Screenshot_20261202_231750.png)

#### 7. Shopping Cart Screen
![Shopping Cart Screen](screenshots/Screenshot_20261202_231810.png)

#### 8. Order Summary Screen
![Order Summary Screen](screenshots/Screenshot_20261202_231823.png)

#### 9. Additional Screenshot
![Screenshot 9](screenshots/Screenshot_20261202_231836.png)

#### 10. Additional Screenshot
![Screenshot 10](screenshots/Screenshot_20261202_231911.png)

#### 11. Additional Screenshot
![Screenshot 11](screenshots/Screenshot_20261202_231931.png)

#### 12. Additional Screenshot
![Screenshot 12](screenshots/Screenshot_20261202_232022.png)

#### 13. Additional Screenshot
![Screenshot 13](screenshots/Screenshot_20261202_232605.png)


---
**Made with ❤️ by Nada (ندى)**
