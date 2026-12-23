<?php
declare(strict_types=1);
session_start();
function envv(string $key, string $default=''): string { return getenv($key) !== false ? (string)getenv($key) : $default; }
function db(): PDO {
 static $pdo=null;
 if ($pdo===null) {
  $dsn='mysql:host='.envv('DB_HOST','db').';port='.envv('DB_PORT','3306').';dbname='.envv('DB_NAME','vanguard_sis').';charset=utf8mb4';
  $pdo=new PDO($dsn,envv('DB_USER','sis_app'),envv('DB_PASSWORD'),[
   PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
   PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,
   PDO::ATTR_EMULATE_PREPARES=>false
  ]);
 }
 return $pdo;
}
function h(?string $v): string { return htmlspecialchars($v ?? '',ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8'); }
function csrf(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function verify_csrf(): void { if(!hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(419);exit('Invalid form token');} }
function require_login(): void { if(empty($_SESSION['user_id'])){header('Location: /login.php');exit;} }
