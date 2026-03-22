<template>
    <div class="mobile-app d-flex w-100 mx-auto">
        <div class="left w-50 mx-4">
            <div class="mobile">
                <img :src="mobileApp" alt="mobile-app-layer">
            </div>
            <div class="points d-flex flex-column justify-content-between w-25">
                <div class="point-row d-flex align-items-center">
                    <img :src="mobileAppPoint1" alt="touch-id">
                    <div class="point-title">{{ cLang.touch_id }}</div>
                </div>
                <div class="point-row d-flex align-items-center">
                    <img :src="mobileAppPoint2" alt="transparent-estimates">
                    <div class="point-title">{{ cLang.transparent_estimates }}</div>
                </div>
                <div class="point-row d-flex align-items-center">
                    <img :src="mobileAppPoint3" alt="track-remittance">
                    <div class="point-title">{{ cLang.track_remittance }}</div>
                </div>
                <div class="point-row d-flex align-items-center">
                    <img :src="mobileAppPoint4" alt="domestic-money-transfer">
                    <div class="point-title">{{ cLang.dom_mon_trans }}</div>
                </div>
                <div class="point-row d-flex align-items-center">
                    <img :src="mobileAppPoint5" alt="international-remittance">
                    <div class="point-title">{{ cLang.int_remit }}</div>
                </div>
            </div>
        </div>
        <div class="right w-35 d-flex flex-column mt-5">
            <div class="title text-center mx-auto">{{ cLang.jrf_wallet_mobile_app }}</div>
            <div class="text-center mx-auto py-2">
                <img :src="walletQrCode" class="w-30" alt="">
            </div>
            <div class="subtitle text-center">
                {{ cLang.fast_simple_secure_way_remittance }}
            </div>
            <div class="store-section d-flex justify-content-between">
                <img :src="playStore"
                     @click="linkOpenTab('https://play.google.com/store/apps/details?id=com.inficare.iremit.jrf&hl=en&gl=US')"
                     alt="">
                <img :src="appStore"
                     @click="linkOpenTab('https://apps.apple.com/jp/app/jrf-wallet/id1479903191?l=en')" alt="">
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        data() {
            return {
                mobileApp: "/images/Mobilelayer.png",
                mobileAppPoint1: "/images/1TouchID.png",
                mobileAppPoint2: "/images/2TransparentEstimates.png",
                mobileAppPoint3: "/images/3TrackRemit.png",
                mobileAppPoint4: "/images/4DomesticMoney.png",
                mobileAppPoint5: "/images/5IntRemit.png",
                appStore: "/images/appstore.png",
                playStore: "/images/playstore.png",
                walletQrCode: "/images/JRF_Wallet_QR.png",
            };
        },
        methods: {
            linkOpenTab(link) {
                window.open(link)
            },
            redWalletCard() {
                axios.get(`/api/top/redcard`)
                    .then(response => {
                        this.redWallet = response.data;

                        if (this.activeLang == 'en') {
                            this.redWalletSec01 = this.redWallet.online_trans_en;
                            this.redWalletSec02 = this.redWallet.multi_benef_en;
                            this.redWalletSec03 = this.redWallet.use_multi_atm_en;
                        } else if (this.activeLang == 'jp') {
                            this.redWalletSec01 = this.redWallet.online_trans_jp;
                            this.redWalletSec02 = this.redWallet.multi_benef_jp;
                            this.redWalletSec03 = this.redWallet.use_multi_atm_jp;
                        } else if (this.activeLang == 'ch') {
                            this.redWalletSec01 = this.redWallet.online_trans_jp;
                            this.redWalletSec02 = this.redWallet.multi_benef_jp;
                            this.redWalletSec03 = this.redWallet.use_multi_atm_jp;
                        }
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            blackWallet() {
                axios.get(`/api/top/blackcard`)
                    .then(response => {
                        this.blackWalletCard = response.data;

                        if (this.activeLang == 'en') {
                            this.blackCardSec01 = this.blackWalletCard.benef_card_en;
                            this.blackCardSec02 = this.blackWalletCard.auto_transact_en;
                            this.blackCardSec03 = this.blackWalletCard.use_at_atm_en;
                        } else if (this.activeLang == 'jp') {
                            this.blackCardSec01 = this.blackWalletCard.benef_card_jp;
                            this.blackCardSec02 = this.blackWalletCard.auto_transact_jp;
                            this.blackCardSec03 = this.blackWalletCard.use_at_atm_jp;
                        } else if (this.activeLang == 'ch') {
                            this.blackCardSec01 = this.blackWalletCard.benef_card_jp;
                            this.blackCardSec02 = this.blackWalletCard.auto_transact_jp;
                            this.blackCardSec03 = this.blackWalletCard.use_at_atm_jp;
                        }
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .mobile-app {
            .left {
                position: relative;

                .points {
                    position: absolute;
                    right: 0;
                    top: 8%;
                    height: 80%;

                    .point-row {
                        img {
                            width: 36%;
                            margin-right: 6%;
                        }

                        .point-title {
                            font: normal normal 600 18px/26px Montserrat;
                        }
                    }
                }
            }

            .right {
                margin-left: 4%;

                .title {
                    width: 60%;
                    padding: 0 5%;
                    //margin-bottom: 30% !important;
                    font: normal normal 500 34px/42px Montserrat;
                }

                .subtitle {
                    font: normal normal 500 24px/32px Montserrat;
                }

                .store-section {
                    padding: 0 15%;

                    img {
                        width: 45%;
                    }
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .mobile-app {
                content: url("/images/front_mobileapp_mobile.png");

                img {
                    display: none !important;
                }
            }
        }
    }
</style>
