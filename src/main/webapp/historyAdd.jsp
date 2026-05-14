<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>单条添加历史报价</title>
    <link rel="stylesheet" href="css/common.css">
    <style>
        .main{width:1100px;margin:20px auto;}
        .box{border:1px solid #ccc;padding:20px;margin:10px 0;border-radius:8px;}
        table{border-collapse:collapse;width:100%;}
        th,td{border:1px solid #ccc;padding:8px;text-align:center;}
        .btn{padding:8px 16px;margin:5px;cursor:pointer;border:none;border-radius:4px;background:#909399;color:white;text-decoration:none;display:inline-block;}
        .btn:hover{background:#78909c;}
        .btn-primary{background:#2196f3;}
        .btn-primary:hover{background:#1976d2;}
        .btn-success{background:#4caf50;}
        .btn-success:hover{background:#388e3c;}
        input,textarea,select{padding:8px;border:1px solid #ddd;border-radius:4px;}
        .form-group{margin:15px 0;}
        .form-group label{display:inline-block;width:100px;}
        .product-item{background:#f8f9fa;padding:15px;margin:10px 0;border-radius:8px;border:1px solid #e9ecef;}
        .remove-product{background:#f44336;color:white;border:none;padding:5px 10px;border-radius:4px;cursor:pointer;}
        .remove-product:hover{background:#d32f2f;}
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="main">
    <div class="box">
        <h3>单条添加历史报价</h3>
        <p style="color: #666; margin-bottom: 20px;">在此页面添加单条历史报价记录，可作为后续报价参考。</p>
    </div>

    <div class="box">
        <form action="historyAdd" method="post">
            <div class="form-group">
                <label>批次号：</label>
                <input type="text" name="batchNo" placeholder="输入批次号" required style="width:300px;">
            </div>
            <div class="form-group">
                <label>用户名：</label>
                <input type="text" name="username" placeholder="输入用户名" required style="width:300px;">
            </div>
            <div class="form-group">
                <label>员工备注：</label>
                <textarea name="staffRemark" rows="3" placeholder="填写备注信息" style="width:500px;"></textarea>
            </div>

            <h4>产品明细</h4>
            <div id="productList">
                <div class="product-item">
                    <h5>产品 1</h5>
                    <div class="form-group">
                        <label>产品名称：</label>
                        <input type="text" name="productName" placeholder="输入产品名称" required style="width:300px;">
                    </div>
                    <div class="form-group">
                        <label>数量：</label>
                        <input type="number" name="quantity" placeholder="输入数量" required style="width:100px;">
                    </div>
                    <div class="form-group">
                        <label>单价：</label>
                        <input type="number" step="0.01" name="unitPrice" placeholder="输入单价" required style="width:100px;">
                    </div>
                </div>
            </div>
            <div style="margin: 15px 0;">
                <button type="button" class="btn btn-success" onclick="addProduct()">+ 添加产品</button>
            </div>

            <div class="form-group">
                <label>总报价：</label>
                <input type="number" step="0.01" name="totalPrice" placeholder="输入总报价" required style="width:200px;">
            </div>

            <div class="form-group">
                <label>是否收藏：</label>
                <input type="checkbox" name="isFavorite" value="1"> 加入收藏
            </div>

            <button type="submit" class="btn btn-primary">保存添加</button>
            <a href="historyInquiryList" class="btn">取消</a>
        </form>
    </div>
</div>

<script>
    let productCount = 1;

    function addProduct() {
        productCount++;
        const productList = document.getElementById('productList');
        const newProduct = document.createElement('div');
        newProduct.className = 'product-item';
        newProduct.innerHTML = `
            <h5>产品 ${productCount}</h5>
            <div class="form-group">
                <label>产品名称：</label>
                <input type="text" name="productName" placeholder="输入产品名称" required style="width:300px;">
            </div>
            <div class="form-group">
                <label>数量：</label>
                <input type="number" name="quantity" placeholder="输入数量" required style="width:100px;">
            </div>
            <div class="form-group">
                <label>单价：</label>
                <input type="number" step="0.01" name="unitPrice" placeholder="输入单价" required style="width:100px;">
            </div>
            <div style="margin-top: 10px;">
                <button type="button" class="remove-product" onclick="removeProduct(this)">删除产品</button>
            </div>
        `;
        productList.appendChild(newProduct);
    }

    function removeProduct(button) {
        if (productCount > 1) {
            const productItem = button.parentElement.parentElement;
            productItem.remove();
            productCount--;
            // 重新编号
            const productItems = document.querySelectorAll('.product-item');
            productItems.forEach((item, index) => {
                item.querySelector('h5').textContent = `产品 ${index + 1}`;
            });
        } else {
            alert('至少需要保留一个产品');
        }
    }
</script>
</body>
</html>