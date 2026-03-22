<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase" v-if="this.pageTitle">{{ pageTitle }}</div>
                <div class="overlay text-uppercase" v-else>{{ cLang.how_to_send_money }}</div>
            </div>
            <div class="content-body w-75 mx-auto my-5">
                <div class="row">
                    <div class="col-12 col-md-3 mb-5 mb-md-0">
                        <div class="side-nav">
                            <div class="accordion-section">
                                <div class="menu-item accordion"
                                     @click="pageTitleChange('how_to_send_money')">
                                    {{ cLang.how_to_send_money }}
                                </div>

                                <div class="panel">
                                    <div class="sub-item" @click="selectTab('howToSendMoney.jrfWallet')">
                                        <a href="#!">{{ cLang.jrf_wallet }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToSendMoney.blackCard')">
                                        <a href="#!">{{ cLang.black_card }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToSendMoney.bankTransfer')">
                                        <a href="#!">{{ cLang.bank_transfer }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToSendMoney.atBranch')">
                                        <a href="#!">{{ cLang.at_branch }}</a>
                                    </div>
                                </div>

                                <div class="menu-item" @click="[selectTab(5), pageTitleChange('how_to_receive_money')]">
                                    {{ cLang.how_to_receive_money }}
                                </div>
                                <div class="menu-item accordion"
                                     @click="pageTitleChange('how_to_register')">
                                    {{ cLang.how_to_register }}
                                </div>
                                <div class="panel">
                                    <div class="sub-item" @click="selectTab('howToRegister.app')">
                                        <a href="#!">{{ cLang.app }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToRegister.form')">
                                        <a href="#!">{{ cLang.form }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToRegister.website')">
                                        <a href="#!">{{ cLang.website }}</a>
                                    </div>
                                    <div class="sub-item" @click="selectTab('howToRegister.atBranch')">
                                        <a href="#!">{{ cLang.at_branch }}</a>
                                    </div>
                                </div>
                                <div class="menu-item" @click="selectTab(10)">
                                    {{ cLang.qanda }}
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-12 col-md-9">
                        <div class="side-content">

                            <!-- How to Send Money - JRF Wallet -->
                            <div v-if="currentTab === 'howToSendMoney.jrfWallet'" class="d-flex flex-column">
                                <div class="title">{{ cLang.how_to_send_wallet_card }}</div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step01"] ? howToSendMoneyData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step02"] ? howToSendMoneyData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step03"] ? howToSendMoneyData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step04"] ? howToSendMoneyData["step04"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How to Send Money - Black Card -->
                            <div v-if="currentTab === 'howToSendMoney.blackCard'" class="d-flex flex-column">
                                <div class="title">{{ cLang.how_to_send_black_card }}</div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step01"] ? howToSendMoneyData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step02"] ? howToSendMoneyData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step03"] ? howToSendMoneyData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How to Send Money - Bank Transfer -->
                            <div v-if="currentTab === 'howToSendMoney.bankTransfer'" class="d-flex flex-column">
                                <div class="title">{{ cLang.how_to_send_bank_transfer }}</div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step01"] ? howToSendMoneyData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step02"] ? howToSendMoneyData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step03"] ? howToSendMoneyData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How to Send Money - At Branch -->
                            <div v-if="currentTab === 'howToSendMoney.atBranch'" class="d-flex flex-column">
                                <div class="title">{{ cLang.how_to_send_money_at_branch }}</div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToSendMoneyData["step01"] ? howToSendMoneyData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How to Receive Money -->
                            <div v-if="currentTab == 5" class="d-flex flex-column howto-receive">
                                <div class="title">
                                    {{ cLang.select_rec_country }}
                                </div>
                                <div class="country-select mt-2">
                                    <select @change="countrySelection($event)" v-model="value" class="countryDD"
                                            id="countryDD">
                                        <option v-for="country in countryList" :value="country.id">
                                            {{ country.name }}
                                        </option>
                                    </select>
                                </div>

                                <div class="receiving-details mt-5">
                                    <div class="bank-depo d-flex w-100 mb-3" v-if="this.accDepoStat">
                                        <div class="head-title">{{ cLang.account_deposit }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in accDepoBS">
                                                {{ bs.bank_service}}
                                            </div>
                                        </div>
                                    </div>

                                    <div class="cash-depo d-flex w-100 mb-3" v-if="this.cashPickStat">
                                        <div class="head-title">{{ cLang.cash_pickup }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in cashPickBS">
                                                {{ bs.bank_service }}
                                            </div>
                                        </div>
                                    </div>

                                    <div class="wallet d-flex w-100 mb-3" v-if="this.walletStat">
                                        <div class="head-title">{{ cLang.wallet }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in walletBS">
                                                {{ bs.bank_service }}
                                            </div>
                                        </div>
                                    </div>

                                    <div class="home-del d-flex w-100 mb-3" v-if="this.homeDelStat">
                                        <div class="head-title">{{ cLang.home_delivery }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in homeDelBS">
                                                {{ bs.bank_service }}
                                            </div>
                                        </div>
                                    </div>

                                    <div class="home-del d-flex w-100 mb-3" v-if="this.cardPayStat">
                                        <div class="head-title">{{ cLang.card_pay }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in cardPayBS">
                                                {{ bs.bank_service }}
                                            </div>
                                        </div>
                                    </div>

                                    <div class="home-del d-flex w-100 mb-3" v-if="this.insBankStat">
                                        <div class="head-title">{{ cLang.instant_bank_credit }}</div>
                                        <div class="bank-name d-flex flex-column">
                                            <div class="names" v-for="bs in instaBankBS">
                                                {{ bs.bank_service }}
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- How To Register - App -->
                            <div v-if="currentTab === 'howToRegister.app'" class="d-flex flex-column howto-register">
                                <div class="title">
                                    {{ cLang.threeeasy_step_reg_jrf_account }}
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step01"] ? howToRegisterData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step02"] ? howToRegisterData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step03"] ? howToRegisterData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How To Register - Form -->
                            <div v-if="currentTab === 'howToRegister.form'" class="d-flex flex-column howto-register">
                                <div class="title">{{ cLang.foursteps_reg_jrf_account }}
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step01"] ? howToRegisterData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step02"] ? howToRegisterData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step03"] ? howToRegisterData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step04"] ? howToRegisterData["step04"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How To Register - Website -->
                            <div v-if="currentTab === 'howToRegister.website'"
                                 class="d-flex flex-column howto-register">
                                <div class="title">{{ cLang.reg_jrf_account_website }}
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step01"] ? howToRegisterData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step02"] ? howToRegisterData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- How To Register - At Branch -->
                            <div v-if="currentTab === 'howToRegister.atBranch'"
                                 class="d-flex flex-column howto-register">
                                <div class="title">{{ cLang.simple_step_reg_jrf_ofc }}
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step01"] ? howToRegisterData["step01"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step02"] ? howToRegisterData["step02"]["content"] : ""'></div>
                                    </div>
                                </div>
                                <div class="steps">
                                    <div class="details">
                                        <div class="note"
                                             v-html='howToRegisterData["step03"] ? howToRegisterData["step03"]["content"] : ""'></div>
                                    </div>
                                </div>
                            </div>

                            <!-- Q&A Section -->
                            <div v-if="currentTab == 10" class="d-flex flex-column howto-register">
                                <div class="title text-center">
                                    {{ cLang.how_can_we_help }}
                                </div>

                                <!-- Search Box -->
                                <div class="form-group has-search search-box">
                                    <input type="text" v-model="quesAnswerSearchKeyword" @keyup="handleSearchQuesAnswer"
                                           class="form-control w-75 mx-auto mt-4"
                                           placeholder="Ask a question..">
                                    <img :src="search_icon" alt="">
                                </div>
                                <span class="mx-auto">
                                    {{ cLang.choose_cat_quick_find }}
                                </span>

                                <!-- Q&A Tab -->
                                <div class="category-tab d-flex w-100 justify-content-between mt-4"
                                     v-if="!this.quesAnswerSearchKeyword">
                                    <div class="item d-flex flex-column align-items-center" @click="qaTab(1)">
                                        <img :src="register_icon" alt="">
                                        <div class="tab-title">{{ cLang.register }}</div>
                                    </div>
                                    <div class="item d-flex flex-column align-items-center" @click="qaTab(2)">
                                        <img :src="sendreceive_icon" alt="">
                                        <div class="tab-title">{{ cLang.send_receive }}</div>
                                    </div>
                                    <div class="item d-flex flex-column align-items-center" @click="qaTab(3)">
                                        <img :src="jrfwallet_icon" alt="">
                                        <div class="tab-title">{{ cLang.jrf_wallet_app }}</div>
                                    </div>
                                    <div class="item d-flex flex-column align-items-center" @click="qaTab(4)">
                                        <img :src="jrfcard_icon" alt="">
                                        <div class="tab-title">{{ cLang.jrf_card }}</div>
                                    </div>
                                    <div class="item d-flex flex-column align-items-center" @click="qaTab(5)">
                                        <img :src="others_icon" alt="">
                                        <div class="tab-title">{{ cLang.others }}</div>
                                    </div>
                                </div>

                                <div v-if="!this.quesAnswerSearchKeyword">
                                    <div class="qa-register w-85 py-4 mx-auto" v-if="qaCurrentTab == 1">
                                        <div class="main-section d-flex flex-column">
                                            <div class="head">{{ cLang.register }}</div>
                                            <span>{{ cLang.question_about_register_services }}</span>
                                            <div class="qa-block d-flex flex-column" v-for="(ques,index) in registerQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques">{{ (index + 1) + '. ' + ques.question }}</span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="qa-register w-85 py-4 mx-auto" v-if="qaCurrentTab == 2">
                                        <div class="main-section d-flex flex-column">
                                            <div class="head">{{ cLang.send_receive }}</div>
                                            <span>{{ cLang.question_about_send_receive_money_services }}</span>

                                            <div class="head mt-2">{{ cLang.send }}</div>
                                            <div class="qa-block d-flex flex-column" v-for="(ques,index) in sendQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>

                                            <div class="head mt-2">{{ cLang.receive }}</div>
                                            <div class="qa-block d-flex flex-column" v-for="(ques,index) in receiveQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="qa-register w-85 py-4 mx-auto" v-if="qaCurrentTab == 3">
                                        <div class="main-section d-flex flex-column">
                                            <div class="head">{{ cLang.jrf_wallet_app }}</div>
                                            <span>{{ cLang.question_about_wallet_services }}</span>
                                            <div class="qa-block d-flex flex-column"
                                                 v-for="(ques,index) in jWalletAppQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="qa-register w-85 py-4 mx-auto" v-if="qaCurrentTab == 4">
                                        <div class="main-section d-flex flex-column">
                                            <div class="head">{{ cLang.jrf_card }}</div>
                                            <span>{{ cLang.question_about_jrf_card_services }}</span>
                                            <div class="qa-block d-flex flex-column" v-for="(ques,index) in jCardQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="qa-register w-85 py-4 mx-auto" v-if="qaCurrentTab == 5">
                                        <div class="main-section d-flex flex-column">
                                            <div class="head">{{ cLang.others }}</div>
                                            <span>{{ cLang.question_about_other_services }}</span>
                                            <div class="qa-block d-flex flex-column" v-for="(ques,index) in otherQA">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Search Result -->
                                <div v-if="this.quesAnswerSearchKeyword && this.quesAnswerSearchResult.length > 0">
                                    <div class="qa-register w-85 py-4 mx-auto">
                                        <div class="main-section d-flex flex-column">
                                            <div class="qa-block d-flex flex-column"
                                                 v-for="(ques,index) in quesAnswerSearchResult">
                                                <div @click="showHideAns(ques.id)" :id="ques.id">
                                                    <span class="ques"
                                                          v-html="(index + 1) + '. ' + ques.question"></span>
                                                </div>
                                                <span :id="'a' + ques.id" class="d-none" v-html="ques.answer"></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "HowToCommonPage",
        components: {
            //
        },
        data() {
            return {
                currentTab: 'howToSendMoney.jrfWallet',
                qaCurrentTab: 0,
                search_icon: "/images/search_icon.png",
                register_icon: "/images/qa/register.png",
                sendreceive_icon: "/images/qa/send_receive.png",
                jrfwallet_icon: "/images/qa/wallet_app.png",
                jrfcard_icon: "/images/qa/jrf_card.png",
                others_icon: "/images/qa/others.png",
                howToSendRedCard: "/images/how_to_send_money_red_card.png",
                howToSendRedCardVideo: "/images/red_card_video.png",
                howToSendBlackCardVideo: "/images/black_card_video.png",
                howToSendYuchoTransferVideo: "/images/yucho_transfer_video.png",
                howToReceive: "/images/how_to_receive.png",
                howToRegister: "/images/how-to-register.png",
                mizuhoBank: "/images/bank/Mizuho@1X.png",
                mufgBank: "/images/bank/mufg@1X.png",
                smbcBank: "/images/bank/smbc@1X.png",
                yuchoBank: "/images/bank/yucho@1X.png",
                recCountry: '',
                countryList: [],
                countryDetails: [],
                value: null,
                accDepoStat: null,
                cashPickStat: null,
                walletStat: null,
                homeDelStat: null,
                cardPayStat: null,
                insBankStat: null,
                quesAnswer: [],
                registerQA: [],
                sendQA: [],
                receiveQA: [],
                quesAnswerSearchKeyword: '',
                quesAnswerSearchResult: [],
                jWalletAppQA: [],
                jCardQA: [],
                otherQA: [],
                pageTitle: '',
                bankServices: [],
                accDepoBS: {},
                cashPickBS: {},
                walletBS: {},
                homeDelBS: {},
                cardPayBS: {},
                instaBankBS: {},
                howToRegisterData: {},
                howToSendMoneyData: {},
                lang: '',
            };
        },
        mounted() {
            this.accordion();
            this.menuActive();
            this.fetchCountry();
            this.fetchCatQuesAnswer();

            this.countrySelectionDefault();

            let currentTab = localStorage.getItem('currentTab') ?? 'howToSendMoney.jrfWallet';
            this.selectTab(currentTab);

            setTimeout(function () {
                $("#countryDD option[value='14']").attr('selected', true);
            }, 5000);
        },
        methods: {
            linkOpenTab(link) {
                window.open(link, '_blank')
            },
            pageTitleChange(id) {
                this.pageTitle = this.cLang[id];
            },
            fetchCatQuesAnswer() {
                axios.get(`/api/fetch/question/answer/` + this.activeLang)
                    .then(response => {
                        this.quesAnswer = response.data;

                        this.registerQA = this.quesAnswer['register'];
                        this.sendQA = this.quesAnswer['send'];
                        this.receiveQA = this.quesAnswer['receive'];
                        this.jWalletAppQA = this.quesAnswer['jrf-wallet-app'];
                        this.jCardQA = this.quesAnswer['jrf-card'];
                        this.otherQA = this.quesAnswer['other'];
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            showHideAns(id) {
                let element = $('#a' + id);

                if (element.hasClass('d-none')) {
                    element.removeClass('d-none');
                } else {
                    element.addClass('d-none');
                }
            },
            fetchCountryPType(id) {
                axios.get(`/api/fetch/country/payment/type/` + id)
                    .then(response => {
                        this.paymentType = response.data;
                        this.accDepoStat = this.paymentType['account_deposit'];
                        this.cashPickStat = this.paymentType['cash_pickup'];
                        this.walletStat = this.paymentType['wallet'];
                        this.homeDelStat = this.paymentType['home_delivery'];
                        this.cardPayStat = this.paymentType['card_pay'];
                        this.insBankStat = this.paymentType['instant_bank_credit'];
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            countrySelection(event) {
                this.recCountry = event.target.value;
                this.fetchCountryPType(this.recCountry);
                this.fetchBankServices();

                axios.get(`/api/fetch/country/details/` + this.recCountry)
                    .then(response => {
                        this.countryDetails = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            countrySelectionDefault() {
                this.recCountry = '14';
                this.fetchCountryPType(this.recCountry);
                this.fetchBankServices();

                axios.get(`/api/fetch/country/details/` + this.recCountry)
                    .then(response => {
                        this.countryDetails = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchBankServices() {
                this.lang = localStorage.getItem('lang');
                let id = this.recCountry;
                let lang = this.lang;
                axios.post(`/api/fetch/bank/service/` + id + '/' + lang)
                    .then(response => {
                        this.bankServices = response.data;
                        this.accDepoBS = this.bankServices['acc_depo'];
                        this.cashPickBS = this.bankServices['cash_pick'];
                        this.walletBS = this.bankServices['wallet'];
                        this.homeDelBS = this.bankServices['home_del'];
                        this.cardPayBS = this.bankServices['card_pay'];
                        this.instaBankBS = this.bankServices['insta_bank'];
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            menuActive() {
                $(".menu-item").click(function () {
                    $(".menu-item").removeClass('menu-item-active');
                    $(this).addClass('menu-item-active');
                });
            },
            fetchHowToRegisterData(category, subcategory, lang) {
                axios.get(`/api/fetch/howTo/${category}/${subcategory}/${lang}`)
                    .then(response => {
                        let data = response.data

                        let sections = {};
                        this.howToRegisterData = {};
                        data.forEach(function (item, index) {
                            sections[item.section] = item;
                        });

                        this.howToRegisterData = sections;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            fetchHowToSendMoneyData(category, subcategory, lang) {
                axios.get(`/api/fetch/howTo/${category}/${subcategory}/${lang}`)
                    .then(response => {
                        let data = response.data

                        let sections = {};
                        this.howToSendMoneyData = {};
                        data.forEach(function (item, index) {
                            sections[item.section] = item;
                        });

                        this.howToSendMoneyData = sections;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            selectTab(selectedTab) {
                this.currentTab = selectedTab;

                this.$router.push({
                    path: this.$route.path, query: {
                        currentTab: this.currentTab
                    }
                }).catch((error) => {
                    if (error.name !== 'NavigationDuplicated') {
                        console.log(error)
                    }
                });

                localStorage.setItem('currentTab', this.currentTab);


                if (this.currentTab === 'howToRegister.app') {
                    this.fetchHowToRegisterData('howToRegister', 'app', this.activeLang);
                } else if (this.currentTab === 'howToRegister.form') {
                    this.fetchHowToRegisterData('howToRegister', 'form', this.activeLang);
                } else if (this.currentTab === 'howToRegister.website') {
                    this.fetchHowToRegisterData('howToRegister', 'website', this.activeLang);
                } else if (this.currentTab === 'howToRegister.atBranch') {
                    this.fetchHowToRegisterData('howToRegister', 'atBranch', this.activeLang);
                } else if (this.currentTab === 'howToSendMoney.jrfWallet') {
                    this.fetchHowToSendMoneyData('howToSendMoney', 'jrfWallet', this.activeLang);
                } else if (this.currentTab === 'howToSendMoney.blackCard') {
                    this.fetchHowToSendMoneyData('howToSendMoney', 'blackCard', this.activeLang);
                } else if (this.currentTab === 'howToSendMoney.bankTransfer') {
                    this.fetchHowToSendMoneyData('howToSendMoney', 'bankTransfer', this.activeLang);
                } else if (this.currentTab === 'howToSendMoney.atBranch') {
                    this.fetchHowToSendMoneyData('howToSendMoney', 'atBranch', this.activeLang);
                }
            },
            qaTab(qaSelectedTab) {
                this.qaCurrentTab = qaSelectedTab;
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
            },
            handleSearchQuesAnswer() {
                if (this.timer) {
                    clearTimeout(this.timer);
                    this.timer = null;
                }

                this.timer = setTimeout(() => {
                    axios.get(`/api/search/question/answer/` + this.activeLang, {
                        params: {
                            keyword: this.quesAnswerSearchKeyword
                        }
                    })
                        .then(response => {
                            this.quesAnswerSearchResult = response.data;
                        })
                        .catch(error => {
                            this.$buefy.snackbar.open({
                                message: error?.response?.data?.message,
                                type: 'is-danger',
                                queue: false,
                            });
                        })
                }, 800);
            }
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .banner {
            background-image: url("/images/aboutusbg.png");

            .overlay {
                background-color: #6B000F;
                opacity: 0.9;
                padding: 5% 14%;
                font-size: 46px;
                line-height: 46px;
                color: white;
                font-weight: bold;
            }
        }

        .side-nav {
            background-color: #7A0000;
            font-size: 16px;
            color: white;
            font-weight: 500;
            height: max-content;

            .accordion-section {
                padding: 2rem 8.8%;
                width: 100%;

                .menu-item {
                    margin-left: -10.6%;
                    padding-left: 9%;
                    padding-top: 3%;
                    padding-bottom: 3%;
                }

                .menu-item-active {
                    border-left: 5px solid #FFFFFF !important;
                }

                .accordion {
                    background: none;
                    color: white;
                    cursor: pointer;
                    padding: 3% 0 3% 9%;
                    width: inherit;
                    text-align: left;
                    border: none;
                    outline: none;
                    transition: 0.4s;
                    font-weight: bold;
                }

                .panel {
                    font-weight: 400;
                    color: white;
                    display: none;
                    overflow: hidden;
                    flex-direction: column;
                    border-left: 1px solid #B40000;

                    div {
                        margin: 2% 0 2% 10%;
                    }

                    .sub-item {
                        margin: 2% 0 2% 10%;
                        text-decoration: none;
                        color: #fff;
                    }
                    .sub-item a{
                        color: #fff;
                    }
                    .sub-item a:hover{
                        color: lightgray;
                    }
                    .sub-item:active {
                        text-decoration: none;
                    }
                }

                .accordion:after {
                    content: url("/images/expandWhite.png");
                    font-size: 16px;
                    float: right;
                    margin-left: 5px;
                    margin-right: -14%;
                }

                .active:after {
                    content: url("/images/collapseWhite.png");
                    margin-right: -14%;
                }
            }
        }

        .side-content {
            padding: 0 1.5rem 2rem;

            .title {
                font-size: 28px;
            }

            .subtitle {
                font-size: 18px;
                font-weight: 600;
            }

            .bank-section {
                .bank {
                    border: 1px solid #e4e4e4;
                    width: 24%;
                    margin-right: 1%;
                    padding: 2% 1%;

                    .name {
                        color: #7a0012;
                        font-weight: bold;
                        margin-top: 1%;
                        font-size: 12px;
                        line-height: 20px;
                        text-align: center;
                    }

                    .acc-no {
                        text-align: center;
                        font-size: 12px;
                        line-height: 20px;
                    }

                    .branch {
                        text-align: center;
                        font-size: 12px;
                        line-height: 20px;
                    }

                    .acc-type {
                        text-align: center;
                        font-size: 12px;
                        line-height: 20px;
                    }
                }
            }

            .steps {
                padding: 1.2rem 0;
                display: flex;
                align-items: flex-start;
                border-bottom: 1px dashed #dddddd;

                .details {
                    font-size: 15px;

                    .note {
                        color: #696969;
                    }
                }

                .video {
                    img {
                        width: 70%;
                    }
                }

                .title {
                    font-size: 18px;
                    font-weight: 600;
                }
            }


            .howto-receive {
                .title {
                    font: normal normal 600 18px/26px Montserrat;
                }

                .country-select {
                    select {
                        border-radius: 0;
                        border: 1px solid #d0d0d0;
                        outline: none;
                        width: 40%;
                        padding: 2% 3%;
                    }
                }

                .receiving-details {
                    .bank-depo {
                        .head-title {
                            font: normal normal 600 18px/26px Montserrat;
                            border-radius: 0;
                            border: 1px solid #d0d0d0;
                            outline: none;
                            width: 40%;
                            padding: 1.5% 3%;
                            height: 100%;
                        }

                        .bank-name {
                            font: normal normal normal 16px/24px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #7A0000;
                            outline: none;
                            width: 60%;
                            padding: 1.5% 2%;
                            background: #7A0000;
                            color: white;
                        }

                        .names {
                            border-bottom: 1px solid #dbdbdb75;
                            padding: 2% 0;
                        }

                        .names:last-child {
                            border-bottom: none;
                        }
                    }

                    .cash-depo {
                        .head-title {
                            font: normal normal 600 18px/26px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #d0d0d0;
                            outline: none;
                            width: 40%;
                            padding: 1.5% 3%;
                            height: 100%;
                        }

                        .bank-name {
                            font: normal normal normal 16px/24px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #7A0000;
                            outline: none;
                            width: 60%;
                            padding: 0 2%;
                            background: #7A0000;
                            color: white;

                            .names {
                                border-bottom: 1px solid #dbdbdb75;
                                padding: 2% 0;
                            }

                            .names:last-child {
                                border-bottom: none;
                            }
                        }
                    }

                    .wallet {
                        .head-title {
                            font: normal normal 600 18px/26px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #d0d0d0;
                            outline: none;
                            width: 40%;
                            padding: 1.5% 3%;
                            height: 100%;
                        }

                        .bank-name {
                            font: normal normal normal 16px/24px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #7A0000;
                            outline: none;
                            width: 60%;
                            padding: 0 2%;
                            background: #7A0000;
                            color: white;

                            .names {
                                border-bottom: 1px solid #dbdbdb75;
                                padding: 2% 0;
                            }

                            .names:last-child {
                                border-bottom: none;
                            }
                        }
                    }

                    .home-del {
                        .head-title {
                            font: normal normal 600 18px/26px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #d0d0d0;
                            outline: none;
                            width: 40%;
                            padding: 1.5% 3%;
                            height: 100%;
                        }

                        .bank-name {
                            font: normal normal normal 16px/24px Montserrat;
                            border-radius: 0px;
                            border: 1px solid #7A0000;
                            outline: none;
                            width: 60%;
                            padding: 0 2%;
                            background: #7A0000;
                            color: white;

                            .names {
                                border-bottom: 1px solid #dbdbdb75;
                                padding: 2% 0;
                            }

                            .names:last-child {
                                border-bottom: none;
                            }
                        }
                    }

                }
            }

            .howto-register {
                .steps {
                    padding: 2.5rem 0;
                    display: flex;
                    align-items: flex-start;
                    border-bottom: 1px dashed #dddddd;

                    .details {
                        font-size: 24px;
                        font-weight: bold;

                        .note {
                            font-size: 16px;
                            color: black;
                            font-weight: normal;
                        }
                    }
                }

                .search-box {
                    position: relative;

                    .has-search .form-control {
                        padding-left: 5.375rem;
                    }

                    .has-search .form-control-feedback {
                        position: absolute;
                        z-index: 2;
                        display: block;
                        width: 2.375rem;
                        height: 2.375rem;
                        line-height: 2.375rem;
                        text-align: center;
                        pointer-events: none;
                        color: #aaa;
                    }

                    input {
                        outline: none;
                        border-radius: 0;
                        border-color: #7A0000;
                        color: #7A0000;
                    }

                    input::placeholder {
                        color: #7A0000;
                    }

                    .form-control:focus {
                        border-color: inherit;
                        -webkit-box-shadow: none;
                        box-shadow: none;
                    }

                    img {
                        position: absolute;
                        right: 14%;
                        top: 50%;
                        width: 3%;
                    }
                }

                .category-tab {
                    .item {
                        img {
                            width: 35%;
                        }

                        .tab-title {
                            color: #7A0000;
                            font: normal normal normal 14px/22px Montserrat;
                        }
                    }
                }
            }

            .qa-register {
                .main-section {
                    .head {
                        font: normal normal 600 16px/24px Montserrat;
                    }

                    span {
                        font: normal normal normal 14px/22px Montserrat;
                        color: #7A0000;
                    }

                    .qa-block {
                        margin-bottom: 1%;

                        .ques {
                            font: normal normal 600 16px/24px Montserrat;
                            margin-bottom: 1%;
                        }

                        span {
                            font: normal normal normal 14px/22px Montserrat;
                            color: #7A0000;
                        }
                    }
                }
            }
        }
    }
</style>
