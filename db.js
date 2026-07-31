const mysql = require('mysql2');

// Conexión con phpMyAdmin / XAMPP
const pool = mysql.createPool({
    host: 'localhost',
    user: 'root',          // Usuario por defecto en XAMPP
    password: '',          // Contraseña por defecto en XAMPP
    database: 'laboratorio_db', // Verifica que este nombre coincida con tu BD en phpMyAdmin
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

// Probar conexión
pool.getConnection((err, connection) => {
    if (err) {
        console.error('❌ Error al conectar a la base de datos:', err.message);
    } else {
        console.log('✅ Conexión exitosa a la base de datos MySQL');
        connection.release();
    }
});

module.exports = pool.promise();