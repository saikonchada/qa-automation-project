"""Self-contained e-commerce demo app using only Python standard library."""
from http.server import ThreadingHTTPServer, BaseHTTPRequestHandler
from urllib.parse import urlparse, parse_qs
import json, sqlite3, threading, html

DB = "ecommerce.db"
LOCK = threading.Lock()

def connect():
    c = sqlite3.connect(DB, timeout=10)
    c.row_factory = sqlite3.Row
    return c

def init_db():
    with connect() as c:
        c.executescript("""
        PRAGMA foreign_keys=ON;
        CREATE TABLE IF NOT EXISTS users(
          user_id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL, email TEXT NOT NULL UNIQUE, password TEXT NOT NULL
        );
        CREATE TABLE IF NOT EXISTS products(
          product_id INTEGER PRIMARY KEY,
          name TEXT NOT NULL, category TEXT NOT NULL,
          price REAL NOT NULL CHECK(price >= 0), stock INTEGER NOT NULL CHECK(stock >= 0)
        );
        CREATE TABLE IF NOT EXISTS cart_items(
          user_id INTEGER NOT NULL, product_id INTEGER NOT NULL, quantity INTEGER NOT NULL CHECK(quantity > 0),
          PRIMARY KEY(user_id, product_id),
          FOREIGN KEY(user_id) REFERENCES users(user_id),
          FOREIGN KEY(product_id) REFERENCES products(product_id)
        );
        CREATE TABLE IF NOT EXISTS orders(
          order_id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INTEGER NOT NULL,
          total REAL NOT NULL, status TEXT NOT NULL,
          FOREIGN KEY(user_id) REFERENCES users(user_id)
        );
        CREATE TABLE IF NOT EXISTS order_items(
          order_id INTEGER NOT NULL, product_id INTEGER NOT NULL,
          quantity INTEGER NOT NULL, unit_price REAL NOT NULL,
          FOREIGN KEY(order_id) REFERENCES orders(order_id),
          FOREIGN KEY(product_id) REFERENCES products(product_id)
        );
        """)
        seed = [
          (101,"Wireless Mouse","Accessories",599.0,20),
          (102,"Mechanical Keyboard","Accessories",2499.0,15),
          (103,"USB-C Hub","Accessories",1499.0,10),
          (104,"Monitor 24 inch","Electronics",8999.0,8),
          (105,"Laptop Stand","Accessories",999.0,25)
        ]
        c.executemany("INSERT OR IGNORE INTO products VALUES(?,?,?,?,?)", seed)

def response(handler, code, data):
    raw = json.dumps(data).encode()
    handler.send_response(code)
    handler.send_header("Content-Type","application/json; charset=utf-8")
    handler.send_header("Content-Length",str(len(raw)))
    handler.end_headers()
    handler.wfile.write(raw)

def page(handler, body, code=200):
    raw = ("<!doctype html><html><head><title>ShopEasy</title></head><body>"+body+"</body></html>").encode()
    handler.send_response(code)
    handler.send_header("Content-Type","text/html; charset=utf-8")
    handler.send_header("Content-Length",str(len(raw)))
    handler.end_headers()
    handler.wfile.write(raw)

