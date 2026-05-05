# ה׳לא׳ דייט של נאור ושחר

אפליקציית משחק שאלות קלילה בעברית לדייט/מפגש חברי.

## פתיחה מהירה במחשב אישי

### macOS (הכי קל)
1. הורד/י את התיקייה למחשב.
2. דאבל-קליק על `run.command`.
3. הדפדפן ייפתח אוטומטית בכתובת:
   `http://localhost:8000/index.html`

> אם macOS חוסם הרצה: קליק ימני על `run.command` → Open → Open.

### ידני (macOS / Linux / Windows עם Python)
1. פתח/י טרמינל בתיקייה של הפרויקט.
2. הרץ/י:
   ```bash
   python3 -m http.server 8000
   ```
3. פתח/י דפדפן ב:
   `http://localhost:8000/index.html`

## פתרון תקלות נפוצות
- אם קיבלת `404 File not found` — את/ה לא בתיקייה הנכונה.
- בדוק/י שיש `index.html` באותה תיקייה:
  ```bash
  ls
  ```
- אם פורט 8000 תפוס, הרץ/י:
  ```bash
  python3 -m http.server 8080
  ```
  ואז פתח/י `http://localhost:8080/index.html`.
