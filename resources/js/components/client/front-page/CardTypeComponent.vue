<template>
    <div class="card-types w-75 mx-auto">
        <div class="row justify-content-between">
            <div class="col-12 col-md-6">
                <div class="red-card d-flex align-items-center flex-column">
                    <img :src="ecoCard" class="w-70 card-img" alt="">
                    <div class="card-name text-center my-2">{{ cLang.jrf_eco_card }}</div>
                    <button class="w-80 py-1 mt-1" @click="signupLink">
                        {{ cLang.apply_now }}
                    </button>
                    <div class="caption my-2 w-80 text-center">
                        {{ cLang.online_remittance_with_your_pc_mobile }}
                    </div>
                    <div class="accordion-section">
                        <button class="accordion">{{ cLang.int_remit }}</button>
                        <div class="panel">
                            <p>{{ cLang.int_remit_content }}</p>
                        </div>
                        <div class="acc-devider"></div>

                        <button class="accordion">{{ cLang.dom_mon_trans }}</button>
                        <div class="panel">
                            <p>{{ cLang.dom_mon_trans_content }}</p>
                        </div>
                        <div class="acc-devider"></div>

                        <button class="accordion">
                            {{ cLang.easy_w_m_wallet_atm }}
                        </button>
                        <div class="panel">
                            <p>{{ cLang.easy_w_m_wallet_atm_content }}</p>
                        </div>
                        <div class="acc-devider"></div>
                    </div>
                </div>
            </div>
            <div class="col-12 col-md-6 d-flex justify-content-end mb-5 mb-md-0">
                <div class="black-card d-flex align-items-center flex-column">
                    <img :src="blackCard" class="w-70 card-img" alt="">
                    <div class="card-name text-center my-2">
                        {{ cLang.jrf_black_wallet_card }}
                    </div>
                    <button class="w-80 py-1 mt-1" @click="signupLink">
                        {{ cLang.apply_now }}
                    </button>
                    <div class="caption my-2 w-70 text-center">
                        {{ cLang.remittance_transaction_amount_deposit_atm_yucho }}
                    </div>
                    <div class="accordion-section">
                        <button class="accordion">
                            {{ cLang.auto_created_transaction }}
                        </button>
                        <div class="panel">
                            <p>{{ cLang.auto_created_transaction_content }}</p>
                        </div>
                        <div class="acc-devider"></div>

                        <button class="accordion">
                            {{ cLang.beneficiary_card }}
                        </button>
                        <div class="panel">
                            <p>{{ cLang.beneficiary_card_content }}</p>
                        </div>
                        <div class="acc-devider"></div>

                        <button class="accordion">
                            {{ cLang.use_at_multiple_atm }}
                        </button>
                        <div class="panel">
                            <p>{{ cLang.use_at_multiple_atm_content }}</p>
                        </div>
                        <div class="acc-devider"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    import carousel from 'vue-owl-carousel';

    export default {
        components: {
            carousel
        },
        data() {
            return {
                ecoCard: "/images/eco_card.png",
                blackCard: "/images/black_card.png",
                redWalletSec01: '',
                redWalletSec02: '',
                redWalletSec03: '',
                blackCardSec01: '',
                blackCardSec02: '',
                blackCardSec03: '',
            };
        },
        mounted() {
            this.redWalletCard();
            this.blackWallet();
            this.accordion();
        },
        methods: {
            redWalletCard() {
                axios.get(`/api/top/redcard`)
                    .then(response => {
                        this.redWallet = response.data;

                        if (this.activeLang === 'en') {
                            this.redWalletSec01 = this.redWallet.online_trans_en;
                            this.redWalletSec02 = this.redWallet.multi_benef_en;
                            this.redWalletSec03 = this.redWallet.use_multi_atm_en;
                        } else if (this.activeLang === 'jp') {
                            this.redWalletSec01 = this.redWallet.online_trans_jp;
                            this.redWalletSec02 = this.redWallet.multi_benef_jp;
                            this.redWalletSec03 = this.redWallet.use_multi_atm_jp;
                        } else if (this.activeLang === 'ch') {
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

                        if (this.activeLang === 'en') {
                            this.blackCardSec01 = this.blackWalletCard.benef_card_en;
                            this.blackCardSec02 = this.blackWalletCard.auto_transact_en;
                            this.blackCardSec03 = this.blackWalletCard.use_at_atm_en;
                        } else if (this.activeLang === 'jp') {
                            this.blackCardSec01 = this.blackWalletCard.benef_card_jp;
                            this.blackCardSec02 = this.blackWalletCard.auto_transact_jp;
                            this.blackCardSec03 = this.blackWalletCard.use_at_atm_jp;
                        } else if (this.activeLang === 'ch') {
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
                    });
            },
            accordion() {
                let acc = document.getElementsByClassName("accordion");
                let i;
                for (i = 0; i < acc.length; i++) {
                    acc[i].addEventListener("click", function () {
                        this.classList.toggle("active");

                        /* Toggle between hiding and showing the active panel */
                        let panel = this.nextElementSibling;
                        if (panel.style.display === "flex") {
                            panel.style.display = "none";
                        } else {
                            panel.style.display = "flex";
                        }
                    });
                }
            }
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .card-types {
            padding: 10% 0% 2% 0%;

            .card-name {
                font-size: 24px;
                font-weight: bold;
            }

            .card-img {
                margin-top: -23%;
            }

            .accordion-section {
                padding: 0 9%;
                width: 100%;

                .accordion {
                    background: white;
                    color: #444;
                    cursor: pointer;
                    padding: 3% 0;
                    width: inherit;
                    text-align: left;
                    border: none;
                    outline: none;
                    transition: 0.4s;
                    font-size: 19px;
                    font-weight: 600;
                }

                .acc-devider {
                    border-bottom: 1px solid #B1B7C5;
                }

                .panel {
                    font-size: 16px;
                    font-weight: normal;
                    color: #696969;
                    //padding: 0 18px;
                    background-color: white;
                    display: none;
                    overflow: hidden;
                    margin-top: -2%;
                    margin-bottom: 0;
                    box-shadow: none;
                    border-radius: 0;
                }

                .accordion:after {
                    content: url("/images/expand_red.png");
                    font-size: 16px;
                    float: right;
                    margin-left: 5px;
                }

                .active:after {
                    content: url("/images/collapse_red.png");
                }
            }

            .red-card {
                width: 90%;
                box-shadow: 0px 0px 2px 2px #f3f3f3;
                padding: 0 0 4% 0;

                button {
                    background: #7A0012;
                    color: white;
                    font-weight: bold;
                    font-size: 20px;
                    border: none;
                }

                .caption {
                    color: #696969;
                    font-size: 15px;
                }
            }

            .black-card {
                width: 90%;
                box-shadow: 0px 0px 2px 2px #f3f3f3;
                padding: 0 0 4% 0;

                button {
                    background: #7A0012;
                    color: white;
                    font-weight: bold;
                    font-size: 20px;
                    border: none;
                }

                .caption {
                    color: #696969;
                    font-size: 15px;
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .card-types {
                flex-direction: column !important;

                .card-name {
                    font-size: 12px;
                }

                .accordion-section {

                    .accordion {
                        font-size: 12px;
                    }

                    .panel {
                        font-size: 12px;
                    }

                    .accordion:after {
                        font-size: 12px;
                        margin-left: 3px;
                    }
                }

                .red-card {
                    margin-top: 4%;
                    width: 100% !important;

                    button {
                        font-size: 10px;
                    }

                    .caption {
                        font-size: 11px;
                    }
                }

                .black-card {
                    width: 100% !important;
                    margin-top: 30%;

                    button {
                        font-size: 10px;
                    }

                    .caption {
                        font-size: 11px;
                    }
                }
            }
        }
    }
</style>
