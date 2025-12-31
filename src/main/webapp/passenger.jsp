<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PASSENNGER DETAILS</title>
</head>
<style>
    body {
        margin: 0;
        padding: 0;
        background-color: whitesmoke;
    }

    .container {
        width: 100%;
        max-width: 480px;
        max-height:70%;
        background: beige;
        border-radius: 16px;
        padding: 2rem;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
    }

    .bg {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100%;
        min-height: 100vh;
    }

    h2 {
        text-align: center;
        font-size: 1.8rem;
        margin-bottom: 1.5rem;
        color: #222;
    }

    form {
        display: flex;
        flex-direction: column;
        font-size: larger;
        font-weight: 500;
    }

    label {
        font-size: 1.1 rem;
        font-weight: bolder;
        color: #444;
    }

    input {
        height: 48px;
        padding: 0 1rem;
        border-radius: 10px;
        border: 1px solid #ccc;
        font-size: 1rem;
    }

    input:focus {
        outline: none;
        border-color: #ffb703;
        box-shadow: 0 0 0 3px rgba(255, 183, 3, 0.2);
    }

    button {
        height: 50px;
        margin-top: 0.5rem;
        border-radius: 12px;
        border: none;
        background: #ffb703;
        font-size: 1rem;
        font-weight: 700;
        cursor: pointer;
        transition: background 0.2s ease;
    }

    button:hover {
        background: #f1a800;
    }
</style>

<body class="bg">

    <div class="container">
        <h2>PASSENGER DETAILS</h2>
        <hr>

        <form action="passenger" method="post" id="passengerForm">

            <label>Name:</label><br>
            <input type="text" id="name" name="name" placeholder="Enter name"><br>

            <label>Age:</label><br>
            <input type="number" id="age" name="age" min="12" max="90" placeholder="Enter Age"><br>

            <label>Gender:</label><br>
            <input type="text" id="gender" name="gender" placeholder="Enter Gender"><br>

            <label>Email:</label><br>
            <input type="text" id="email" name="email" placeholder="Enter Email"><br><br>

            <button  onclick="return validateForm()" type="submit">Next</button>
        </form>
    </div>

    <script>
        function validateForm() {

            let name = document.getElementById("name").value.trim();
            let age = document.getElementById("age").value;
            let gender = document.getElementById("gender").value.trim();
            let email = document.getElementById("email").value.trim();

            // Name validation
            if (name.length < 3 || !/^[A-Za-z ]+$/.test(name)) {
                alert("Name must contain only letters and be at least 3 characters long");
                return false;
            }

            // Age validation
            if (age === "" || age < 12) {
                alert("Age must be 12 or above");
                return false;
            }

            // Gender validation
            if (!/^[A-Za-z]+$/.test(gender)) {
                alert("Gender must contain only letters (Male/Female/Other)");
                return false;
            }
            let emailPattern = /^[a-zA-Z0-9._%+-]+@(gmail\.com|kce\.ac\.in)$/;

            if (!emailPattern.test(email)) {
                alert("Email must end with @gmail.com or @kce.ac.in");
                return false;
            }

            // If all validations pass
            return true;
        }
    </script>


</body>

</html>