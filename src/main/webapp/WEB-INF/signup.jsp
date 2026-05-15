<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Signup Page</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  font-family: 'Inter', 'Segoe UI', sans-serif;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #0b0d13;
  color: #e4e6ec;
  padding: 20px;
  position: relative;
  overflow: hidden;
}

body::before {
  content: '';
  position: fixed;
  width: 600px; height: 600px;
  background: radial-gradient(circle, rgba(167,139,250,0.08), transparent 70%);
  top: -180px; left: -150px;
  border-radius: 50%;
}
body::after {
  content: '';
  position: fixed;
  width: 500px; height: 500px;
  background: radial-gradient(circle, rgba(34,211,238,0.06), transparent 70%);
  bottom: -120px; right: -100px;
  border-radius: 50%;
}

.card {
  width: 100%;
  max-width: 520px;
  background: #13151e;
  border-radius: 22px;
  padding: 38px 34px;
  box-shadow: 0 24px 64px rgba(0,0,0,0.4), 0 0 0 1px rgba(255,255,255,0.04);
  position: relative;
  z-index: 1;
  border: 1px solid rgba(255,255,255,0.06);
}

.logo {
  width: 54px; height: 54px;
  background: linear-gradient(135deg, #a78bfa, #06b6d4);
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 26px;
  color: #fff;
  margin-bottom: 22px;
  box-shadow: 0 8px 24px rgba(167,139,250,0.25);
}

h1 {
  font-size: 28px;
  font-weight: 800;
  margin-bottom: 4px;
  letter-spacing: -0.3px;
  color: #f4f5f9;
}

.subtitle {
  color: #6b7085;
  font-size: 14px;
  margin-bottom: 28px;
  line-height: 1.5;
}

.error {
  background: rgba(239,68,68,0.08);
  color: #f87171;
  border: 1px solid rgba(239,68,68,0.2);
  border-radius: 14px;
  padding: 12px 14px;
  margin-bottom: 18px;
  font-size: 13px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
}

label {
  display: block;
  margin-bottom: 6px;
  font-size: 13px;
  font-weight: 600;
  color: #9ca0b4;
}

.input-wrap {
  position: relative;
  margin-bottom: 18px;
}

.input-wrap .icon {
  position: absolute;
  left: 14px;
  top: 50%;
  transform: translateY(-50%);
  font-size: 16px;
  color: #4b4f63;
  pointer-events: none;
}

input {
  width: 100%;
  padding: 13px 14px 13px 42px;
  border: 1.5px solid rgba(255,255,255,0.08);
  border-radius: 14px;
  font-size: 14px;
  font-family: inherit;
  transition: all 0.2s ease;
  background: #0e1017;
  color: #e4e6ec;
}

input::placeholder { color: #3d4155; }

input:focus {
  outline: none;
  border-color: #a78bfa;
  box-shadow: 0 0 0 3px rgba(167,139,250,0.1), 0 0 20px rgba(167,139,250,0.05);
  background: #0f1119;
}

.btn {
  width: 100%;
  border: none;
  border-radius: 14px;
  padding: 14px;
  font-size: 15px;
  font-weight: 700;
  font-family: inherit;
  background: linear-gradient(135deg, #a78bfa, #06b6d4);
  color: #ffffff;
  cursor: pointer;
  margin-top: 6px;
  transition: all 0.25s ease;
  box-shadow: 0 4px 20px rgba(167,139,250,0.25);
}

.btn:hover {
  background: linear-gradient(135deg, #8b5cf6, #0891b2);
  transform: translateY(-2px);
  box-shadow: 0 8px 30px rgba(167,139,250,0.3);
}

.btn:active { transform: translateY(0); }

.divider {
  display: flex;
  align-items: center;
  margin: 22px 0 18px;
  color: #4b4f63;
  font-size: 12px;
}

.divider::before,
.divider::after {
  content: '';
  flex: 1;
  height: 1px;
  background: rgba(255,255,255,0.06);
}

.divider::before { margin-right: 12px; }
.divider::after  { margin-left: 12px; }

.links {
  display: flex;
  justify-content: center;
  gap: 22px;
  font-size: 13px;
}

.links a {
  color: #a78bfa;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.2s ease;
}

.links a:hover {
  color: #c4b5fd;
  text-decoration: underline;
}

@media screen and (max-width: 640px) {
  .grid { grid-template-columns: 1fr; }
  .card { padding: 28px 22px; }
}
</style>
</head>
<body>
	<div class="card">
		<div class="logo">&#9997;</div>
		<h1>Create account</h1>
		<p class="subtitle">Register and start browsing the bookstore instantly.</p>

    <% if (request.getAttribute("error") != null) { %>
      <div class="error">&#9888; <%= request.getAttribute("error") %></div>
    <% } %>

		<form action="${pageContext.request.contextPath }/addUser" method="post">
			<div class="grid">
				<div>
					<label for="user_fname">First Name</label>
					<div class="input-wrap">
						<span class="icon">&#128100;</span>
						<input id="user_fname" type="text" name="user_fname" placeholder="First name" required>
					</div>
				</div>
				<div>
					<label for="user_lname">Last Name</label>
					<div class="input-wrap">
						<span class="icon">&#128100;</span>
						<input id="user_lname" type="text" name="user_lname" placeholder="Last name" required>
					</div>
				</div>
			</div>

			<label for="user_email">Email</label>
			<div class="input-wrap">
				<span class="icon">&#9993;</span>
				<input id="user_email" type="text" name="user_email" placeholder="you@example.com" required>
			</div>

			<label for="user_pass">Password</label>
			<div class="input-wrap">
				<span class="icon">&#128274;</span>
				<input id="user_pass" type="password" name="user_pass" placeholder="Create a password" required>
			</div>

			<label for="user_mobile">Mobile</label>
			<div class="input-wrap">
				<span class="icon">&#128222;</span>
				<input id="user_mobile" type="text" name="user_mobile" placeholder="+91 9876543210" required>
			</div>

			<button type="submit" class="btn">Create Account</button>
		</form>

		<div class="divider">or</div>

		<div class="links">
			<a href="${pageContext.request.contextPath }/login">Already have an account?</a>
			<a href="${pageContext.request.contextPath }/bookstore">Browse bookstore</a>
		</div>
	</div>
</body>
</html>