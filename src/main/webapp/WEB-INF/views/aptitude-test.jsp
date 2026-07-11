<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*" %>
<%
    List<Map<String,Object>> questions = new ArrayList<>();

    // ================= 50 Real Aptitude Questions =================

    questions.add(new HashMap<String,Object>() {{ put("question","1. Find the missing number: 2, 6, 12, 20, ?"); put("options", Arrays.asList("28","30","32","36")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","2. If A=1, B=2,... Z=26, what is the sum of CAT?"); put("options", Arrays.asList("24","26","32","35")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","3. Which number comes next: 1,1,2,3,5,?"); put("options", Arrays.asList("6","7","8","9")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","4. Find the odd one out: 2,3,5,9,11"); put("options", Arrays.asList("2","3","5","9")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","5. If 3 pencils cost 12 rupees, cost of 5 pencils?"); put("options", Arrays.asList("16","18","20","22")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","6. Find the missing letter: A, C, F, J, ?"); put("options", Arrays.asList("O","K","M","N")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","7. Simplify: 25% of 200"); put("options", Arrays.asList("50","40","45","60")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","8. 7, 14, 28, 56, ?"); put("options", Arrays.asList("112","64","98","100")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","9. Synonym of 'Happy'?"); put("options", Arrays.asList("Sad","Joyful","Angry","Tired")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","10. Antonym of 'Generous'?"); put("options", Arrays.asList("Kind","Mean","Nice","Friendly")); }});

    questions.add(new HashMap<String,Object>() {{ put("question","11. If 5 machines take 5 minutes to make 5 widgets, how long would 100 machines take to make 100 widgets?"); put("options", Arrays.asList("5 minutes","100 minutes","50 minutes","10 minutes")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","12. What is the next number in series: 3, 6, 12, 24, ?"); put("options", Arrays.asList("48","36","72","60")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","13. If all roses are flowers and some flowers fade quickly, can we say some roses fade quickly?"); put("options", Arrays.asList("Yes","No","Cannot be determined","All roses fade quickly")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","14. Find the odd one out: Mercury, Venus, Earth, Moon"); put("options", Arrays.asList("Mercury","Venus","Earth","Moon")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","15. A train 120 m long passes a pole in 10 seconds. Find its speed."); put("options", Arrays.asList("12 m/s","10 m/s","15 m/s","8 m/s")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","16. If 2 pencils cost 8 rupees, cost of 7 pencils?"); put("options", Arrays.asList("28","24","30","32")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","17. Next number in series: 2, 4, 8, 16, ?"); put("options", Arrays.asList("32","30","28","34")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","18. If John is taller than Mike and Mike is taller than Sam, who is tallest?"); put("options", Arrays.asList("John","Mike","Sam","Cannot determine")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","19. Find the missing number: 1, 4, 9, 16, ?"); put("options", Arrays.asList("25","20","21","24")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","20. If a cube has side 3 cm, volume is?"); put("options", Arrays.asList("27 cm³","9 cm³","18 cm³","36 cm³")); }});

    // Q21-Q50 Real Questions
    questions.add(new HashMap<String,Object>() {{ put("question","21. Find the next number: 5, 10, 20, 40, ?"); put("options", Arrays.asList("60","80","100","70")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","22. What is 15% of 200?"); put("options", Arrays.asList("20","25","30","35")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","23. If a+b=10 and a-b=4, find a?"); put("options", Arrays.asList("7","6","8","5")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","24. Find the missing letter: B, D, G, K, ?"); put("options", Arrays.asList("P","O","M","N")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","25. Next in series: 2, 5, 10, 17, ?"); put("options", Arrays.asList("24","26","25","27")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","26. Find the odd one out: Dog, Cat, Lion, Car"); put("options", Arrays.asList("Dog","Cat","Lion","Car")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","27. 12 workers can build a wall in 8 days. How many days will 6 workers take?"); put("options", Arrays.asList("12","16","10","8")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","28. Find the missing number: 2, 6, 18, 54, ?"); put("options", Arrays.asList("108","162","120","200")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","29. Simplify: 50 ÷ 0.5 + 20 × 2"); put("options", Arrays.asList("140","160","180","150")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","30. Synonym of 'Rapid'?"); put("options", Arrays.asList("Slow","Fast","Weak","Strong")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","31. Antonym of 'Scarce'?"); put("options", Arrays.asList("Rare","Abundant","Limited","Few")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","32. Next number: 1, 4, 9, 16, 25, ?"); put("options", Arrays.asList("36","30","35","32")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","33. Find the odd one out: Apple, Banana, Carrot, Mango"); put("options", Arrays.asList("Apple","Banana","Carrot","Mango")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","34. If 3x + 5 = 20, find x"); put("options", Arrays.asList("5","6","7","8")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","35. Find the missing number: 7, 14, 28, 56, ?"); put("options", Arrays.asList("112","100","108","120")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","36. What is 25% of 400?"); put("options", Arrays.asList("100","120","80","90")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","37. If 10 books cost $50, cost of 3 books?"); put("options", Arrays.asList("$15","$10","$20","$12")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","38. Next number in series: 2, 5, 11, 23, 47, ?"); put("options", Arrays.asList("95","93","100","97")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","39. Find the missing number: 3, 9, 27, ?"); put("options", Arrays.asList("81","72","90","84")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","40. If 4 pens cost $12, cost of 10 pens?"); put("options", Arrays.asList("$30","$25","$28","$32")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","41. Synonym of 'Difficult'?"); put("options", Arrays.asList("Hard","Easy","Weak","Strong")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","42. Antonym of 'Ancient'?"); put("options", Arrays.asList("Old","Modern","Historic","Medieval")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","43. Next number: 5, 10, 20, 40, ?"); put("options", Arrays.asList("80","100","60","90")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","44. Solve: 2/3 + 1/6 = ?"); put("options", Arrays.asList("5/6","3/4","4/5","2/5")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","45. Find the missing letter: D, G, J, M, ?"); put("options", Arrays.asList("P","O","Q","N")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","46. Next number in series: 1, 2, 4, 8, 16, ?"); put("options", Arrays.asList("32","30","36","40")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","47. If 7 workers take 14 days, 14 workers will take?"); put("options", Arrays.asList("7","14","10","8")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","48. Find the odd one out: Red, Blue, Green, Square"); put("options", Arrays.asList("Red","Blue","Green","Square")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","49. Solve: 12 × 3 - 6 ÷ 2 = ?"); put("options", Arrays.asList("33","34","36","32")); }});
    questions.add(new HashMap<String,Object>() {{ put("question","50. If x + 5 = 12, find x"); put("options", Arrays.asList("7","6","8","5")); }});

    request.setAttribute("questions", questions);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Aptitude Test | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #2563eb;
            --accent: #7c3aed;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body { background: var(--bg-light); padding-top: 90px; font-family: 'Segoe UI', sans-serif; }
        h2 { color: var(--primary); font-weight: 700; }
        .card { border-radius: 20px; box-shadow: 0 15px 30px rgba(0,0,0,0.1); margin-bottom: 25px; }
        .card-header { background: linear-gradient(90deg, var(--primary), var(--accent)); color: white; font-weight: 600; font-size: 1.1rem; }
        .form-check-label { font-weight: 500; }
        .btn-submit { background: linear-gradient(90deg, var(--primary), var(--accent)); color: white; border-radius: 30px; padding: 10px 30px; font-weight: 600; transition: 0.3s; }
        .btn-submit:hover { opacity: 0.9; color: white; }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-5">Aptitude Test (50 Questions)</h2>

    <form action="/aptitude-test/submit" method="post">
        <c:forEach var="q" items="${questions}" varStatus="status">
            <div class="card p-3">
                <div class="card-header">Q${status.index + 1}</div>
                <div class="card-body">
                    <p class="fw-semibold">${q.question}</p>
                    <c:forEach var="opt" items="${q.options}" varStatus="optStatus">
                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio"
                                   name="answers${status.index}"
                                   value="${optStatus.index}"
                                   id="q${status.index}_opt${optStatus.index}" required>
                            <label class="form-check-label" for="q${status.index}_opt${optStatus.index}">
                                ${opt}
                            </label>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:forEach>

        <div class="text-center mt-4 mb-5">
            <button type="submit" class="btn btn-submit btn-lg">Submit Test</button>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
