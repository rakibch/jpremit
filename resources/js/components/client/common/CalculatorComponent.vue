<template>
    <div>
        <div class="calculator my-5">
            <div class="title d-flex justify-content-center my-4">
                {{ cLang.calculator }}
            </div>
            <div class="box w-75 mx-auto">
                <div class="row">
                    <div class="col-12 col-lg-6 mb-4 mb-lg-0">
                        <div class="left-box d-flex flex-column">
                            <div class="title d-flex align-items-center">
                                {{ cLang.calculate }} &nbsp;
                                <div>
                                    <select name="payment-type" id="payment-type" class="lists mx-1 border-0"
                                            @change="fetchFxRates($event)" v-model="userPType">
                                        <option value="acc_depo" v-if="this.accDepoStat">{{ cLang.account_deposit }}
                                        </option>
                                        <option value="cash_pick" v-if="this.cashPickStat">Cash Pickup</option>
                                        <option value="wallet" v-if="this.walletStat">Wallet</option>
                                        <option value="home_del" v-if="this.homeDelStat">Home Delivery</option>
                                        <option value="card_pay" v-if="this.cardPayStat">Card Pay</option>
                                        <option value="insta_bank" v-if="this.insBankStat">Instant Bank Credit</option>
                                    </select>
                                </div>
                            </div>
                            <div class="subtitle mb-1">
                                1 JPY = {{ jpyFxRate }} {{ jpyFxRateCurrency }}
                            </div>
                            <div class="hline"></div>
                            <div class="sending-block w-100 d-flex">
                                <div class="left w-75 d-flex flex-column">
                                    <div class="title">{{ cLang.sending_amount }}</div>
                                    <div class="input-box">
                                        <input type="text" v-model="userSendAmount" @input="checkServiceFee"
                                               style="color: #BE001C; font-weight: 600;" class="mr-3">
                                        JPY
                                    </div>
                                </div>
                                <div class="right w-25 d-flex align-items-center justify-content-center">
                                    <img :src="jpFlag" alt="">
                                </div>
                            </div>
                            <div class="hline-red"></div>
                            <div class="rate-details d-flex justify-content-between">
                                <div class="d-flex flex-column w-70 flex-shrink-0">
                                    <div>
                                        <ul>
                                            <li>¥{{ userServiceFee }} JRF {{ cLang.service_fee}}</li>
                                        </ul>
                                    </div>
                                    <div>
                                        <ul>
                                            <li>{{ jpyFxRateCurrency }} {{ jpyFxRate }} {{ cLang.exchange_rate }}</li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="help-text d-flex align-items-center flex-grow-1">
                                    <p class="text-right mb-0">
                                        {{ cLang.jpy_including_service_charge }}
                                    </p>
                                </div>
                            </div>
                            <div class="hline-red"></div>
                            <div class="sending-block w-100 d-flex">
                                <div class="left w-75 d-flex flex-column">
                                    <div class="title">{{ cLang.receiving_amount }}</div>
                                    <div class="input-box">
                                        <input type="text" v-model="userRecAmount" @input="checkServiceFeeRev"
                                               style="color: #BE001C; font-weight: 600;" class="mr-3">
                                        {{ jpyFxRateCurrency }}
                                    </div>
                                </div>
                                <div class="right w-25 d-flex align-items-center justify-content-center">
                                    <div @click="currencyLists" class="text-uppercase">
                                        <img :src="selectedFlag" class="ml-4 w-25" alt="">
                                        {{ selectedCurrency }} <img :src="expandIcon" alt=""/>
                                    </div>
                                </div>
                            </div>
                            <b-field v-if="recAmountAlert"
                                     message="*Please input greater/lesser amount to check Receiving amount to Sending amount conversion."
                                     type="is-danger"></b-field>
                        </div>
                    </div>
                    <div class="col-12 col-lg-6 mb-4 mb-lg-0">
                        <div class="right-box d-flex flex-column justify-content-between">
                            <div class="top-block d-flex flex-column">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="title d-flex">{{ cLang.principle }}</div>
                                    <div class="title d-flex align-items-center">
                                        <span class="fee mx-1">{{ cLang.fee }}</span>
                                    </div>
                                </div>
                                <div class="rate-table d-flex flex-column">
                                    <div class="row d-flex justify-content-between dark-red"
                                         v-for="cFees in countryFees" :key="cFees.id">
                                        <div class="left">
                                            ¥{{ Number(cFees.range_from).toLocaleString() }} ~
                                            ¥{{ Number(cFees.range_to).toLocaleString() }}
                                        </div>
                                        <div class="right">¥{{ Number(cFees.service_fee).toLocaleString() }}</div>
                                    </div>
                                </div>
                            </div>
                            <div class="bottom-block d-flex justify-content-center flex-column align-items-center">
                                <div class="details w-75">{{ cLang.high_exchange_rate_fast_reg }}</div>
                                <button @click="signupLink">{{ cLang.get_started }}</button>
                            </div>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="bottom">
                            <span><strong>{{ cLang.important }}</strong></span>
                            <br/>
                            <span>{{ cLang.calculator_important_note_secondary }}</span>
                            <br/>
                            <br/>

                            <div v-if="$route.name === 'feerate'">
                                <strong class="d-flex justify-content-between w-70">
                                    {{ cLang.maximum_remit_amount_transact }}
                                    <span class="red-highlight">¥{{ Number(mra_ptrans).toLocaleString() }}</span>
                                </strong>
                                <strong class="d-flex justify-content-between w-70">
                                    {{ cLang.maximum_remit_amount_month }}
                                    <span class="red-highlight">¥{{ Number(mra_pmonth).toLocaleString() }}</span>
                                </strong>
                                <strong class="d-flex justify-content-between w-70">
                                    {{ cLang.maximum_trans_year }}
                                    <span class="red-highlight">¥{{ Number(mxt_pyear).toLocaleString() }}</span>
                                </strong>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!--Currency Modal Start-->
        <div v-if="currencyModal" class="currency-modal">
            <transition name="modal">
                <div class="modal-mask" @click="currencyLists">
                    <div class="modal-wrapper">
                        <div class="modal-container" @click.stop>
                            <div class="modal-body px-2 py-0">
                                <slot name="body">
                                    <div class="social-links d-flex flex-column">
                                        <div class="country d-flex align-items-center"
                                             v-for="country in countryList">
                                            <div class="d-flex align-items-center"
                                                 @click="countrySelection(country.id, country.flag_url, country.currency, country.decimal_points)">
                                                <img :src="country.flag_url" class="mr-2 w-25" alt="">
                                                <div class="cName"> {{ country.currency }}</div>
                                            </div>
                                        </div>
                                    </div>
                                </slot>
                            </div>
                        </div>
                    </div>
                </div>
            </transition>
        </div>
    </div>
