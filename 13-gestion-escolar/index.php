<?php
declare(strict_types=1);
require __DIR__ . '/functions.php';
require __DIR__ . '/config.php';
$app = require __DIR__ . '/app-config.php';
$fields = $app['fields'];
$table = $app['table'];
$action = $_GET['action'] ?? 'list';
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT) ?: 0;
$pdo = db();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_csrf();
    $postAction = $_POST['form_action'] ?? '';
    if ($postAction === 'delete') {
        $deleteId = filter_input(INPUT_POST, 'id', FILTER_VALIDATE_INT) ?: 0;
        $stmt = $pdo->prepare("DELETE FROM `$table` WHERE id = ?");
        $stmt->execute([$deleteId]);
        flash('Registro eliminado correctamente.');
        header('Location: index.php'); exit;
    }
    if ($postAction === 'save') {
        $values = [];
        $errors = [];
        foreach ($fields as $field) {
            $key = $field['name'];
            $value = trim((string)($_POST[$key] ?? ''));
            if ($field['required'] && $value === '') $errors[] = 'El campo ' . $field['label'] . ' es obligatorio.';
            if ($field['type'] === 'email' && $value !== '' && !filter_var($value, FILTER_VALIDATE_EMAIL)) $errors[] = 'El correo electrónico no es válido.';
            $values[$key] = $value === '' ? null : $value;
        }
        if ($errors) {
            flash(implode(' ', $errors), 'error');
            header('Location: index.php?action=' . (!empty($_POST['id']) ? 'edit&id=' . (int)$_POST['id'] : 'new')); exit;
        }
        $editId = (int)($_POST['id'] ?? 0);
        if ($editId > 0) {
            $sets = implode(', ', array_map(fn($f) => '`' . $f['name'] . '` = ?', $fields));
            $stmt = $pdo->prepare("UPDATE `$table` SET $sets WHERE id = ?");
            $stmt->execute([...array_values($values), $editId]);
            flash('Registro actualizado correctamente.');
        } else {
            $columns = implode(', ', array_map(fn($f) => '`' . $f['name'] . '`', $fields));
            $marks = implode(', ', array_fill(0, count($fields), '?'));
            $stmt = $pdo->prepare("INSERT INTO `$table` ($columns) VALUES ($marks)");
            $stmt->execute(array_values($values));
            flash('Registro creado correctamente.');
        }
        header('Location: index.php'); exit;
    }
}

