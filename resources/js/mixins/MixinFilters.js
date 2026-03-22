export default {
    removeHtmlTags(value) {
        let regex = /(<([^>]+)>)/ig;
        return value.replace(regex, "");
    },
    camelCaseToString(value) {
        let result = value.replace(/([A-Z])/g, " $1");
        return result.charAt(0).toUpperCase() + result.slice(1);
    }
}
