//Switch Classes Function
function getAPI(){
    // For local development, use direct API connection
    return "http://127.0.0.1:8000/";
    // For production with proxy, use this instead:
    // to avoid CORS issue, use Nginx to proxy myems-api to path /api with the same ip and port as myems-web
    // return window.location.protocol+"//"+window.location.hostname+":"+window.location.port+"/api/";
}
