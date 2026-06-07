<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>添加产品</title>
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div style="width:600px;margin:20px auto;">
    <h2>添加产品</h2>
    <form action="productAdd" method="post" enctype="multipart/form-data">
        名称：<input name="pname" required><br><br>
        价格：<input name="price" type="number" step="0.01" required><br><br>
        规格：<input name="specs" placeholder="例如：大号,中号,小号"><br><br>
        图片：<input type="file" name="photo" accept="image/*" style="padding: 5px;"><br><br>
        介绍：<textarea name="intro" rows="5" cols="30"></textarea><br><br>
        <button type="submit">保存</button>
    </form>

    <hr>
    <h3>批量导入 (Excel)</h3>
    <form action="productImport" method="post" enctype="multipart/form-data">
        选择Excel文件: <input type="file" name="excelFile" accept=".xlsx, .xls" required>
        <button type="submit">导入</button>
    </form>
    <p style="font-size: 0.8em; color: #666;">注意：Excel格式应为：名称、价格、介绍、规格、图片路径（从第二行开始）</p>
</div>
</body>
</html>