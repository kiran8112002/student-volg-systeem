<?php
//Import PHPMailer classes into the global namespace
//These must be at the top of your script, not inside a function
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

session_start();

//Load Composer's autoloader
require 'vendor/autoload.php';

include 'conn.php';
$msg = "";

if (isset($_POST['submit'])) {
    $name = mysqli_real_escape_string($conn, $_POST['name']);
    $email = mysqli_real_escape_string($conn, $_POST['email']);
    $password = mysqli_real_escape_string($conn, ($_POST['password']));
    $confirm_password = mysqli_real_escape_string($conn, ($_POST['confirm-password']));
    $code = mysqli_real_escape_string($conn, (rand()));

    if (mysqli_num_rows(mysqli_query($conn, "SELECT * FROM users WHERE usersEmail='{$email}'")) > 0) {
        $msg = "<div class= 'alert alert-danger'>{$email} - This email already exists.</div>";
    } else {
        if ($password === $confirm_password) {

            // Function to check if a user is an admin based on email address
            $role_extension = explode("@", $email)[1];
            if ($role_extension != "student.natin.sr" && $role_extension != "docent.natin.sr" && $role_extension != "natin.sr") {
                $msg = "<div class='alert alert-danger'>This email adress is not a part of your organization.</div>";
            } else {
                $msg = "<div class='alert alert-danger'>U have access</div>";
                $sql = "INSERT INTO users (usersName, usersEmail, usersPwd, code) VALUES ('{$name}', '{$email}', '{$password}', '{$code}')";
                $result = mysqli_query($conn, $sql);


                if ($result) {
                    echo "<div style='display: none;'>";
                    //Create an instance; passing `true` enables exceptions
                    $mail = new PHPMailer(true);

                    try {
                        //Server settings
                        $mail->SMTPDebug = SMTP::DEBUG_SERVER;                      //Enable verbose debug output
                        $mail->isSMTP();                                            //Send using SMTP
                        $mail->Host       = 'smtp.gmail.com';                     //Set the SMTP server to send through
                        $mail->SMTPAuth   = true;                                   //Enable SMTP authentication
                        $mail->Username   = 'mahadewkiran15@gmail.com';                     //SMTP username
                        $mail->Password   = 'fcixquslrjtzyljy';                               //SMTP password
                        $mail->SMTPSecure = PHPMailer::ENCRYPTION_SMTPS;            //Enable implicit TLS encryption
                        $mail->Port       = 465;                                    //TCP port to connect to; use 587 if you have set `SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS`

                        //Recipients
                        $mail->setFrom('mahadewkiran15@gmail.com');
                        $mail->addAddress($email);

                        //Content
                        $mail->isHTML(true);                                  //Set email format to HTML
                        $mail->Subject = 'no reply';
                        $mail->Body    = 'Here is the verification link <b><a href="http://localhost/Project_Webapp/?verification=' . $code . '">http://localhost/Project_Webapp/?verification=' . $code . '</a></b>';

                        $mail->send();
                        echo 'Message has been sent';
                    } catch (Exception $e) {
                        echo "Message could not be sent. Mailer Error: {$mail->ErrorInfo}";
                    }
                    echo "</div>";
                    $msg = "<div class='alert alert-info'>We've send a verification link on your email account. </div>";
                } else {
                    $msg = "div class='alert alert-info'>Something went wrong!</div>";
                }
            }
        } else {
            $msg = "<div class= 'alert alert-danger'>Password and Confirm Password do not match</div>";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up Natin-ICT</title>
    <link rel="stylesheet" href="./css/login.css">
    <!-- Google Icons CSS -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded">

    <script src="https://kit.fontawesome.com/af562a2a63.js" crossorigin="anonymous"></script>

</head>

<body>
    <!-- form section start -->
    <section class="w3l-mockup-form">
        <div class="container">
            <!-- /form -->
            <div class="workinghny-form-grid">
                <div class="main-mockup">
                    <div class="w3l_form align-self">
                        <div class="left_grid_info">
                            <img src="./images/Signup.png" alt="">
                        </div>
                    </div>
                    <div class="content-wthree">
                        <h2>Register Now</h2>
                        <p>Fill in all the required details to register you in Natin-ICT.</p>
                        <?php echo $msg; ?>
                        <form action="" method="post">
                            <input type="text" class="name" name="name" placeholder="Your Name" value="<?php if (isset($_POST['submit'])) {
                                                                                                            echo $name;
                                                                                                        } ?>" required>
                            <input type="email" class="email" name="email" placeholder="Email" value="<?php if (isset($_POST['submit'])) {
                                                                                                            echo $email;
                                                                                                        } ?>" required>
                            <input type="password" class="password" name="password" placeholder="Password" required>
                            <input type="password" class="confirm-password" name="confirm-password" placeholder="Confirm Password" required>
                            <button name="submit" class="btn" type="submit">Register</button>
                        </form>
                        <div class="social-icons">
                            <p>Have an account! <a href="index.php">Login</a>.</p>
                        </div>
                    </div>
                </div>
            </div>
            <!-- //form -->
        </div>
    </section>

    <script src="js/jquery.min.js"></script>
    <script>
        $(document).ready(function(c) {
            $('.alert-close').on('click', function(c) {
                $('.main-mockup').fadeOut('slow', function(c) {
                    $('.main-mockup').remove();
                });
            });
        });
    </script>

</body>

</html>