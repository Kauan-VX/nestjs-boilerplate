# Arquivo de configuração do Webpack para melhorar hot-reload
# Este arquivo é usado automaticamente pelo NestJS

const webpack = require('webpack');

module.exports = function (options, webpack) {
  return {
    ...options,
    watchOptions: {
      poll: 1000,
      aggregateTimeout: 300,
      ignored: /node_modules/,
    },
    plugins: [
      ...options.plugins,
      new webpack.WatchIgnorePlugin({
        paths: [/node_modules/, /\.git/, /dist/],
      }),
    ],
  };
};
