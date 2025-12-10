# Netflix Shows and Movies Project

**Tools Used:** Excel, MySQL, **Power BI**
**Datasets Used:** `titles.csv`, `credits.csv`
**SQL Analysis (Code):** `netflix_analysis.sql`
**Netflix Dashboard:** `Netflix_Dashboard.pbix` (Power BI)

## Business Problem

Netflix wants to gather useful insights on their shows and movies for their subscribers through their datasets. The issue is, they are working with too much data (approximately 82k rows of data combined) and are unsure how to effectively analyze and extract meaningful insights from it. They need a robust and scalable data analytics solution to handle the vast amount of data and uncover valuable patterns and trends.

## Solution Plan

In helping Netflix gather valuable insights from their extensive movies and shows dataset, I utilized **SQL (MySQL)** for analytical processing and **Power BI** for visualization. By leveraging SQL's functions, I uncovered key metrics such as viewer ratings, popularity trends, genre preferences, and viewership patterns.

Once the data was extracted and prepared, I utilized **Power BI** to present the findings. This allowed for interactive exploration of the data, enabling stakeholders at Netflix to gain actionable insights through visually appealing charts, graphs, and interactive visualizations. The final output is a dynamic **Power BI Dashboard (`Netflix_Dashboard.pbix`)** that enables users to delve into specific movie genres, viewer demographics, and performance metrics.

## Key Analytical Questions Answered

The following questions were answered using the SQL code (`Netflix_SQL_Analysis.sql`) and visualized in the final Power BI dashboard:

### 1. Scoring and Ranking Analysis (IMDB Scores)

This analysis identified the highest and lowest rated content, crucial for viewer recommendations and content review.

* **Top 10 Movies & Shows:**
    ```sql
    SELECT title, type, imdb_score FROM shows_movies.titles WHERE imdb_score >= 8.0 AND type = 'MOVIE' ORDER BY imdb_score DESC LIMIT 10
    -- Similar query for SHOWS
    ```
* **Bottom 10 Movies & Shows:**
    ```sql
    SELECT title, type, imdb_score FROM shows_movies.titles WHERE type = 'MOVIE' ORDER BY imdb_score ASC LIMIT 10
    -- Similar query for SHOWS
    ```
An IMDB score is a widely recognized measure of the overall quality and popularity of a movie or show. The top 10 titles stood out for their exceptional IMDB scores, indicating that they are highly regarded by viewers. These titles have likely garnered significant acclaim and positive reviews. On the other hand, the bottom 10 titles highlight content that may not have resonated as strongly with audiences, serving as a basis for further analysis and decision-making for Netflix's content team.

### 2. Content Distribution by Decade

This tracked the volume of content acquisition over time to understand content strategy.

* **Query:**
    ```sql
    SELECT CONCAT(FLOOR(release_year / 10) * 10, 's') AS decade,
    	COUNT(*) AS movies_shows_count FROM shows_movies.titles WHERE release_year >= 1940 GROUP BY decade ORDER BY decade;
    ```
The data reveals a significant shift in content availability over time, with a notable increase in the number of titles from the **2000s onwards**. The true turning point occurs in the **2010s with a remarkable 3,304 movies and shows**, highlighting Netflix's dedication to featuring contemporary content. Even the 2020s, while still in progress, show strong commitment with 1,972 titles. These findings shed light on Netflix's strategy of curating a library that covers a wide range of decades but heavily emphasizes newer content.

### 3. Age Certification Impact and Distribution

This analysis examined how content restrictions relate to viewer reception and content length.

* **Average Score by Certification:**
    ```sql
    SELECT DISTINCT age_certification, ROUND(AVG(imdb_score),2) AS avg_imdb_score, ROUND(AVG(tmdb_score),2) AS avg_tmdb_score FROM shows_movies.titles GROUP BY age_certification ORDER BY avg_imdb_score DESC
    ```
* **Top 5 Most Prevalent Certifications (Movies):**
    ```sql
    SELECT age_certification, COUNT(*) AS certification_count FROM shows_movies.titles WHERE type = 'Movie' AND age_certification != 'N/A' GROUP BY age_certification ORDER BY certification_count DESC LIMIT 5;
    ```
The analysis revealed that certifications like **TV-14** and **TV-MA** tend to garner relatively higher average IMDB scores, suggesting strong engagement with content for older audiences. The distribution query shows that **R** and **PG-13** are the most prevalent certifications, underscoring the platform's large selection for mature viewers.

### 4. Most Common Genres

This identified the core content types that dominate the library.

* **Top 10 most common genres for MOVIES/SHOWS:**
    ```sql
    SELECT genres, COUNT(*) AS title_count FROM shows_movies.titles WHERE type = 'Movie' GROUP BY genres ORDER BY title_count DESC LIMIT 10
    -- Similar query for SHOWS
    ```
* **Top 3 most common genres OVERALL:**
    ```sql
    SELECT t.genres, COUNT(*) AS genre_count FROM shows_movies.titles AS t WHERE t.type = 'Movie' or t.type = 'Show' GROUP BY t.genres ORDER BY genre_count DESC LIMIT 3;
    ```
**Comedy** emerged as the dominant genre overall, followed closely behind by **Documentation** and **Drama**. The presence of multi-genre combinations (e.g., comedy + documentation) also features prominently, highlighting the audience's appreciation for blended content.

### 5. Talent and Credits Analysis (New Insight)

This analysis utilized the `credits.csv` file to identify key creative contributors.

* **Top 10 Directors by Title Count:**
    ```sql
    SELECT c.name, COUNT(t.id) AS num_titles FROM shows_movies.credits AS c JOIN shows_movies.titles AS t ON c.id = t.id WHERE c.role = 'DIRECTOR' GROUP BY c.name ORDER BY num_titles DESC LIMIT 10;
    ```
This query identifies the most prolific creative forces, which is valuable for content investment and promotional decisions.

## Conclusion

By exploring various aspects of the dataset, a comprehensive understanding of Netflix's content landscape was gained. The combined use of SQL for rigorous data extraction and **Power BI** for dynamic visualization allowed for the transformation of raw data into actionable insights.

The analysis provided a full spectrum view of the content, from identifying top-tier performers to quantifying the platform's strong focus on newer, diverse content (especially from the 2000s onwards). The final **Power BI dashboard** now serves as an interactive tool for stakeholders to utilize these findings for informed decision-making regarding content acquisition, production investment, and personalized audience recommendations.