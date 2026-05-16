<!DOCTYPE html>
<html>
<head>
    <title>Add Job</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #dce7f1;
            margin: 0;
        }

        .container {
            width: 40%;
            margin: 60px auto;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 3px 12px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
        }

        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .btn {
            background: #3b82b1;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background: #2f6d96;
        }
    </style>

</head>
<body>

<div class="container">
    <div class="card">

        <h2>Add Job</h2>

        <form action="AddJobServlet" method="post">

            <input type="text" name="title" placeholder="Enter Job Title" required><br>

            <input type="text" name="description" placeholder="Enter Description" required><br>

            <input type="text" name="role" placeholder="Enter Role" required><br>

            <input type="number" name="salary" placeholder="Enter Salary" required><br>

            <button type="submit" class="btn">Add Job</button>

        </form>

    </div>
</div>

</body>
</html>