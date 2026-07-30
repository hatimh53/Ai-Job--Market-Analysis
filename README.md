# 📊 AI Job Market Analysis (2020–2026)

## 📌 Overview
This project analyzes trends in AI and data-related job postings (AI Engineer, Machine Learning Engineer, Data Scientist, Data Engineer, Data Analyst, Business Analyst) to understand what factors actually drive salary — and which commonly assumed factors don't. The analysis combines SQL for data storage and aggregation with Python for deeper analysis and visualization.


## 🎯 Objectives
- Practice a full analyst workflow: SQL → Python → visualization → insights.
- Identify which factors (skills, experience, company size, etc.) genuinely affect salary in AI/data roles.
- Test assumptions with data instead of accepting them at face value.
- Validate (or reject) common hiring beliefs, such as whether education level or years of experience actually predict pay.
- Turn findings into clear, practical recommendations for job-seekers.


## 🛠 Tools & Libraries
- **Database:** PostgreSQL (via pgAdmin)
- **Python:** pandas, numpy, matplotlib, seaborn
- **Connectivity:** SQLAlchemy, psycopg2


## 📁 Project Structure
├── job_market.sql              
├── Job_Market_Analysis.ipynb   
├── images/                                 
└── README.md


## 🔍 Exploratory Data Analysis

### Salary breakdown
Avg salary by different parameters.

![Salary by Experience](images/Avg_salary_breakdown.png)

### Skill Count vs Salary
How salary scales with the number of technical skills held (0–5), split by experience level.

![Skill Count vs Salary](images/Salary_by_skillcount.png)

### Hiring Urgency vs Job Openings
Share of total open positions by hiring urgency level.

![Hiring Urgency](images/Hiring_distribution.png)


## 💡 Key Insights
- **Experience level** is a strong salary driver — Entry ₹89k → Mid ₹113.6k → Senior ₹138.3k.
- **Skill count** predicts salary almost linearly — ₹91k (0 skills) → ₹134k (5 skills), ~₹8–10k per skill.
- **Deep learning, ML, and cloud skills** individually add more salary premium (₹10k–15k) than a PhD does.
- **Company size** matters only at the MNC tier — MNC averages ₹128k vs ₹107–109k for Startup/Enterprise/Medium.
- **66% of all open positions** come from "High" urgency postings — nearly 4x Low and Medium combined.
- **No real effect found** for: years of experience (numeric), education level, remote work type, country, or year-over-year trend — all confirmed via correlation/comparison, not assumed.


## ✨ Business Recommendations
- Hire for skills, not just degrees — deep learning/ML/cloud skills mattered more than education level.
- Job-seekers: prioritize deep learning, ML, or cloud skills over chasing a higher degree.
- Don't rely on years of experience alone — skill count predicted salary far better.
- Target MNCs early in your career — even entry-level MNC pay rivals mid-level pay elsewhere.


## 🏁 Conclusion
This project shows that in AI/data hiring (within this dataset), **what you can do matters more than how long you've done it or where you studied.** Specific technical skills and company tier are stronger, more consistent salary predictors than experience duration, education level, or location — a useful, evidence-based takeaway for anyone entering this field.

⚠️ Note: Dataset is synthetic, built for practicing cleaning & analysing. Just for study purpose.
---
⭐ If you found this project useful, feel free to explore the notebook and leave a star on the repo!!