</template>

<script>
    import numeral from 'numeral';

    export default {
        data() {
            return {
                recAmountAlert: false,
                value: null,
                countryList: [],
                countryFees: [],
                selectedPayment: {},
                currencyModal: false,
                userPType: null,
                accDepoStat: null,
                cashPickStat: null,
                walletStat: null,
                homeDelStat: null,
                cardPayStat: null,
                insBankStat: null,
                jpyFxRate: '',
                jpyFxRateCurrency: '',
                jpyFxDecimalPoints: '0',
                jpyFxRateSymbol: '',
                userSendAmount: null,
                userRecAmount: null,
                stopWatchingUserRecAmount: false,
                recCountry: '',
                userServiceFee: null,
                selectedCurrency: '',
                selectedFlag: '',
                expandBlack: "/images/expandArrow.png",
                expandWhite: "/images/expandWhite.png",
                jpFlag: "/images/jpFlag.png",
                vtFlag: "/images/vietnamFlag.png",
                expandIcon: "/images/expand-icon.png",
                serviceRateCollection: {},
                mra_pmonth: '',
                mra_ptrans: '',
                mxt_pyear: '',
                pvalue: '',
                minRangeFrom: null,
                maxRangeTo: null,
                timer: null,
            };
        },
        created() {
            this.loadDefaultRate();
        },
        mounted() {
            this.fetchCountry();
            this.fetchFxRates();

            setTimeout(function () {
                $("#payment-type option[value='acc_depo']").attr('selected', true);
            }, 4000);
        },
        watch: {
            countryFees(items) {
                let minRangeList = [];
                let maxRangeList = [];

                items.forEach(function (item) {
                    minRangeList.push(item.range_from);
                    maxRangeList.push(item.range_to);
                });

                if (minRangeList.length > 0) {
                    this.minRangeFrom = Math.min.apply(Math, minRangeList);
                } else {
                    this.minRangeFrom = null;
                }

                if (maxRangeList.length > 0) {
                    this.maxRangeTo = Math.max.apply(Math, maxRangeList);
                } else {
                    this.maxRangeTo = null;
                }
            },
            userSendAmount(value) {
                value = numeral(value).value();

                if (value && value > 0) {
                    this.userSendAmount = numeral(value).format('0,0');
                } else {
                    this.userSendAmount = 0;
                    this.userServiceFee = null;
                    this.userRecAmount = 0;
                }

                // If overflow the max range
                if (value && value > this.maxRangeTo) {
                    this.userSendAmount = 0;
                    this.userServiceFee = null;
                    this.userRecAmount = 0;

                    return this.$buefy.snackbar.open({
                        message: numeral(this.maxRangeTo).format('0,0') + " is the maximum limit.",
                        type: 'is-danger',
                        queue: false
                    });
                }
            },
            userRecAmount(value) {
                value = numeral(value).value();

                if (value && value > 0) {
                    if (this.stopWatchingUserRecAmount === false) {
                        this.userRecAmount = numeral(value).format(`0,${this.jpyFxDecimalPoints}`);
                    } else {
                        this.userRecAmount = numeral(value).format(`0,0`);
                    }
                } else {
                    this.userRecAmount = 0;
                }
            }
        },
        methods: {
            loadDefaultRate() {
                this.selectedFlag = '/images/country-flags/au.png';
                this.selectedCurrency = 'AUD';
                this.recCountry = 14;

                this.fetchCountryPType(this.recCountry);
                setTimeout(() => this.checkServiceFee(), 2000);
            },
            fetchServiceRate() {
                this.serviceRateCollection['country_id'] = this.recCountry ?? '14';
                this.serviceRateCollection['payment_type'] = this.userPType ?? 'acc_depo';

                axios.post('/api/country/service/fee/all', this.serviceRateCollection)
                    .then(response => {
                        this.countryFees = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            countrySelection(id, flag, currency, decimal_points) {
                this.userServiceFee = null;
                this.currencyModal = !this.currencyModal;
                this.selectedFlag = flag;
                this.selectedCurrency = currency;
                this.jpyFxDecimalPoints = decimal_points;
                this.recCountry = id;

                this.fetchCountryPType(this.recCountry);
            },
            fetchCountryPType(id) {
                this.fetchMaxAmount(id);

                axios.get(`/api/fetch/country/payment/type/` + id)
                    .then(response => {
                        this.paymentType = response.data;
                        this.accDepoStat = this.paymentType['account_deposit'];
                        this.cashPickStat = this.paymentType['cash_pickup'];
                        this.walletStat = this.paymentType['wallet'];
                        this.homeDelStat = this.paymentType['home_delivery'];
                        this.cardPayStat = this.paymentType['card_pay'];
                        this.insBankStat = this.paymentType['instant_bank_credit'];

                        // this.pvalue
                        // this.userPType
                        if (this.accDepoStat == '1') {
                            $("#payment-type option[value='acc_depo']").attr('selected', true);
                            this.userPType = 'acc_depo';
                        } else if (this.cashPickStat == '1') {
                            $("#payment-type option[value='cash_pick']").attr('selected', true);
                            this.userPType = 'cash_pick';
                        } else if (this.walletStat == '1') {
                            $("#payment-type option[value='wallet']").attr('selected', true);
                            this.userPType = 'wallet';
                        } else if (this.homeDelStat == '1') {
                            $("#payment-type option[value='home_del']").attr('selected', true);
                            this.userPType = 'home_del';
                        } else if (this.cardPayStat == '1') {
                            $("#payment-type option[value='card_pay']").attr('selected', true);
                            this.userPType = 'card_pay';
                        } else if (this.insBankStat == '1') {
                            $("#payment-type option[value='insta_bank']").attr('selected', true);
                            this.userPType = 'insta_bank';
                        }

                        this.userSendAmount = null;
                        this.userRecAmount = null;

                        this.fetchFxRates();
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchMaxAmount(id) {
                axios.get(`/api/fetch/country/max/amount/` + id)
                    .then(response => {
                        this.maxAmount = response.data;
                        this.mra_pmonth = this.maxAmount.mra_pmonth;
                        this.mra_ptrans = this.maxAmount.mra_ptrans;
                        this.mxt_pyear = this.maxAmount.mxt_pyear;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            currencyLists() {
                this.currencyModal = !this.currencyModal;
            },
            checkServiceFee() {
                this.stopWatchingUserRecAmount = false;

                clearInterval(this.timer);
                this.timer = setTimeout(() => {
                    this.userSendAmount = this.userSendAmount ?? 4000;
                    let send_amount = numeral(this.userSendAmount).value();

                    this.serviceRateCollection['country_id'] = this.recCountry ?? '14';
                    this.serviceRateCollection['payment_type'] = this.userPType ?? 'acc_depo';
                    this.serviceRateCollection['send_amount'] = send_amount;

                    // If amount doesn't match the minimum & maximum range
                    if ((this.minRangeFrom <= send_amount && send_amount <= this.maxRangeTo) === false) {
                        this.userRecAmount = null;
                        this.userServiceFee = null;

                        return console.log("Amount doesn't match the range.");
                    }

                    axios.post('/api/country/service/fee/check', this.serviceRateCollection)
                        .then(response => {
                            this.feeRecord = response.data;
                            this.userServiceFee = this.feeRecord?.service_fee ?? null;

                            // Amount Calculation
                            let conServiceFee = (this.jpyFxRate * this.userServiceFee);
                            let conSendAmount = (this.jpyFxRate * send_amount);
                            this.userRecAmount = (conSendAmount - conServiceFee);
                        })
                        .catch(error => {
                            this.$buefy.snackbar.open({
                                message: error?.response?.data?.message,
                                type: 'is-danger',
                                queue: false,
                            });
                        });
                }, 1000);
            },
            checkServiceFeeRev() {
                this.stopWatchingUserRecAmount = true;

                clearInterval(this.timer);
                this.timer = setTimeout(() => {
                    let receive_amount = numeral(this.userRecAmount).value();
                    let send_amount = receive_amount / this.jpyFxRate;

                    this.serviceRateCollection['country_id'] = this.recCountry;
                    this.serviceRateCollection['payment_type'] = this.userPType;
                    this.serviceRateCollection['send_amount'] = send_amount;

                    axios.post('/api/country/service/fee/check', this.serviceRateCollection)
                        .then(response => {
                            this.feeRecord = response.data;
                            this.userServiceFee = this.feeRecord?.service_fee ?? null;

                            this.recAmountAlert = this.userServiceFee == null;

                            // Amount Calculation
                            // let conServiceFee = (this.jpyFxRate * this.userServiceFee);
                            let service_fee = numeral(this.userServiceFee).value();
                            this.userSendAmount = (send_amount + service_fee);
                        })
                        .catch(error => {
                            this.$buefy.snackbar.open({
                                message: error?.response?.data?.message,
                                type: 'is-danger',
                                queue: false,
                            });
                        });
                }, 1000);
            },
            fetchFxRates(event) {
                if (event) {
                    this.userSendAmount = null;
                    this.userRecAmount = null;
                    this.pvalue = event.target.value;
                } else {
                    this.pvalue = this.userPType;
                }

                this.selectedPayment['selectPayment'] = this.pvalue;
                this.selectedPayment['recCountry'] = this.recCountry ?? '14';

                if (this.pvalue) {
                    axios.post(`/api/fetch/country/fx/rate`, this.selectedPayment)
                        .then(response => {
                            this.countryFx = response.data;

                            this.jpyFxRateSymbol = this.countryFx['symbol'];
                            this.jpyFxRate = this.countryFx[this.pvalue];
                            this.jpyFxRateCurrency = this.countryFx['currency'];
                            this.jpyFxDecimalPoints = this.countryFx['decimal_points'];
                        })
                        .catch(error => {
                            this.$buefy.snackbar.open({
                                message: error?.response?.data?.message,
                                type: 'is-danger',
                                queue: false,
                            });
                        })
                }
                this.fetchServiceRate();
            },
        }
    }
</script>

<style lang="scss" scoped>
    .calculator {
        .title {
            font-size: 32px;

            @media (max-width: 576px) {
                font-size: 26px;
            }
        }

        .box {
            border: 1px solid #d4d4d4;
            box-shadow: 5px 5px #f3f3f3;

            @media (max-width: 576px) {
                width: 85% !important;
            }

            .left-box {
                padding: 2% 3% 0 3%;

                .title {
                    font-size: 21px;

                    img {
                        width: 10%;
                    }

                    .lists {
                        font-size: 16px;
                        font-weight: 600;
                        color: #BE001C;
                    }
                }

                .subtitle {
                    font-size: 16px;
                    color: #818181;
                }

                .hline {
                    border-top: 1px solid #CCCCCC;
                }

                .sending-block {
                    padding: 2% 0;

                    .left {
                        border-right: 1px solid #CCCCCC;

                        .title {
                            font-size: 14px;
                            color: #818181;
                        }

                        .input-box {
                            color: #BE001C;
                            font-size: 24px;

                            input {
                                outline: none;
                                max-width: 45%;
                                border: 0.5px solid #81818191;
                                border-radius: 5px;
                            }
                        }

                        @media (max-width: 576px) {
                            .input-box {
                                font-size: 20px;

                                input {
                                    max-width: 55%;
                                }
                            }
                        }
                    }
                }

                .hline-red {
                    border-top: 1px solid #BE001C;
                }

                .rate-details {
                    margin: 0 8%;
                    border-left: 1px solid #BE001C;

                    ul {
                        list-style: none;
                        margin-top: 2%;
                        margin-bottom: 2%;
                        margin-left: -1%;
                    }

                    ul li::before {
                        content: "\2022";
                        color: #BE001C;
                        font-weight: bold;
                        display: inline-block;
                        width: 1em;
                    }

                    .help-text {
                        color: #BE001C;
                        font-size: 11px;
                    }
                }
            }

            .right-box {
                background: #7A0012;

                .top-block {
                    padding: 2%;

                    .title {
                        font-size: 24px;
                        color: white;
                        padding: 0 10px;

                        img {
                            width: 10%;
                        }
                    }

                    .lists {
                        font-size: 15px;
                        color: white;

                        select {
                            color: white;
                            background: inherit;

                            option {
                                background: #7A0012;
                            }
                        }

                        .fee {
                            font-size: 30px;
                        }
                    }

                    .rate-table {
                        padding: 2% 4%;

                        .row {
                            padding: 1.5% 1%;
                            font-size: 17px;
                            color: white;
                        }

                        .row:nth-child(odd) {
                            background: #440000;
                        }

                        .dark-red {
                            //background: #440000;
                        }
                    }
                }

                .bottom-block {
                    background: #BE001C;
                    padding: 5%;

                    .details {
                        font-size: 27px;
                        text-align: center;
                        color: white;
                    }

                    button {
                        color: #63000E;
                        background: white;
                        width: fit-content;
                        font-weight: 600;
                        padding: 1.5% 5%;
                        font-size: 23px;
                        border: none;
                    }
                }

            }

            .bottom {
                padding: 2% 3%;

                .red-highlight {
                    color: #BE001C;
                }
            }
        }

        #payment-type {
            outline: none;
        }
    }

    .currency-modal {
        .modal-wrapper {
            vertical-align: top;

            .modal-container {
                width: fit-content;
                margin: 12% 0 0 40%;
                height: 40vh;
                overflow: scroll;

                .modal-body {
                    .social-links {
                        .country {
                            margin: 8% 0;
                            cursor: pointer;

                            a {
                                color: #696969;

                                img {
                                    max-width: 32px;
                                }
                            }

                        }
                    }
                }
            }
        }
    }
</style>
