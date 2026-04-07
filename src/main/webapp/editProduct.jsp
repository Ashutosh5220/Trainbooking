<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String tname = "", img1 = "", img2 = "";
    double number = 0;  // train number (double in DB)
    int seat = 0;       // seats (int in DB)

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/train", "root", "ashu202002");
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM admin WHERE id = ?");
        ps.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            tname = rs.getString("T_NAME");  
            number = rs.getDouble("NUMBER");  
            seat = rs.getInt("SEAT");         
            img1 = rs.getString("IMG1");
            img2 = rs.getString("IMG2");
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Train</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('https://thumbs.dreamstime.com/b/children-sitting-waiting-train-to-go-home-miss-168674031.jpg') 
                        no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.55); 
            z-index: -1;
        }

        .container-card {
            max-width: 500px;
            margin: 60px auto;
            padding: 30px;
            border-radius: 15px;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.4);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        .btn-primary {
            width: 100%;
            border-radius: 20px;
            padding: 10px;
        }
    </style>
</head>
<body>

<div class="container-card">
    <h2>Edit Train</h2>
    <form action="UpdateProduct" method="post">
        <input type="hidden" name="id" value="<%=id%>">

        <div class="mb-3">
            <label class="form-label">Train Name</label>
            <input type="text" class="form-control" name="t_name" value="<%=tname%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Train Number</label>
            <input type="number" class="form-control" step="0.01" name="number" value="<%=number%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Seats</label>
            <input type="number" class="form-control" name="seat" value="<%=seat%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Image 1 URL</label>
            <input type="text" class="form-control" name="Img1" value="<%=img1%>">
        </div>

        <div class="mb-3">
            <label class="form-label">Image 2 URL</label>
            <input type="text" class="form-control" name="Img2" value="<%=img2%>">
        </div>

        <button type="submit" class="btn btn-primary">Update Train</button>
    </form>
</div>

</body>
</html>
