import ballerina/http;

listener http:Listener transformListener = new (port = 8290);

service / on transformListener {
    resource function post transform(@http:Payload Input input) returns Output|http:InternalServerError|error {
        do {
            Output output = transformed(input);
            return output;

        } on fail{
            return <http:InternalServerError>{
                body:"Transformation failed"
            };
        }
    }
}
