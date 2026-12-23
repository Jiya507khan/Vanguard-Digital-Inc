<?php
header('Content-Type: application/json');
try { require dirname(__DIR__).'/config.php'; db()->query('SELECT 1'); echo json_encode(['status'=>'ok','database'=>'reachable']); }
catch(Throwable $e){ http_response_code(503); echo json_encode(['status'=>'error']); }
