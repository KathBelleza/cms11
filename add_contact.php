<?php
session_start();
include 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST['name'];
    $cat_id = $_POST['category_id'];
    $phone = $_POST['phone'];
    $email = $_POST['email'];
    $sid = $_POST['student_id'];

    $stmt = $conn->prepare("INSERT INTO contacts (category_id, name, phone, email, student_id_number) VALUES (?, ?, ?, ?, ?)");
    $stmt->bind_param("issss", $cat_id, $name, $phone, $email, $sid);
    
    if ($stmt->execute()) {
        header("Location: dashboard.php");
    } else {
        echo "Error: " . $conn->error;
    }
}


$cats = $conn->query("SELECT * FROM categories");
?>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="form-container">
        <h2>Add Contact</h2>
        <form method="POST">
            <input type="text" name="student_id" placeholder="Student ID (e.g. 2023-001)" required>
            <input type="text" name="name" placeholder="Full Name" required>
            
            <select name="category_id">
                <?php while($c = $cats->fetch_assoc()): ?>
                    <option value="<?php echo $c['id']; ?>"><?php echo $c['name']; ?></option>
                <?php endwhile; ?>
            </select>
            
            <input type="text" name="phone" placeholder="Phone Number">
            <input type="email" name="email" placeholder="Email Address">
            
            <button type="submit">Save Contact</button>
      
<a href="dashboard.php" class="btn-cancel">Cancel</a>
        </form>
    </div>
</body>
</html>