<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>注册</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { background:#f5f7fa; font-family:"Microsoft YaHei",sans-serif; }
    .box {
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
    }
    .card {
      width: 800px;
      height: 520px;
      background: white;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0,0,0,0.08);
      display: flex;
      overflow: hidden;
    }
    .left {
      width: 50%;
      background: #1f4e79;
    }
    .left img {
      width:100%; height:100%; object-fit:cover; display:block;
    }
    .right {
      width: 50%;
      padding: 60px 40px;
      text-align: center;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      height: 100%;
    }
    .right h2 {
      color: #1f4e79;
      font-size: 26px;
      min-height: 35px;
      line-height: 1.2;
    }
    .form-wrapper {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      gap: 18px;
      margin: 20px 0;
    }
    form {
      display: flex;
      flex-direction: column;
      gap: 18px;
    }
    input {
      padding: 14px 16px;
      border:1px solid #ddd;
      border-radius:6px;
      font-size:15px;
      outline:none;
      height: 46px;
    }
    input:focus { border-color:#1f4e79; }
    button {
      padding:14px;
      background:#1f4e79;
      color:white;
      border:none;
      border-radius:6px;
      font-size:16px;
      cursor:pointer;
      height: 46px;
    }
    button:hover { background:#163b5e; }
    .links { margin-top: auto; padding-bottom: 10px; }
    .links a { color:#1f4e79; text-decoration:none; }
    .links a:hover { text-decoration:underline; }
    .links span { color:#ddd; margin:0 15px; }
    .username-status {
      font-size: 12px;
      text-align: left;
      height: 20px;
      margin-top: -10px;
    }
    .username-status.available { color: #4caf50; }
    .username-status.taken { color: #f44336; }
    .username-status.error { color: #ff9800; }
    .form-group {
      display: flex;
      flex-direction: column;
    }
  </style>
</head>
<body>

<div class="box">
  <div class="card">
    <div class="left">
      <img src="photo/one.jpg" alt="贸易系统">
    </div>
    <div class="right">
      <h2>贸易管理系统 - 注册</h2>

      <div class="form-wrapper">
        <form action="${pageContext.request.contextPath}/RegisterServlet" method="post" id="registerForm">
          <div class="form-group">
            <input name="username" id="username" placeholder="用户名" required onblur="checkUsername()">
            <div id="usernameStatus" class="username-status"></div>
          </div>
          <input name="password" type="password" placeholder="密码" required>
          <input name="company" placeholder="所属公司全称" required>
          <button type="submit" id="submitBtn">注册</button>
        </form>
      </div>

      <div class="links">
        <a href="login1.jsp">去登录</a>
        <span>|</span>
        <a href="news">返回首页</a>
      </div>
    </div>
  </div>
</div>

<script>
// 页面加载时启用按钮
document.addEventListener('DOMContentLoaded', function() {
    document.getElementById('submitBtn').disabled = false;
});

function checkUsername() {
  var username = document.getElementById('username').value.trim();
  var statusDiv = document.getElementById('usernameStatus');
  var submitBtn = document.getElementById('submitBtn');

  if (username.length === 0) {
    statusDiv.className = 'username-status error';
    statusDiv.textContent = '请输入用户名';
    submitBtn.disabled = true;
    return;
  }
  if (!/^[\u4e00-\u9fa5]{2,6}$/.test(username)) {
    statusDiv.className = 'username-status error';
    statusDiv.textContent = '✗ 用户名必须是 2~6 个汉字！';
    submitBtn.disabled = true;
    return;
  }
  var xhr = new XMLHttpRequest();
  xhr.open('GET', 'checkUsername?username=' + encodeURIComponent(username), true);
  xhr.setRequestHeader('Content-Type', 'application/json;charset=UTF-8');

  xhr.onreadystatechange = function() {
    if (xhr.readyState === 4) {
      if (xhr.status === 200) {
        try {
          var result = JSON.parse(xhr.responseText);
          if (result.available) {
            statusDiv.className = 'username-status available';
            statusDiv.textContent = '✓ ' + result.message;
            submitBtn.disabled = false;
          } else {
            statusDiv.className = 'username-status taken';
            statusDiv.textContent = '✗ ' + result.message;
            submitBtn.disabled = true; // 用户名已存在，禁止提交
          }
        } catch (e) {
          statusDiv.className = 'username-status error';
          statusDiv.textContent = '检查失败，可尝试直接提交';
          submitBtn.disabled = false; // 解析失败时允许提交
        }
      } else {
        statusDiv.className = 'username-status error';
        statusDiv.textContent = '网络异常，可尝试直接提交';
        submitBtn.disabled = false; // 请求失败时允许提交
      }
    }
  };

  xhr.send();
}

// 表单提交前再次检查
document.getElementById('registerForm').onsubmit = function() {
  var statusDiv = document.getElementById('usernameStatus');
  if (statusDiv.classList.contains('taken')) {
    alert('用户名已被注册，请选择其他用户名');
    return false;
  }
  return true;
};
</script>

</body>
</html>