$record = [];
if (in_array($action, ['new','edit'], true)) {
    if ($action === 'edit' && $id > 0) {
        $stmt = $pdo->prepare("SELECT * FROM `$table` WHERE id = ?");
        $stmt->execute([$id]);
        $record = $stmt->fetch() ?: [];
        if (!$record) { flash('No se encontró el registro.', 'error'); header('Location: index.php'); exit; }
    }
} else {
    $action = 'list';
}
$search = trim((string)($_GET['q'] ?? ''));
$sql = "SELECT * FROM `$table`";
$params = [];
if ($search !== '') {
    $parts = array_map(fn($f) => '`' . $f['name'] . '` LIKE ?', $fields);
    $sql .= ' WHERE ' . implode(' OR ', $parts);
    $params = array_fill(0, count($fields), '%' . $search . '%');
}
$sql .= ' ORDER BY id DESC LIMIT 200';
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$rows = $stmt->fetchAll();
$flash = take_flash();
function field_input(array $field, mixed $value): string {
    $name = e($field['name']); $label = e($field['label']);
    $required = $field['required'] ? ' required' : '';
    $type = $field['type'];
    if ($type === 'textarea') return '<textarea name="' . $name . '" id="' . $name . '"' . $required . '>' . e($value) . '</textarea>';
    if ($type === 'select') {
        $html = '<select name="' . $name . '" id="' . $name . '"' . $required . '><option value="">Selecciona...</option>';
        foreach ($field['options'] as $option) $html .= '<option value="' . e($option) . '"' . ((string)$value === (string)$option ? ' selected' : '') . '>' . e($option) . '</option>';
        return $html . '</select>';
    }
    $inputType = in_array($type, ['text','email','tel','number','date'], true) ? $type : 'text';
    return '<input type="' . $inputType . '" name="' . $name . '" id="' . $name . '" value="' . e($value) . '"' . $required . '>';
}
?>
<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= e($app['title']) ?></title><link rel="stylesheet" href="assets/styles.css">
</head>
<body>
<header class="topbar"><a class="brand" href="index.php"><span class="brand-mark">M&amp;C</span><span class="brand-name">TECHNOLOGIES</span></a><span class="top-caption">PORTAFOLIO DE DESARROLLO · <?= e($app['title']) ?></span></header>
<main class="container">
<section class="intro"><div><span class="eyebrow">SOLUCIONES DIGITALES</span><h1><?= e($app['title']) ?></h1><p><?= e($app['subtitle']) ?></p></div><a class="button primary" href="index.php?action=new">+ Nuevo registro</a></section>
<?php if ($flash): ?><div class="alert <?= e($flash['type']) ?>"><?= e($flash['message']) ?></div><?php endif; ?>
<?php if ($action === 'new' || $action === 'edit'): ?>
<section class="panel form-panel"><div class="panel-head"><div><h2><?= $action === 'edit' ? 'Editar registro' : 'Crear registro' ?></h2><p>Completa la información solicitada.</p></div><a class="button ghost" href="index.php">Volver</a></div>
<form method="post" action="index.php"><input type="hidden" name="csrf" value="<?= e(csrf_token()) ?>"><input type="hidden" name="form_action" value="save"><input type="hidden" name="id" value="<?= (int)($record['id'] ?? 0) ?>">
<div class="form-grid">
<?php foreach ($fields as $field): ?><div class="field <?= $field['type'] === 'textarea' ? 'wide' : '' ?>"><label for="<?= e($field['name']) ?>"><?= e($field['label']) ?><?= $field['required'] ? ' *' : '' ?></label><?= field_input($field, $record[$field['name']] ?? '') ?></div><?php endforeach; ?>
</div><div class="form-actions"><button class="button primary" type="submit">Guardar registro</button><a class="button ghost" href="index.php">Cancelar</a></div></form></section>
<?php else: ?>
<section class="stats"><article class="stat"><span>Registros encontrados</span><strong><?= count($rows) ?></strong></article><article class="stat"><span>Módulo</span><strong>01</strong></article><article class="stat"><span>Estado</span><strong class="online">Activo</strong></article></section>
<section class="panel"><div class="panel-head"><div><h2>Listado de registros</h2><p>Consulta, busca, crea, edita o elimina información.</p></div><form class="search" method="get"><input type="search" name="q" value="<?= e($search) ?>" placeholder="Buscar..."><button class="button dark">Buscar</button></form></div>
<div class="table-wrap"><table><thead><tr><th>ID</th><?php foreach ($fields as $field): ?><th><?= e($field['label']) ?></th><?php endforeach; ?><th>Acciones</th></tr></thead><tbody>
<?php if (!$rows): ?><tr><td colspan="<?= count($fields)+2 ?>" class="empty">No hay registros todavía. Crea el primero.</td></tr><?php endif; ?>
<?php foreach ($rows as $row): ?><tr><td>#<?= (int)$row['id'] ?></td><?php foreach ($fields as $field): ?><td><?= e($row[$field['name']] ?? '') ?></td><?php endforeach; ?><td class="actions"><a href="index.php?action=edit&id=<?= (int)$row['id'] ?>">Editar</a><form method="post" onsubmit="return confirm('¿Eliminar este registro?')"><input type="hidden" name="csrf" value="<?= e(csrf_token()) ?>"><input type="hidden" name="form_action" value="delete"><input type="hidden" name="id" value="<?= (int)$row['id'] ?>"><button class="link-danger">Eliminar</button></form></td></tr><?php endforeach; ?>
</tbody></table></div><p class="hint">Se muestran hasta 200 registros. Utiliza el buscador para filtrar resultados.</p></section>
<?php endif; ?>
<footer>© <?= date('Y') ?> M&C Technologies · Proyecto de portafolio demostrativo</footer>
</main></body></html>
