function handler(event) {
    var request = event.request;
    var uri = request.uri;

    // Normalize trailing slashes while preserving the API root.
    if (uri.length > 1 && uri.charAt(uri.length - 1) === '/') {
        request.uri = uri.substring(0, uri.length - 1);
    }

    return request;
}
