// Task 4: Total Revenue Summary
// At the end of the trading period, the owner wants a single figure that shows how much revenue
// the truck has generated across all recorded orders. This number will be used in their
// financial summary report, so the result should be returned as a single value named total_revenue.
//
// Hint: Write an aggregation query on the orders collection to calculate the total revenue from all orders combined.
// The result should be a single document with a field named total_revenue.

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task4_bonus.sql

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
//  เข้าไปในบ้าน chrome-burger-db
//  เลือกห้องgetCollection ที่ชื่อ orders แล้วใช้ระบบประมวลผลขั้นตอน
//  มัดรวมข้อมูล
//  ไม่ต้องแยกชื่อตามID เอามารวมเป็นก้อนเดียวกันก่อน
//  ตั้งชื่อหัวข้อใหม่ให้ผลลัพธ์,สั่งให้ใช้เครื่องคิดเลขบวก บอกเครื่องให้ไปดึงค่าที่อยู่ใน$total_price ใส่$เพื่อบอกว่าเข้าไปหยิบค่าข้างใน มาทุกอันมาบวกกันให้หมด


use("chrome-burger-db");
db.getCollection("orders").aggregate([
    {
        $group:{
            _id: null,
            total_revenue: { $sum:"$total_price"}
        }
    }
]);