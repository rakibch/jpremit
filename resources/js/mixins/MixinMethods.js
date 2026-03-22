export default {
    fetchCountry() {
        axios.get(`/api/fetch/all/active/countries`)
            .then(response => {
                this.countryList = response.data;
            })
            .catch(error => {
                this.$buefy.snackbar.open({
                    message: error?.response?.data?.message,
                    type: 'is-danger',
                    queue: false,
                });
            })
    },
    signupLink() {
        if (/Win64|Win32/i.test(navigator.userAgent)) {
            window.open('https://system.jpremit.com/online/SignUp.aspx');
        } else if (/iPhone|iPad|iPod|ios/i.test(navigator.userAgent)) {
            window.open('https://apps.apple.com/us/app/jrf-wallet/id1479903191');
        } else if (/Android/i.test(navigator.userAgent)) {
            window.open('https://play.google.com/store/apps/details?id=com.inficare.iremit.jrf&hl=en&gl=US');
        } else {
            window.open('https://system.jpremit.com/online/SignUp.aspx');
        }
    }
}
