<?php
    if(isset($_COOKIE['userName'])){
        header("location:dashboard.php");
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="./style.css">
    <title>ATCS Admin</title>
</head>
<body>

    <div class="adminLogin">
       <div class="loginBox">
            <form action="" method="POST">
                <h2>Login Here</h2>
                <lable>Admin User</lable><br>
                <input type="text" name="admin_user" autocomplete="off" required><br>
                <lable>Admin Password</lable><br>
                <input type="password" name="admin_pwd" autocomplete="off" required><br>
                <input type="submit" value="Log In" name='submit'  id="loginBtn"><br>
                <?php
                ?>
            </form>
        </div>
    </div>
    <?php
    
        if(isset($_REQUEST['submit'])){
            require_once('../connection.php');

            $admin_user = $_REQUEST['admin_user'];
            $admin_pass = $_REQUEST['admin_pwd'];

            $selectQuery = "SELECT id FROM admin_login WHERE admin_user = '$admin_user' && admin_pwd = '$admin_pass'";
            $runQuery = mysqli_query($conn,$selectQuery);
            $check = mysqli_num_rows($runQuery);
            if($check === 1){
                header('location:dashboard.php');
                setcookie("userName", $admin_user, time() + (86400 * 30),);
            }else{
                echo '<h3 style="color:red;text-align:center">Invalid username or password !</h3>';
            }
        }
    
    ?>

</body>
</html>