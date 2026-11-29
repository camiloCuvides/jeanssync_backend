<?php
// JeansSync · BACKEND: comprobación rápida de que la API está en línea.
declare(strict_types=1);
require __DIR__ . '/api/config.php';

$baseDatos = 'ok';
try {
    db()->query('SELECT 1 FROM productos LIMIT 1');
} catch (Throwable $error) {
    $baseDatos = str_contains($error->getMessage(), "doesn't exist") ? 'sin instalar' : 'sin conexión';
}
responder(['ok' => true, 'servicio' => 'JeansSync API', 'base_de_datos' => $baseDatos]);
