# 📘 Flutter GridView.builder Example

هذا المشروع يوضح كيفية استخدام **GridView.builder** في Flutter لعرض قائمة من البيانات بشكل شبكي (Grid).

---

## 📝 شرح الكود

1. **main.dart**
   - يحتوي على `main()` الذي يشغل التطبيق عبر `runApp(const MyApp())`.

2. **MyApp**
   - هو `StatelessWidget` مسؤول عن تهيئة التطبيق.
   - يستخدم `MaterialApp` مع:
     - `debugShowCheckedModeBanner: false` لإخفاء شريط الـ Debug.
     - `home: HomeScreen()` ليجعل الشاشة الرئيسية هي `HomeScreen`.

3. **HomeScreen**
   - هو `StatefulWidget` لأنه يعرض بيانات يمكن أن تتغير.
   - يحتوي على قائمة **mobiles** وهي عبارة عن List من Map فيها معلومات الهواتف:
     - `name`: اسم الموبايل.
     - `screen`: حجم الشاشة.
     - `cpu`: عدد الأنوية.

4. **واجهة المستخدم (UI)**
   - مبنية باستخدام `Scaffold` يحتوي على:
     - **AppBar** بعنوان: `"Dialog Test"`.
     - **Body**: عبارة عن `GridView.builder`:
       - `itemCount: mobiles.length` → عدد العناصر يعتمد على طول القائمة.
       - `gridDelegate: SliverGridDelegateWithFixedCrossAxisCount`:
         - `crossAxisCount: 2` → صفين أفقيين (عنصرين في كل صف).
         - `crossAxisSpacing: 5` و `mainAxisSpacing: 5` → مسافة بين العناصر.
       - `itemBuilder` يقوم ببناء عنصر واجهة (`ListTile`) لكل هاتف.

5. **ListTile**
   - `tileColor: Colors.blue` → خلفية زرقاء لكل عنصر.
   - `title` يعرض اسم الهاتف.
   - `subtitle` يعرض حجم الشاشة.
   - `trailing` يعرض عدد الأنوية للـ CPU.

---

## 📊 النتيجة المتوقعة
- شاشة تحتوي على AppBar.
- Grid مكون من عنصرين في كل صف.
- كل عنصر عبارة عن بطاقة (`ListTile`) تحتوي على:
  - الاسم (Title).
  - حجم الشاشة (Subtitle).
  - عدد الأنوية (Trailing).
