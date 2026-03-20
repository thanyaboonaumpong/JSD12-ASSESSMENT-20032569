-- Task 3: Staff Performance Review
-- At the end of the month, the owner wants to reward the hardest-working cashiers.
-- To decide fairly, they want to see how many orders each staff member has processed,
-- with the busiest staff member appearing at the top of the list.
--
-- Hint: Write a query to find the total number of orders processed by each staff member.
-- The result should show the staff member's full name (concatenated) and their total order count,
-- ordered by the count in descending order.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task3_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- ผมยอมรับตรงนี้ว่าข้อนี้ใช้AI ค่อนข้างเยอะเพราะงง เลยต้องมานั่งศึกษาคำตอบเพื่อทำความเข้าใจ
-- || ' ' || = "ชื่อ" ติดกับ "นามสกุล",ตั้งชื่อให้ คอลัมน์ใหม่ว่าFull name,สั่งให้เครื่อง "นับจำนวน"ว่าพนักงานคนนี้มีชื่อโผล่ในใบเสร็จกี่ใบ
-- เก็บข้อมูลที่ Staff ก่อน
-- เชื่อม Staff เข้ากับ orders โดยให้เชื่อมด้วยรหัสพนักงานที่ตรงกัน
-- จัดกลุ่มตามรายชื่อคน,และบอกว่าให้นับแยกตามใคร สรุปเป็นการนำข้อมูลทั้งหมดแยกเป็นกองๆตามชื่อพนักงานแต่ละคน
-- เรียงผลลัพธ์จากมากไปน้อย
SELECT Staff.first_name || ' ' || Staff.last_name AS full_name, COUNT(*)
FROM Staff
JOIN orders ON Staff.staff_id = orders.staff_id
GROUP BY Staff.first_name, Staff.last_name
ORDER BY COUNT(*) DESC;