use("chrome-burger-db");

// ดูวัตถุดิบ
db.getCollection("ingredients").find({});

// ดูเมนูอาหาร
db.getCollection("menu_items").find({});

//ดูใบสั่งซื้อ
db.getCollection("orders").find({});

//ดูพนักงาน
db.getCollection("staff").find({});

//ดูผู้ผลิต
db.getCollection("suppliers").find({});