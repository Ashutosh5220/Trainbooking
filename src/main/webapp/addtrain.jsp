<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Product</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        /* Center form container only */
        .main-container {
            display: flex;
            justify-content: center;
            margin-top: 50px;
        }

        form {
            width: 500px;
            padding: 20px;
            background: white;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        h1, h6 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }

        input {
            width: 96%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #aaa;
            border-radius: 4px;
        }

        img {
            margin-top: auto;
            width: 300px;
            height: auto;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            margin-top: 20px;
            padding: 10px;
            width: 100%;
            border: none;
            border-radius: 4px;
            background-color: #28a745;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <!-- Navbar always at top -->
    <jsp:include page="Navbar.jsp"></jsp:include>

    <!-- Form centered below navbar -->
    <div class="main-container">
        <div class="form-container">
            <h6>Add Train:</h6>
            <form action="Add_Train" method="post">
                <div class="input-group">
                    <label>Train Name</label>
                    <input type="text" name="t_name" placeholder="Enter train name">
                </div>
                <div class="input-group">
                    <label>Train number</label>
                    <input type="number" name="number" placeholder="Enter train number">
                </div>
                <div class="input-group">
                    <label>No of Seat</label>
                    <input type="number" name="seat" placeholder="Enter no of seat" >
                </div>
                <div class="input-group">
                    <label>Image 1 URL</label>
                    <input type="url" name="Img1" placeholder="Enter image 1 link">
                </div>
                <div class="input-group">
                    <label>Image 2 URL</label>
                    <input type="url" name="Img2" placeholder="Enter image 2 link">
                </div>
                <button type="submit">Add Train</button>
            </form>
        </div>
    </div>
</body>
</html>
