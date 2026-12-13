"""Synthetic data generator for ShopSphere (deterministic, stdlib only)."""
import random
from datetime import date, datetime, timedelta

SEED = 42
N_CUSTOMERS, N_ORDERS, N_SESSIONS = 2000, 14000, 25000
START, END = date(2023, 1, 1), date(2026, 9, 30)

FIRST = ["Aarav","Priya","Rohan","Ananya","Vikram","Sneha","Arjun","Kavya","Rahul","Meera","Karthik",
         "Divya","Aditya","Isha","Sanjay","Neha","Manoj","Pooja","Suresh","Lakshmi","Emma","Liam",
         "Olivia","Noah","Sophia","Mason","Ava","Lucas","Mia","Ethan"]
LAST = ["Sharma","Iyer","Reddy","Nair","Patel","Singh","Kumar","Menon","Gupta","Das","Rao","Pillai",
        "Smith","Johnson","Brown","Davis","Wilson","Taylor","Clark","Lewis"]
GEO = {  # country -> [(city, state)]
    "India": [("Chennai","Tamil Nadu"),("Bengaluru","Karnataka"),("Mumbai","Maharashtra"),
              ("Delhi","Delhi"),("Hyderabad","Telangana"),("Kolkata","West Bengal"),("Pune","Maharashtra")],
    "USA": [("New York","NY"),("Austin","TX"),("Seattle","WA"),("Chicago","IL")],
    "UK": [("London","England"),("Manchester","England")],
    "Singapore": [("Singapore","SG")],
}
COUNTRY_W = [("India",70),("USA",18),("UK",8),("Singapore",4)]
CHANNELS = [("organic",35),("paid_search",25),("social",18),("email",10),("referral",12)]

CATEGORIES = [  # (id, name, parent)
    (1,"Electronics",None),(2,"Fashion",None),(3,"Home & Kitchen",None),(4,"Books",None),(5,"Sports",None),
    (6,"Mobiles",1),(7,"Laptops",1),(8,"Audio",1),(9,"Men's Wear",2),(10,"Women's Wear",2),
    (11,"Cookware",3),(12,"Furniture",3),(13,"Fiction",4),(14,"Technical",4),(15,"Fitness",5),
]
LEAF_CATS = [6,7,8,9,10,11,12,13,14,15]
PRICE_RANGE = {6:(120,900),7:(450,2200),8:(15,350),9:(12,120),10:(15,160),11:(10,180),
               12:(60,900),13:(6,25),14:(18,90),15:(10,250)}
PRODUCT_WORDS = {
    6:["Phone X","Phone Pro","Phone Lite","Phone Max"], 7:["Laptop Air","Laptop Pro","Laptop Gaming","Laptop Slim"],
    8:["Earbuds","Headphones","Speaker","Soundbar"], 9:["Shirt","Jeans","Jacket","Hoodie"],
    10:["Dress","Kurti","Top","Skirt"], 11:["Pan","Pressure Cooker","Knife Set","Pot"],
    12:["Desk","Chair","Bookshelf","Sofa"], 13:["Novel","Thriller","Mystery","Saga"],
    14:["SQL Guide","ML Handbook","Python Cookbook","Stats Primer"], 15:["Yoga Mat","Dumbbells","Resistance Bands","Treadmill"],
}
SUPPLIER_NAMES = ["Apex Traders","BlueLine Supply","Corex Global","Delta Wholesale","EverGreen Imports",
                  "FastTrack Goods","GreenLeaf Co","Horizon Distributors","Indus Sourcing","Jade Partners",
                  "Keystone Ltd","Lotus Exports"]
CARRIERS = ["BlueDart","Delhivery","DHL","FedEx","EcomExpress"]
PAY_METHODS = [("card",40),("upi",30),("paypal",8),("cod",12),("wallet",10)]
DEVICES = [("mobile",58),("desktop",34),("tablet",8)]
TRAFFIC = [("organic",34),("paid_search",24),("social",18),("email",10),("direct",14)]
REVIEW_TITLES = {5:["Excellent","Loved it","Perfect"],4:["Very good","Solid","Happy"],
                 3:["Okay","Average","Decent"],2:["Disappointing","Below par"],1:["Terrible","Do not buy"]}


def wchoice(rng, pairs):
    return rng.choices([p[0] for p in pairs], weights=[p[1] for p in pairs])[0]


def rdate(rng, a, b):
    return a + timedelta(days=rng.randint(0, (b - a).days))


