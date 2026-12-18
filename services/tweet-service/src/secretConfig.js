const fs = require('fs');

const secretDir = process.env.SECRET_DIR || '/mnt/secrets';

function readSecret(name, { required = false, defaultValue = '' } = {}) {
    const envValue = process.env[name];
    if (envValue !== undefined && envValue !== '') return envValue;

    try {
        const value = fs.readFileSync(`${secretDir}/${name}`, 'utf8').trim();
        if (value) return value;
    } catch (error) {
        if (error.code !== 'ENOENT' && error.code !== 'ENOTDIR') {
            throw error;
        }
    }

    if (required) throw new Error(`missing secret ${name} in ${secretDir} or environment`);
    return defaultValue;
}

function readDatabaseUrl() {
    const url = readSecret('DATABASE_URL');
    if (url) return url;

    const host = readSecret('db-host', { required: true });
    const port = readSecret('db-port', { defaultValue: '5432' });
    const username = readSecret('db-user', { required: true });
    const password = readSecret('db-password', { required: true });
    const database = readSecret('db-name', { required: true });
    return `postgresql://${encodeURIComponent(username)}:${encodeURIComponent(password)}@${host}:${port}/${encodeURIComponent(database)}`;
}

function readRabbitmqUrl() {
    const url = readSecret('RABBITMQ_URL');
    if (url) return url;

    const username = readSecret('rabbitmq-user');
    const password = readSecret('rabbitmq-password');
    const host = readSecret('rabbitmq-host', { defaultValue: 'rabbitmq-service:5672' });
    if (!username || !password) return '';
    const vhost = readSecret('rabbitmq-vhost', { defaultValue: '' });
    return `amqp://${encodeURIComponent(username)}:${encodeURIComponent(password)}@${host}/${encodeURIComponent(vhost)}`;
}

module.exports = { readSecret, readDatabaseUrl, readRabbitmqUrl };
