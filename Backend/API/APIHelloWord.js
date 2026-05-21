const http = require ('http');

const hostname = '0.0.0.0';
const port = 3000;

//funcao ara manipular as rquisicoes '

const requestHandler = (req, res) =>{
    res.statusCode = 200;
    res.setHeader ('content-type', 'application/json');

if (req.url === '/hello' && req.method === 'GET'){
    res.end(JSON.stringify({
        message: "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
    }))

    }
    else{
        res.statusCode = 404;
        res.end(JSON.stringify({
            message: "rota nao encontrada"
        }))
    }
};
const server = http.createServer(requestHandler);

server.listen(port, hostname, () => {
    console.log(`Servidor rodado em http://${hostname}:${port}/`);
});