def load(conn):
    rng = random.Random(SEED)
    cur = conn.cursor()

    cur.executemany("INSERT INTO categories VALUES (?,?,?)", CATEGORIES)

    suppliers = [(i + 1, n, rng.choice(["India","China","USA","Vietnam","Germany"]), rng.randint(3, 30))
                 for i, n in enumerate(SUPPLIER_NAMES)]
    cur.executemany("INSERT INTO suppliers VALUES (?,?,?,?)", suppliers)

    # Products (150)
    products, pid = [], 1
    for cat in LEAF_CATS:
        for k in range(15):
            lo, hi = PRICE_RANGE[cat]
            price = round(rng.uniform(lo, hi), 2)
            cost = round(price * rng.uniform(0.45, 0.8), 2)
            word = PRODUCT_WORDS[cat][k % 4]
            products.append((pid, f"SKU-{pid:04d}", f"{word} {chr(65 + k // 4)}{k + 1}", cat,
                             rng.randint(1, len(suppliers)), cost, price,
                             str(rdate(rng, date(2022, 6, 1), date(2024, 6, 1))), 1))
            pid += 1
    cur.executemany("INSERT INTO products VALUES (?,?,?,?,?,?,?,?,?)", products)
    prod_price = {p[0]: p[6] for p in products}
    popularity = [rng.paretovariate(1.4) for _ in products]   # long-tail popularity

    # Promotions
    promos = [(1,"WELCOME10",10,"2023-01-01","2026-12-31"),(2,"SUMMER15",15,"2023-05-01","2023-06-30"),
              (3,"SUMMER15B",15,"2024-05-01","2024-06-30"),(4,"BLACKFRI25",25,"2023-11-24","2023-11-27"),
              (5,"BLACKFRI25B",25,"2024-11-29","2024-12-02"),(6,"BLACKFRI25C",25,"2025-11-28","2025-12-01"),
              (7,"NEWYEAR20",20,"2024-01-01","2024-01-07"),(8,"NEWYEAR20B",20,"2025-01-01","2025-01-07"),
              (9,"FESTIVE12",12,"2025-10-15","2025-11-05")]
    cur.executemany("INSERT INTO promotions VALUES (?,?,?,?,?)", promos)

    # Customers
    customers = []
    for cid in range(1, N_CUSTOMERS + 1):
        country = wchoice(rng, COUNTRY_W)
        city, state = rng.choice(GEO[country])
        fn, ln = rng.choice(FIRST), rng.choice(LAST)
        signup = rdate(rng, START, date(2026, 8, 31))
        customers.append((cid, fn, ln, f"{fn.lower()}.{ln.lower()}{cid}@example.com",
                          rng.choice(["F","M","F","M","O"]), str(rdate(rng, date(1960,1,1), date(2005,12,31))),
                          city, state, country, str(signup), wchoice(rng, CHANNELS),
                          0 if rng.random() < 0.06 else 1))
    cur.executemany("INSERT INTO customers VALUES (?,?,?,?,?,?,?,?,?,?,?,?)", customers)
    signup_of = {c[0]: date.fromisoformat(c[9]) for c in customers}
    cust_weights = [rng.paretovariate(1.8) for _ in customers]  # some customers buy a lot more

    # Orders
    cutoff_recent = END - timedelta(days=15)
    promo_by_date = lambda d: [pr for pr in promos if pr[3] <= str(d) <= pr[4] and pr[0] != 1]
    order_id, item_id, pay_id, ship_id = 0, 0, 0, 0
    orders, items, pays, ships = [], [], [], []
    delivered_lines = []  # (customer, product, order_date) candidates for reviews
    while order_id < N_ORDERS:
        cid = rng.choices(range(1, N_CUSTOMERS + 1), weights=cust_weights)[0]
        d = rdate(rng, signup_of[cid], END)
        if d.month not in (11, 12) and rng.random() > 0.7:
            continue  # seasonality: Nov/Dec peak
        order_id += 1
        if d > cutoff_recent:
            status = rng.choice(["pending", "shipped", "shipped", "cancelled"])
        else:
            status = rng.choices(["delivered", "cancelled", "returned"], weights=[88, 7, 5])[0]
        promo_id, disc = None, 0.0
        avail = promo_by_date(d)
        if avail and rng.random() < 0.55:
            pr = rng.choice(avail); promo_id, disc = pr[0], pr[2]
        elif rng.random() < 0.08:
            promo_id, disc = 1, 10.0
        n_items = rng.choices([1, 2, 3, 4, 5], weights=[40, 30, 15, 10, 5])[0]
        chosen = set()
        subtotal = 0.0
        for _ in range(n_items):
            p = rng.choices(products, weights=popularity)[0][0]
            if p in chosen:
                continue
            chosen.add(p)
            qty = rng.choices([1, 2, 3], weights=[75, 18, 7])[0]
            item_id += 1
            price = prod_price[p]
            items.append((item_id, order_id, p, qty, price, disc))
            subtotal += qty * price * (1 - disc / 100)
            if status == "delivered":
                delivered_lines.append((cid, p, d))
        fee = 0.0 if subtotal > 100 else 5.0
        orders.append((order_id, cid, str(d), status, promo_id, fee, round(subtotal + fee, 2)))
        total = round(subtotal + fee, 2)
        method = wchoice(rng, PAY_METHODS)
        if status == "cancelled":
            if rng.random() < 0.4:
                pay_id += 1; pays.append((pay_id, order_id, method, total, None, "FAILED"))
        else:
            pay_id += 1
            pays.append((pay_id, order_id, method, total, f"{d} {rng.randint(8,22):02d}:{rng.randint(0,59):02d}:00",
                         "REFUNDED" if status == "returned" else "PAID"))
        if status in ("shipped", "delivered", "returned"):
            ship_id += 1
            sh = d + timedelta(days=rng.randint(0, 3))
            dl = None if status == "shipped" else str(sh + timedelta(days=rng.choices([2,3,4,5,6,8,12], weights=[20,28,22,14,8,5,3])[0]))
            ships.append((ship_id, order_id, rng.choice(CARRIERS), str(sh), dl))

    cur.executemany("INSERT INTO orders VALUES (?,?,?,?,?,?,?)", orders)
    cur.executemany("INSERT INTO order_items VALUES (?,?,?,?,?,?)", items)   # fires inventory trigger

    # Demand-driven restocking: each quarter we buy roughly what that quarter sells.
    # ~12% of products are chronically under-ordered, so they trend toward stock-outs.
    sold = {}
    order_date_of = {o[0]: o[2] for o in orders}
    for (_, oid, pid_, qty, _, _) in items:
        d_ = date.fromisoformat(order_date_of[oid])
        sold[(pid_, d_.year, (d_.month - 1) // 3)] = sold.get((pid_, d_.year, (d_.month - 1) // 3), 0) + qty
    under = {p[0] for p in rng.sample(products, 18)}
    mov = []
    for p in products:
        q1 = sold.get((p[0], 2023, 0), 0)
        mov.append((p[0], "PURCHASE", int(q1 * 0.5) + 60, "2022-12-15", None))
        for yr in range(2023, 2027):
            for qtr in range(4):
                qstart = date(yr, qtr * 3 + 1, 15)
                if qstart > END:
                    continue
                factor = rng.uniform(0.55, 0.85) if p[0] in under else rng.uniform(0.95, 1.25)
                qty = int(sold.get((p[0], yr, qtr), 0) * factor)
                if qty > 0:
                    mov.append((p[0], "PURCHASE", qty, str(qstart), None))
        if rng.random() < 0.15:
            mov.append((p[0], "ADJUSTMENT", -rng.randint(1, 12), str(rdate(rng, date(2024,1,1), END)), None))
    cur.executemany("INSERT INTO inventory_movements(product_id,movement_type,quantity,movement_date,order_id) "
                    "VALUES (?,?,?,?,?)", mov)
    cur.executemany("INSERT INTO payments VALUES (?,?,?,?,?,?)", pays)
    cur.executemany("INSERT INTO shipments VALUES (?,?,?,?,?)", ships)

    # Reviews (~22% of delivered lines)
    seen, reviews, rid = set(), [], 0
    bias = {p[0]: rng.uniform(-0.8, 0.8) for p in products}   # some products are just better
    for cid, p, d in delivered_lines:
        if (cid, p) in seen or rng.random() > 0.22:
            continue
        seen.add((cid, p)); rid += 1
        rating = max(1, min(5, round(rng.gauss(4.0 + bias[p], 1.0))))
        reviews.append((rid, p, cid, rating, str(d + timedelta(days=rng.randint(4, 30))),
                        rng.choice(REVIEW_TITLES[rating])))
    cur.executemany("INSERT INTO reviews VALUES (?,?,?,?,?,?)", reviews)

    # Web sessions & funnel events
    sessions, events, eid = [], [], 0
    for sid in range(1, N_SESSIONS + 1):
        d = rdate(rng, START, END)
        ts = datetime(d.year, d.month, d.day, rng.randint(0, 23), rng.randint(0, 59), rng.randint(0, 59))
        cust = rng.randint(1, N_CUSTOMERS) if rng.random() < 0.45 else None
        device = wchoice(rng, DEVICES)
        src = wchoice(rng, TRAFFIC)
        sessions.append((sid, cust, str(ts), device, src))
        p = rng.choices(products, weights=popularity)[0][0]
        conv_boost = 1.25 if device == "desktop" else 0.9 if device == "mobile" else 1.0
        stages = [("view", 1.0), ("add_to_cart", 0.34 * conv_boost),
                  ("checkout", 0.58), ("purchase", 0.72)]
        t = ts
        for name, prob in stages:
            if rng.random() > prob:
                break
            eid += 1
            events.append((eid, sid, name, str(t), p))
            t += timedelta(seconds=rng.randint(20, 400))
    cur.executemany("INSERT INTO web_sessions VALUES (?,?,?,?,?)", sessions)
    cur.executemany("INSERT INTO web_events VALUES (?,?,?,?,?)", events)

    # A few price changes (fires audit trigger) and retire some products
    for p in rng.sample(products, 12):
        cur.execute("UPDATE products SET list_price = ROUND(list_price * 1.05, 2) WHERE product_id = ?", (p[0],))
    for p in rng.sample(products, 6):
        cur.execute("UPDATE products SET is_active = 0 WHERE product_id = ?", (p[0],))
    conn.commit()
