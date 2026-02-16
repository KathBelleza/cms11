<?php
session_start();
include 'db.php';


if (!isset($_SESSION['user_id'])) {
    header("Location: index.php");
    exit;
}


if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $id = $_POST['id'];
    $name = $_POST['name'];
    $cat_id = $_POST['category_id'];
    $phone = $_POST['phone'];
    $email = $_POST['email'];
    $sid = $_POST['student_id'];

    
    $sql = "UPDATE contacts SET 
            name = '$name', 
            category_id = '$cat_id', 
            phone = '$phone', 
            email = '$email', 
            student_id_number = '$sid' 
            WHERE id = $id";

    if ($conn->query($sql) === TRUE) {
        header("Location: dashboard.php");
    } else {
        echo "Error updating record: " . $conn->error;
    }
}


$id = $_GET['id'];


$sql = "    
$result = $conn->query($sql);
$data = $result->fetch_assoc();


$cats = $conn->query("SELECT * FROM categories");
?>

<!DOCTYPE html>
<html>
<head>
   <link rel="stylesheet" href="style.css">
    <title>Edit Contact</title>
</head>
<body>
    <div class="form-container">
        <h2>Edit Contact</h2>
        
        <form method="POST">
            <input type="hidden" name="id" value="<?php echo $data['id']; ?>">
            
            <label>Student ID:</label>
            <input type="text" name="student_id" value="<?php echo $data['student_id_number']; ?>" required>
            
            <label>Name:</label>
            <input type="text" name="name" value="<?php echo $data['name']; ?>" required>
            
            <label>Category:</label>
            <select name="category_id">
                <?php while($c = $cats->fetch_assoc()): ?>
                    <option value="<?php echo $c['id']; ?>" <?php if($c['id'] == $data['category_id']) echo 'selected'; ?>>
                        <?php echo $c['name']; ?>
                    </option>
                <?php endwhile; ?>
            </select>
            
            <label>Phone:</label>
            <input type="text" name="phone" value="<?php echo $data['phone']; ?>">
            
            <label>Email:</label>
            <input type="email" name="email" value="<?php echo $data['email']; ?>">
            
            <button type="submit">Update Contact</button>
            <a href="dashboard.php" style="display:block; text-align:center; margin-top:10px;">Cancel</a>
        </form>
    </div>
</body>
</html>