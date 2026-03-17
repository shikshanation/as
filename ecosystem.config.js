// PM2 Ecosystem Config — manages your Next.js process on EC2
module.exports = {
  apps: [
    {
      name: 'nextjs-app',
      script: 'node_modules/.bin/next',
      args: 'start',
      instances: 'max',          // use all CPU cores
      exec_mode: 'cluster',      // cluster mode for load balancing
      watch: false,
      env: {
        NODE_ENV: 'production',
        PORT: 3000,
      },
      error_file: './logs/err.log',
      out_file: './logs/out.log',
      log_date_format: 'YYYY-MM-DD HH:mm:ss',
      max_memory_restart: '1G',
    },
  ],
};