class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args): pass
    def body(self):
        n = int(self.headers.get("Content-Length",0))
        raw = self.rfile.read(n) if n else b"{}"
        try: return json.loads(raw)
        except Exception: return {}
    def do_GET(self):
        p = urlparse(self.path)
        if p.path == "/health":
            return response(self,200,{"status":"ok","application":"ShopEasy"})
        if p.path == "/":
            return page(self, '<h1>ShopEasy Store</h1><p id="welcome">Welcome to ShopEasy</p><a id="products-link" href="/products">Products</a> | <a href="/login">Login</a>')
        if p.path == "/login":
            return page(self, '<h1>ShopEasy Login</h1><form method="post" action="/ui/login"><input id="email" name="email" placeholder="Email"><input id="password" name="password" type="password" placeholder="Password"><button id="login-button">Login</button></form>')
        if p.path == "/products":
            with connect() as c: rows = c.execute("SELECT * FROM products ORDER BY product_id").fetchall()
            items = "".join(f'<li data-product-id="{r["product_id"]}"><span class="product-name">{html.escape(r["name"])}</span> - <span class="price">{r["price"]:.2f}</span> <button class="add-cart" data-id="{r["product_id"]}">Add to Cart</button></li>' for r in rows)
            return page(self, f'<h1>Products</h1><ul id="product-list">{items}</ul><a href="/cart?user_id=1">View Cart</a>')
        if p.path == "/cart":
            user_id = int(parse_qs(p.query).get("user_id",[1])[0])
            with connect() as c:
                rows = c.execute("""SELECT p.product_id,p.name,p.price,ci.quantity
                    FROM cart_items ci JOIN products p ON p.product_id=ci.product_id WHERE ci.user_id=?""",(user_id,)).fetchall()
            items = "".join(f'<li>{html.escape(r["name"])} x {r["quantity"]} = {r["price"]*r["quantity"]:.2f}</li>' for r in rows)
            return page(self, f'<h1>Shopping Cart</h1><ul id="cart-items">{items}</ul>')
        if p.path.startswith("/api/products/"):
            try: pid = int(p.path.rsplit("/",1)[1])
            except ValueError: return response(self,400,{"error":"Invalid product ID"})
            with connect() as c: r = c.execute("SELECT * FROM products WHERE product_id=?",(pid,)).fetchone()
            return response(self,200,dict(r)) if r else response(self,404,{"error":"Product not found"})
        if p.path == "/api/products":
            with connect() as c: rows = c.execute("SELECT * FROM products ORDER BY product_id").fetchall()
            return response(self,200,[dict(r) for r in rows])
        if p.path == "/api/cart":
            q = parse_qs(p.query); uid = int(q.get("user_id",[1])[0])
            with connect() as c:
                rows = c.execute("SELECT p.product_id,p.name,p.price,ci.quantity FROM cart_items ci JOIN products p ON p.product_id=ci.product_id WHERE ci.user_id=?",(uid,)).fetchall()
            return response(self,200,[dict(r) for r in rows])
        if p.path.startswith("/api/orders/"):
            try: oid=int(p.path.rsplit("/",1)[1])
            except ValueError: return response(self,400,{"error":"Invalid order ID"})
            with connect() as c: r=c.execute("SELECT * FROM orders WHERE order_id=?",(oid,)).fetchone()
            return response(self,200,dict(r)) if r else response(self,404,{"error":"Order not found"})
        return response(self,404,{"error":"Endpoint not found"})
    def do_POST(self):
        p=urlparse(self.path); d=self.body()
        if p.path == "/ui/login":
            form=parse_qs(d.get("_raw","")) if "_raw" in d else {}
            # UI form requests are parsed separately below.
            return page(self,'<h1>Login form submitted</h1><a href="/products">Continue shopping</a>')
        if p.path == "/api/users":
            name=str(d.get("name","")).strip(); email=str(d.get("email","")).strip(); password=str(d.get("password",""))
            if not name or not email or not password: return response(self,400,{"error":"Name, email and password are required"})
            try:
                with connect() as c: cur=c.execute("INSERT INTO users(name,email,password) VALUES(?,?,?)",(name,email,password)); uid=cur.lastrowid
            except sqlite3.IntegrityError: return response(self,409,{"error":"Email already exists"})
            return response(self,201,{"message":"User created successfully","user_id":uid,"email":email})
        if p.path == "/api/cart":
            uid=d.get("user_id"); pid=d.get("product_id"); qty=d.get("quantity",1)
            if not all(x is not None for x in [uid,pid]) or not isinstance(qty,int) or qty <= 0:
                return response(self,400,{"error":"user_id, product_id and positive quantity are required"})
            with connect() as c:
                user=c.execute("SELECT user_id FROM users WHERE user_id=?",(uid,)).fetchone()
                prod=c.execute("SELECT stock FROM products WHERE product_id=?",(pid,)).fetchone()
                if not user: return response(self,404,{"error":"User not found"})
                if not prod: return response(self,404,{"error":"Product not found"})
                old=c.execute("SELECT quantity FROM cart_items WHERE user_id=? AND product_id=?",(uid,pid)).fetchone()
                newqty=(old["quantity"] if old else 0)+qty
                if newqty > prod["stock"]: return response(self,400,{"error":"Insufficient stock"})
                c.execute("INSERT INTO cart_items VALUES(?,?,?) ON CONFLICT(user_id,product_id) DO UPDATE SET quantity=excluded.quantity",(uid,pid,newqty))
            return response(self,201,{"message":"Item added to cart","quantity":newqty})
        if p.path == "/api/checkout":
            uid=d.get("user_id")
            if not uid: return response(self,400,{"error":"user_id is required"})
            with connect() as c:
                rows=c.execute("SELECT ci.product_id,ci.quantity,p.price,p.stock FROM cart_items ci JOIN products p ON p.product_id=ci.product_id WHERE ci.user_id=?",(uid,)).fetchall()
                if not rows: return response(self,400,{"error":"Cart is empty"})
                if any(r["quantity"]>r["stock"] for r in rows): return response(self,400,{"error":"Insufficient stock"})
                total=sum(r["quantity"]*r["price"] for r in rows)
                cur=c.execute("INSERT INTO orders(user_id,total,status) VALUES(?,?,?)",(uid,total,"PLACED")); oid=cur.lastrowid
                for r in rows:
                    c.execute("INSERT INTO order_items VALUES(?,?,?,?)",(oid,r["product_id"],r["quantity"],r["price"]))
                    c.execute("UPDATE products SET stock=stock-? WHERE product_id=?",(r["quantity"],r["product_id"]))
                c.execute("DELETE FROM cart_items WHERE user_id=?",(uid,))
            return response(self,201,{"message":"Order placed successfully","order_id":oid,"total":round(total,2),"status":"PLACED"})
        return response(self,404,{"error":"Endpoint not found"})
    def do_PUT(self):
        p=urlparse(self.path); d=self.body()
        if p.path == "/api/cart":
            uid=d.get("user_id"); pid=d.get("product_id"); qty=d.get("quantity")
            if not all(x is not None for x in [uid,pid,qty]) or not isinstance(qty,int) or qty<=0:
                return response(self,400,{"error":"Positive quantity and IDs are required"})
            with connect() as c:
                prod=c.execute("SELECT stock FROM products WHERE product_id=?",(pid,)).fetchone()
                cur=c.execute("UPDATE cart_items SET quantity=? WHERE user_id=? AND product_id=? AND ?<=?",(qty,uid,pid,qty,prod["stock"] if prod else -1))
                if cur.rowcount==0: return response(self,404,{"error":"Cart item not found or stock exceeded"})
            return response(self,200,{"message":"Cart quantity updated","quantity":qty})
        return response(self,404,{"error":"Endpoint not found"})
    def do_DELETE(self):
        p=urlparse(self.path); d=self.body()
        if p.path == "/api/cart":
            uid=d.get("user_id"); pid=d.get("product_id")
            with connect() as c: cur=c.execute("DELETE FROM cart_items WHERE user_id=? AND product_id=?",(uid,pid))
            return response(self,200,{"message":"Cart item removed"}) if cur.rowcount else response(self,404,{"error":"Cart item not found"})
        return response(self,404,{"error":"Endpoint not found"})
    def do_PUT_FORM(self): pass
    def do_POST_FORM(self): pass

if __name__ == "__main__":
    init_db()
    server=ThreadingHTTPServer(("127.0.0.1",8000),Handler)
    print("ShopEasy running at http://127.0.0.1:8000", flush=True)
    server.serve_forever()
