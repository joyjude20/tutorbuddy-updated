<?php
declare(strict_types=1);

$dsn = sprintf('mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4', getenv('DB_HOST') ?: '127.0.0.1', getenv('DB_PORT') ?: '3306', getenv('DB_DATABASE') ?: 'tutor_buddy');
$pdo = new PDO($dsn, getenv('DB_USERNAME') ?: 'root', getenv('DB_PASSWORD') ?: '', [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);

$tables = $pdo->query("SHOW TABLES")->fetchAll(PDO::FETCH_COLUMN);
foreach (['users', 'bookings'] as $table) {
    if (!in_array($table, $tables, true)) {
        fwrite(STDERR, "Missing table: {$table}\n");
        exit(1);
    }
}

$expected = [
    'users' => ['id','first_name','last_name','email','password_hash','role','city','subjects','availability'],
    'bookings' => ['id','student_id','tutor_id','subject','session_date','duration_minutes','status'],
];
foreach ($expected as $table => $columns) {
    $actual = $pdo->query("SHOW COLUMNS FROM `{$table}`")->fetchAll(PDO::FETCH_COLUMN);
    foreach ($columns as $column) {
        if (!in_array($column, $actual, true)) {
            fwrite(STDERR, "Missing {$table}.{$column}\n");
            exit(1);
        }
    }
}

$hash = password_hash('TutorBuddy-test-password', PASSWORD_DEFAULT);
if (!password_verify('TutorBuddy-test-password', $hash)) {
    fwrite(STDERR, "Password hashing smoke test failed\n");
    exit(1);
}

echo "Tutor Buddy smoke checks passed.\n";
