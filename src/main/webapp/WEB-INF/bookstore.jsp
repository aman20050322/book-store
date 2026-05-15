<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Bookstore</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  font-family: 'Inter', 'Segoe UI', sans-serif;
  background: #0b0d13;
  color: #e4e6ec;
  min-height: 100vh;
}

/* ---- Navbar ---- */
.nav {
  background: rgba(14,16,24,0.85);
  backdrop-filter: blur(14px);
  -webkit-backdrop-filter: blur(14px);
  border-bottom: 1px solid rgba(255,255,255,0.06);
  padding: 0 28px;
  height: 62px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
  z-index: 50;
}

.brand {
  font-size: 22px;
  font-weight: 800;
  background: linear-gradient(135deg, #22d3ee, #a78bfa);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  letter-spacing: -0.5px;
}

.nav-links { display: flex; gap: 4px; }

.nav-links a {
  text-decoration: none;
  color: #8b8fa3;
  font-size: 14px;
  font-weight: 600;
  padding: 8px 16px;
  border-radius: 10px;
  transition: all 0.2s ease;
}

.nav-links a:hover { background: rgba(255,255,255,0.06); color: #e4e6ec; }
.nav-links a.active { background: rgba(34,211,238,0.1); color: #22d3ee; }

/* ---- Container ---- */
.container {
  max-width: 1120px;
  margin: 0 auto;
  padding: 30px 24px 60px;
}

/* ---- Hero ---- */
.hero {
  border-radius: 22px;
  background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 60%, #312e81 100%);
  color: #fff;
  padding: 48px 44px;
  margin-bottom: 36px;
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(139,92,246,0.15);
}

.hero::before {
  content: '';
  position: absolute;
  top: -80px; right: -60px;
  width: 280px; height: 280px;
  background: radial-gradient(circle, rgba(34,211,238,0.18), transparent 70%);
  border-radius: 50%;
}

.hero::after {
  content: '';
  position: absolute;
  bottom: -50px; left: 20%;
  width: 200px; height: 200px;
  background: radial-gradient(circle, rgba(167,139,250,0.15), transparent 70%);
  border-radius: 50%;
}

.hero h1 {
  font-size: 36px;
  font-weight: 800;
  letter-spacing: -0.5px;
  position: relative; z-index: 1;
  background: linear-gradient(135deg, #ffffff 30%, #22d3ee 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.hero p {
  margin-top: 12px;
  color: #94a3b8;
  font-size: 15px;
  max-width: 520px;
  line-height: 1.7;
  position: relative; z-index: 1;
}

/* ---- Section Heading ---- */
.section-title {
  font-size: 20px;
  font-weight: 700;
  margin-bottom: 20px;
  color: #c4c7d4;
}

/* ---- Grid ---- */
.grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 20px;
}

/* ---- Card ---- */
.card {
  background: #13151e;
  border: 1px solid rgba(255,255,255,0.06);
  border-radius: 18px;
  padding: 0;
  overflow: hidden;
  transition: transform 0.3s ease, box-shadow 0.3s ease, border-color 0.3s ease;
  cursor: default;
}

.card:hover {
  transform: translateY(-8px);
  box-shadow: 0 24px 60px rgba(34,211,238,0.08), 0 0 0 1px rgba(34,211,238,0.15);
  border-color: rgba(34,211,238,0.2);
}

.card-color { height: 4px; }

.card-body { padding: 20px 22px 22px; }

.card h3 {
  font-size: 17px;
  font-weight: 700;
  margin-bottom: 4px;
  color: #f1f3f8;
}

.meta {
  font-size: 13px;
  color: #6b7085;
  margin-bottom: 6px;
}

.stars {
  color: #facc15;
  font-size: 13px;
  letter-spacing: 1.5px;
  margin-bottom: 14px;
}

.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.price {
  font-size: 20px;
  font-weight: 800;
  color: #22d3ee;
}

.add-btn {
  background: rgba(34,211,238,0.12);
  color: #22d3ee;
  border: 1px solid rgba(34,211,238,0.25);
  padding: 9px 18px;
  border-radius: 10px;
  font-size: 13px;
  font-weight: 600;
  font-family: inherit;
  cursor: pointer;
  transition: all 0.2s ease;
}

.add-btn:hover {
  background: rgba(34,211,238,0.22);
  border-color: rgba(34,211,238,0.5);
  box-shadow: 0 0 18px rgba(34,211,238,0.15);
  transform: scale(1.04);
}

/* ---- Badge ---- */
.badge {
  display: inline-block;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 11px;
  font-weight: 700;
  margin-bottom: 10px;
  letter-spacing: 0.3px;
}

/* ---- Footer ---- */
.footer {
  text-align: center;
  padding: 28px;
  color: #4b4f63;
  font-size: 13px;
  border-top: 1px solid rgba(255,255,255,0.05);
  margin-top: 20px;
}

/* ---- Responsive ---- */
@media screen and (max-width: 900px) {
  .grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .hero { padding: 34px 28px; }
  .hero h1 { font-size: 28px; }
}

@media screen and (max-width: 620px) {
  .grid { grid-template-columns: 1fr; }
  .nav { padding: 0 16px; }
  .container { padding: 20px 16px 40px; }
}
</style>
</head>
<body>

<div class="nav">
  <div class="brand">Aman Bookstore</div>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath }/bookstore" class="active">Bookstore</a>
    <a href="${pageContext.request.contextPath }/login">Login</a>
    <a href="${pageContext.request.contextPath }/signup">Signup</a>
  </div>
</div>

<div class="container">
  <div class="hero">
    <h1>Welcome to the Bookstore</h1>
    <p>Discover hand-picked programming classics. Browse, explore, and find your next great read.</p>
  </div>

  <h2 class="section-title">Featured Books</h2>

  <div class="grid">
    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#3b82f6,#818cf8)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(59,130,246,0.12);color:#60a5fa">Best Seller</span>
        <h3>Clean Code</h3>
        <div class="meta">Robert C. Martin</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
        <div class="card-footer">
          <div class="price">Rs. 650</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#f59e0b,#ef4444)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(245,158,11,0.12);color:#fbbf24">Popular</span>
        <h3>Effective Java</h3>
        <div class="meta">Joshua Bloch</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9734;</div>
        <div class="card-footer">
          <div class="price">Rs. 799</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#10b981,#14b8a6)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(16,185,129,0.12);color:#34d399">Spring</span>
        <h3>Spring in Action</h3>
        <div class="meta">Craig Walls</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9734;</div>
        <div class="card-footer">
          <div class="price">Rs. 720</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#a78bfa,#ec4899)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(167,139,250,0.12);color:#c4b5fd">Design</span>
        <h3>Head First Design Patterns</h3>
        <div class="meta">Eric Freeman</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
        <div class="card-footer">
          <div class="price">Rs. 890</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#06b6d4,#818cf8)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(6,182,212,0.12);color:#22d3ee">Classic</span>
        <h3>The Pragmatic Programmer</h3>
        <div class="meta">Andrew Hunt</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
        <div class="card-footer">
          <div class="price">Rs. 680</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-color" style="background:linear-gradient(90deg,#f43f5e,#fb923c)"></div>
      <div class="card-body">
        <span class="badge" style="background:rgba(244,63,94,0.12);color:#fb7185">Refactoring</span>
        <h3>Refactoring</h3>
        <div class="meta">Martin Fowler</div>
        <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9734;</div>
        <div class="card-footer">
          <div class="price">Rs. 760</div>
          <button class="add-btn">Add to Cart</button>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="footer">
  &copy; 2026 Aman Bookstore &mdash; Built with Spring Boot
</div>

</body>
</html>
