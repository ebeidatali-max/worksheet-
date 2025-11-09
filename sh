<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ورقة عمل: التصنيف والقراءة الصوتية المتقدمة</title>
    
    <style>
        /* ------------------------------------------- */
        /* التنسيق الأساسي للصفحة */
        /* ------------------------------------------- */
        body {
            font-family: 'Arial', Tahoma, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
            color: #333;
        }

        .worksheet-container {
            width: 21cm; /* عرض ورقة A4 */
            min-height: 29.7cm;
            margin: 0 auto;
            padding: 30px;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border: 1px solid #ccc;
        }

        /* ------------------------------------------- */
        /* تنسيقات ورقة العمل */
        /* ------------------------------------------- */
        .header h1 {
            color: #007bff; /* لون أزرق جديد */
            text-align: center;
            border-bottom: 3px solid #007bff;
            padding-bottom: 10px;
            font-size: 28pt;
            margin-bottom: 5px;
        }

        .header h2 {
            text-align: center;
            color: #666;
            font-size: 18pt;
            margin-top: 0;
            margin-bottom: 20px;
        }

        .info-box {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            font-size: 14pt;
        }

        .info-box span {
            border-bottom: 1px dashed #333;
            padding: 0 50px;
        }

        .instructions {
            background-color: #e6f7ff;
            border: 2px solid #b3e0ff;
            padding: 15px;
            margin-bottom: 30px;
            font-size: 16pt;
            font-weight: bold;
            color: #004d99;
        }
        
        .instructions p {
             margin: 0;
        }

        .classification-section {
            margin-bottom: 35px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        .classification-section h3 {
            font-size: 18pt;
            color: #007bff;
            border-bottom: 1px dashed #ddd;
            padding-bottom: 5px;
            margin-top: 0;
        }

        .item-group {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            gap: 15px;
            margin-top: 15px;
            border: 2px solid #eee;
            padding: 15px;
            border-radius: 5px;
        }

        /* تنسيق عنصر الكلمة */
        .item {
            width: 120px;
            height: 60px;
            border: 3px solid #ccc;
            border-radius: 8px;
            text-align: center;
            line-height: 60px;
            font-size: 18pt;
            font-weight: bold;
            background-color: #f9f9f9;
            cursor: pointer; /* للإشارة إلى أنه قابل للنقر للقراءة */
            transition: background-color 0.2s;
        }

        .item:hover {
            background-color: #e0e0e0;
        }
        
        /* ------------------------------------------- */
        /* أزرار التحكم (الطباعة والتحميل) */
        /* ------------------------------------------- */
        .controls {
            text-align: center;
            margin-top: 20px;
            margin-bottom: 10px;
        }

        .control-button {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            margin: 0 10px;
            border: none;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        #print-button {
            background-color: #4CAF50;
            color: white;
        }

        #print-button:hover {
            background-color: #45a049;
        }

        #download-button {
            background-color: #007bff;
            color: white;
        }

        #download-button:hover {
            background-color: #0056b3;
        }

        /* ------------------------------------------- */
        /* Media Query لتنسيق الطباعة */
        /* ------------------------------------------- */
        @media print {
            body { background-color: #fff; padding: 0; }
            .worksheet-container { box-shadow: none; border: none; width: 100%; min-height: auto; padding: 0; }
            .controls, .header h2 { display: none; } /* إخفاء أزرار التحكم */
            .item { 
                border: 2px solid #333; 
                cursor: default; /* إزالة شكل المؤشر عند الطباعة */
                background-color: #fff;
            }
        }
    </style>
</head>
<body>

    <div class="worksheet-container">
        
        <div class="header">
            <h1>ورقة عمل التصنيف (المستوى المتقدم)</h1>
            <h2>الفئة العمرية: 10 - 12 سنة (اضغط على الكلمة الغريبة)</h2>
        </div>

        <div class="info-box">
            <p><strong>الاسم:</strong> <span></span></p>
            <p><strong>التاريخ:</strong> <span></span></p>
        </div>

        <div class="instructions">
            <p>تعليمات: انظر إلى الكلمات في كل سطر. **ضع علامة (X)** على الكلمة التي **لا تنتمي** إلى المجموعة (الكلمة الغريبة).</p>
            <p style="margin-top: 10px; color: #cc0000;">**مساعدة:** اضغط على أي كلمة لقراءتها صوتياً.</p>
        </div>

        <div class="classification-section">
            <h3>المجموعة 1: أدوات منزلية</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">كرسي</div>
                <div class="item" onclick="readWord(this.innerText)">طاولة</div>
                <div class="item" onclick="readWord(this.innerText)">سرير</div>
                <div class="item" onclick="readWord(this.innerText)">تفاحة</div>
            </div>
        </div>

        <div class="classification-section">
            <h3>المجموعة 2: وسائل المواصلات</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">باص</div>
                <div class="item" onclick="readWord(this.innerText)">طائرة</div>
                <div class="item" onclick="readWord(this.innerText)">قلم</div>
                <div class="item" onclick="readWord(this.innerText)">قطار</div>
            </div>
        </div>

        <div class="classification-section">
            <h3>المجموعة 3: المهن</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">معلم</div>
                <div class="item" onclick="readWord(this.innerText)">طبيب</div>
                <div class="item" onclick="readWord(this.innerText)">مهندس</div>
                <div class="item" onclick="readWord(this.innerText)">قفازات</div>
            </div>
        </div>
        
        <div class="classification-section">
            <h3>المجموعة 4: فواكه صيفية</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">بطيخ</div>
                <div class="item" onclick="readWord(this.innerText)">عنب</div>
                <div class="item" onclick="readWord(this.innerText)">برتقال</div>
                <div class="item" onclick="readWord(this.innerText)">توت</div>
            </div>
        </div>

        <div class="classification-section">
            <h3>المجموعة 5: أشكال هندسية</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">مربع</div>
                <div class="item" onclick="readWord(this.innerText)">دائرة</div>
                <div class="item" onclick="readWord(this.innerText)">مثلث</div>
                <div class="item" onclick="readWord(this.innerText)">أخضر</div>
            </div>
        </div>
        
        <div class="classification-section">
            <h3>المجموعة 6: الألوان</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">أزرق</div>
                <div class="item" onclick="readWord(this.innerText)">أحمر</div>
                <div class="item" onclick="readWord(this.innerText)">أصفر</div>
                <div class="item" onclick="readWord(this.innerText)">سيارة</div>
            </div>
        </div>
        
        <div class="classification-section">
            <h3>المجموعة 7: الملابس</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">قميص</div>
                <div class="item" onclick="readWord(this.innerText)">بنطلون</div>
                <div class="item" onclick="readWord(this.innerText)">فستان</div>
                <div class="item" onclick="readWord(this.innerText)">شجرة</div>
            </div>
        </div>
        
        <div class="classification-section">
            <h3>المجموعة 8: حيوانات بحرية</h3>
            <div class="item-group">
                <div class="item" onclick="readWord(this.innerText)">حوت</div>
                <div class="item" onclick="readWord(this.innerText)">دلفين</div>
                <div class="item" onclick="readWord(this.innerText)">سمكة</div>
                <div class="item" onclick="readWord(this.innerText)">أسد</div>
            </div>
        </div>
        
    </div>

    <div class="controls">
        <button id="print-button" class="control-button" onclick="window.print()">🖨️ طباعة ورقة العمل</button>
        <button id="download-button" class="control-button" onclick="downloadWorksheet()">⬇️ تحميل كملف HTML</button>
    </div>

    <script>
        // دالة القراءة الصوتية لكلمة واحدة
        function readWord(word) {
            // التحقق من دعم المتصفح
            if ('speechSynthesis' in window) {
                // إلغاء أي قراءة سابقة لتجنب تداخل الأصوات
                window.speechSynthesis.cancel(); 

                const speech = new SpeechSynthesisUtterance(word);
                
                // محاولة اختيار صوت عربي لضمان النطق الصحيح
                const voices = window.speechSynthesis.getVoices();
                const arabicVoice = voices.find(voice => voice.lang.startsWith('ar'));
                
                if (arabicVoice) {
                    speech.voice = arabicVoice;
                } else {
                    speech.lang = 'ar-EG'; 
                }
                
                speech.rate = 0.8; // سرعة القراءة
                speech.pitch = 1;  // نغمة الصوت

                window.speechSynthesis.speak(speech);
            } else {
                console.log("متصفحك لا يدعم خاصية القراءة الصوتية.");
            }
        }
        
        // دالة تحميل ورقة العمل (HTML)
        function downloadWorksheet() {
            const htmlContent = document.documentElement.outerHTML;
            const blob = new Blob([htmlContent], { type: 'text/html;charset=utf-8' });
            const link = document.createElement('a');
            link.href = URL.createObjectURL(blob);
            link.download = 'ورقة_عمل_تصنيف_متقدم_صوتي.html';
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
        }
    </script>
</body>
</html>
