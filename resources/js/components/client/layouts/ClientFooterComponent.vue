<template>
    <div class="container-fluid p-0">
        <div class="d-flex flex-column">
            <div class="get-started d-flex justify-content-center w-100 py-4">
                {{ cLang.ready_to_send }}
                <button class="px-5 mx-2" @click="signupLink">
                    {{ cLang.get_started }}
                </button>
            </div>

            <jrf-associated-partner-component/>

            <div class="main-footer mx-auto w-80 mt-4">
                <div class="row">
                    <div class="col-6 col-lg-3">
                        <div class="howto flex-column d-flex">
                            <div class="titles py-2">{{ cLang.how_to }}</div>
                            <div class="details mt-2">
                                <ul>
                                    <li>
                                        <router-link to="/howto">{{ cLang.register }}</router-link>
                                    </li>
                                    <li>
                                        <router-link to="/howto">{{ cLang.send_money }}</router-link>
                                    </li>
                                    <li>
                                        <router-link to="/howto">{{ cLang.receive_money }}</router-link>
                                    </li>
                                    <li>
                                        <router-link to="/contactus">{{ cLang.contact_us }}</router-link>
                                    </li>
                                    <li>
                                        <router-link to="/howto">{{ cLang.qanda }}</router-link>
                                    </li>
                                    <li>
                                        <a href="https://jrfpay.jp/" target="_blank">
                                            JRF Pay
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="service flex-column d-flex">
                            <div class="titles py-2">{{ cLang.service }}</div>
                            <div class="details mt-2">
                                <ul>
                                    <li>
                                        <router-link to="/feerate">{{ cLang.remittance_fee }}</router-link>
                                    </li>
                                    <li>
                                        <router-link to="/feerate">{{ cLang.exchange_rate }}</router-link>
                                    </li>
                                    <li>{{ cLang.remittance_certificate }}</li>
                                    <li>
                                        <router-link to="/aboutus">{{ cLang.gallery }}</router-link>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="blogs flex-column d-flex">
                            <div class="titles py-2">{{ cLang.blogs }}</div>
                            <div class="details mt-2">
                                <ul>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=12`">
                                            {{ cLang.living_abroad }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=13`">
                                            {{ cLang.travel }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=14`">
                                            {{ cLang.style_beauty }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=83`">
                                            {{ cLang.moving }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=15`">
                                            {{ cLang.learning_jp }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=16`">
                                            {{ cLang.parenting }}
                                        </a>
                                    </li>
                                    <li>
                                        <a :href="`https://blog.jpremit.com/?cat=79`">
                                            {{ cLang.other_tips }}
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-lg-3">
                        <div class="storessl flex-column d-flex mt-4">
                            <div class="stores d-flex justify-content-center justify-content-md-end">
                                <img :src="appStore"
                                     @click="linkOpenTab('https://apps.apple.com/jp/app/jrf-wallet/id1479903191?l=en')" alt=""
                                     class="mr-2">
                                <img :src="playStore"
                                     @click="linkOpenTab('https://play.google.com/store/apps/details?id=com.inficare.iremit.jrf&hl=en&gl=US')"
                                     alt="">
                            </div>
                            <div class="ssl w-100 d-flex justify-content-end mt-3">
                                <div class="text w-70 mr-2">
                                    {{ cLang.ssl_tagline }}
                                </div>
                                <div class="sslicon text-right w-25">
                                    <img :src="ssl" alt="">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="sendmoneyto w-80 mx-auto d-flex py-2 flex-column">
                <div class="titles">{{ cLang.send_money_to }}</div>
                <ul class="countries d-flex justify-content-start mt-1">
                    <li v-for="country in countryList" v-if="country.flyer_url">
                       <span @click="fileOpen(country.flyer_url)">
                           {{ country.name }}
                       </span>
                    </li>
                </ul>
            </div>
            <div class="bottom-footer w-80 mx-auto py-2">
                <div class="row">
                    <div class="col-sm-1 mb-sm-3">
                        <img :src="jrfLogo" class="footer-logo" alt="">
                    </div>
                    <div class="col-sm-10">
                        <div class="row">
                            <div class="col-6 col-lg-3">
                                <div class="column">
                                    <ul>
                                        <li @click="fileOpen(tcwr)">{{ cLang.terms_condition_reg }}</li>
                                        <li @click="fileOpen(tcwor)">{{ cLang.terms_condition_wo_reg }}</li>
                                        <li @click="fileOpen(dp)">{{ cLang.data_privacy }}</li>
                                        <li @click="fileOpen(paasf)">{{ cLang.policy_anti_social_force }}</li>
                                        <li @click="fileOpen(lian)">{{ cLang.legal_information_notice }}</li>
                                        <li @click="fileOpen(jjo)">{{ cLang.jrf_japan_office}}</li>
                                    </ul>
                                </div>
                            </div>
                            <div class="col-6 col-lg-3">
                                <div class="column">
                                    <ul>
                                        <li @click="fileOpen(ic)">{{ cLang.internal_charter }}</li>
                                        <li @click="fileOpen(ecl)">{{ cLang.eligible_country_list }}</li>
                                        <li @click="fileOpen(jwactac)">{{ cLang.jrf_wallet_terms_condition }}</li>
                                        <li @click="fileOpen(ekyc)">{{ cLang.ekyc }}</li>
                                        <li @click="fileOpen(hpopi)">
                                            {{ cLang.handling_policy_of_personal_information }}
                                        </li>
                                        <li @click="fileOpen(isp)">{{ cLang.information_security_policy }}</li>
                                    </ul>
                                </div>
                            </div>
                            <div class="col-6 col-lg-3">
                                <div class="column">
                                    <ul>
                                        <li @click="fileOpen(pfhp)">{{ cLang.policy_handicapped_person }}</li>
<!--                                        <li @click="fileOpen(pntc)">{{ cLang.pre_notification }}</li>-->
                                        <li @click="fileOpen(tc)">{{ cLang.transaction_confirmation }}</li>
                                        <li @click="fileOpen(rpd)">{{ cLang.retained_personal_data }}</li>
                                        <li @click="fileOpen(cap)">{{ cLang.customer_acc_policy }}</li>
                                        <li @click="fileOpen(es)">{{ cLang.economic_sanctions }}</li>
                                    </ul>
                                </div>
                            </div>
                            <div class="col-6 col-lg-3">
                                <div class="column">
                                    <ul>
                                        <li @click="fileOpen(acp)">{{ cLang.aml_cft_policy }}</li>
                                        <li @click="fileOpen(abp)">{{ cLang.anti_bribe_policy }}</li>
                                        <li @click="fileOpen(wost)">{{ cLang.warning_scam_trans }}</li>
                                        <li @click="fileOpen(ccoi)">{{ cLang.continue_confirm_info }}</li>
                                        <li @click="fileOpen(cai)">{{ cLang.complaints_and_inquiries }}</li>
                                        <li @click="fileOpen(cffu)">{{ cLang.compensation_for_fradulant_use }}</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="credential d-flex w-100">
                <div class="d-flex justify-content-between w-80 align-items-center py-3 mx-auto">
                    <span>Head office: Modulo Hamamatsucho Bldg 3F 1-2-15-3F Hamamatsu-cho, Minato-ku, Tokyo</span>
                    <span>©2021. Japan Remit Finance Co., Ltd.</span>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    import carousel from 'vue-owl-carousel';
    import JrfAssociatedPartnerComponent from './../front-page/JrfAssociatedPartnerComponent';

    export default {
        name: "ClientFooterComponent",
        components: {
            carousel,
            JrfAssociatedPartnerComponent
        },
        data() {
            return {
                jrfLogo: "/images/jrf_logo.png",
                alliedBank: "/images/alliedBank.png",
                acbBank: "/images/acbBank.png",
                gmiBank: "/images/gmiBank.png",
                briBank: "/images/briBank.png",
                appStore: "/images/appstore.png",
                playStore: "/images/playstore.png",
                ssl: "/images/ssl.png",
                countryList: [],
                docFiles: [],
                tcwr: '',
                tcwor: '',
                dp: '',
                paasf: '',
                ic: '',
                ecl: '',
                jwactac: '',
                ekyc: '',
                hpopi: '',
                lian: '',
                pfhp: '',
                pntc: '',
                tc: '',
                rpd: '',
                cap: '',
                es: '',
                acp: '',
                abp: '',
                wost: '',
                ccoi: '',
                cai: '',
                cffu: '',
                jjo:'',
                isp: '',
            };
        },
        mounted() {
            this.fetchCountry();
            this.fetchDocFiles();
        },
        methods: {
            fileOpen(link) {
                window.open(link, '_blank')
            },
            linkOpenTab(link) {
                window.open(link, '_blank')
            },
            fetchDocFiles() {
                axios.get(`/api/doc/files`)
                    .then(response => {
                        this.docFiles = response.data;

                        // URL Mapping
                        if (this.docFiles.tcwr) {
                            this.tcwr = this.docFiles.tcwr.file_url;
                        }

                        if (this.docFiles.tcwor) {
                            this.tcwor = this.docFiles.tcwor.file_url;
                        }

                        if (this.docFiles.dp) {
                            this.dp = this.docFiles.dp.file_url;
                        }

                        if (this.docFiles.paasf) {
                            this.paasf = this.docFiles.paasf.file_url;
                        }

                        if (this.docFiles.ic) {
                            this.ic = this.docFiles.ic.file_url;
                        }

                        if (this.docFiles.ecl) {
                            this.ecl = this.docFiles.ecl.file_url;
                        }

                        if (this.docFiles.jwactac) {
                            this.jwactac = this.docFiles.jwactac.file_url;
                        }

                        if (this.docFiles.ekyc) {
                            this.ekyc = this.docFiles.ekyc.file_url;
                        }

                        if (this.docFiles.hpopi) {
                            this.hpopi = this.docFiles.hpopi.file_url;
                        }

                        if (this.docFiles.lian) {
                            this.lian = this.docFiles.lian.file_url;
                        }

                        if (this.docFiles.pfhp) {
                            this.pfhp = this.docFiles.pfhp.file_url;
                        }

                        if (this.docFiles.pntc) {
                            this.pntc = this.docFiles.pntc.file_url;
                        }

                        if (this.docFiles.tc) {
                            this.tc = this.docFiles.tc.file_url;
                        }

                        if (this.docFiles.rpd) {
                            this.rpd = this.docFiles.rpd.file_url;
                        }

                        if (this.docFiles.cap) {
                            this.cap = this.docFiles.cap.file_url;
                        }
                        if (this.docFiles.es) {
                            this.es = this.docFiles.es.file_url;
                        }

                        if (this.docFiles.acp) {
                            this.acp = this.docFiles.acp.file_url;
                        }

                        if (this.docFiles.abp) {
                            this.abp = this.docFiles.abp.file_url;
                        }

                        if (this.docFiles.wost) {
                            this.wost = this.docFiles.wost.file_url;
                        }

                        if (this.docFiles.ccoi) {
                            this.ccoi = this.docFiles.ccoi.file_url;
                        }

                        if (this.docFiles.cai) {
                            this.cai = this.docFiles.cai.file_url;
                        }

                        if (this.docFiles.cffu) {
                            this.cffu = this.docFiles.cffu.file_url;
                        }

                        if (this.docFiles.jjo) {
                            this.jjo = this.docFiles.jjo.file_url;
                        }

                        if (this.docFiles.isp) {
                            this.isp = this.docFiles.isp.file_url;
                        }
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            }
        }
    }
</script>
<style lang="scss" scoped>
    .get-started {
        color: white;
        font-size: 32px;
        font-weight: normal;
        background-color: #5B0000;

        button {
            background-color: white;
            color: #63000E;
            font-size: 23px;
            font-weight: bold;
            border: none !important;
        }
    }

    .main-footer {
        li:hover {
            color: #720011;
        }

        .howto {
            font-size: 16px;

            .titles {
                font-weight: 600;
                border-bottom: 2px solid #D4D4D4;
            }

            .details {
                font-weight: normal;

                ul {
                    list-style-type: none;
                    padding-left: 0;

                    li {
                        padding: 2% 0;
                        font-size: 12px;

                        a {
                            color: inherit !important;

                            &:hover {
                                cursor: pointer;
                            }
                        }
                    }
                }
            }
        }

        .service {
            font-size: 16px;

            .titles {
                font-weight: 600;
                border-bottom: 2px solid #D4D4D4;
            }

            .details {
                font-weight: normal;

                ul {
                    list-style-type: none;
                    padding-left: 0;

                    li {
                        padding: 2% 0;
                        font-size: 12px;

                        a {
                            color: inherit !important;

                            &:hover {
                                cursor: pointer;
                            }
                        }
                    }
                }
            }
        }

        .blogs {
            font-size: 16px;

            .titles {
                font-weight: 600;
                border-bottom: 2px solid #D4D4D4;
            }

            .details {
                font-weight: normal;

                ul {
                    list-style-type: none;
                    padding-left: 0;
                    column-count: 2;
                    column-gap: 0;

                    li {
                        padding: 2% 0;
                        font-size: 12px;

                        a {
                            color: inherit !important;
                        }

                        &:hover {
                            cursor: pointer;

                            a {
                                color: #720011;
                            }
                        }
                    }
                }
            }
        }

        .storessl {
            .stores {
                img {
                    cursor: pointer;
                }
            }

            .ssl {
                .text {
                    font-size: 12px;
                    text-align: right;
                    line-height: 15px;
                }
            }
        }
    }

    .sendmoneyto {
        border-top: 2px solid #DDDDDD;
        border-bottom: 2px solid #DDDDDD;

        .titles {
            font-size: 16px;
            font-weight: 600;
        }

        ul.countries {
            flex-wrap: wrap;
            list-style: none;
            padding: 0;
            margin: 0;

            li {
                color: #696969;
                border-right: 0.8px solid #696969;
                line-height: 100%;
                padding: 0 1%;
                margin-bottom: 1%;
                font-size: 12px;
                font-weight: normal;

                &:hover {
                    cursor: pointer;
                    color: #720011;
                }

                &:first-child {
                    padding-left: 0;
                }

                &:last-child {
                    border-right: none;
                }
            }
        }
    }

    .bottom-footer {
        font-size: 12px;
        font-weight: normal;
        color: #696969;

        .footer-logo {
            width: 110px;
        }

        .column {
            padding: 0.5rem;

            li {
                cursor: pointer;
                color: #696969;
            }

            li:hover {
                color: #720011;
            }

            ul {
                list-style-type: disc !important;
                padding-left: 0;
            }
        }
    }

    .credential {
        background-color: #720011;
        font-size: 12px;
        color: #FFFEFE;
        font-weight: 400;
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .get-started {
            font-size: 16px;

            button {
                font-size: 13px;
            }
        }

        .main-footer {
            .howto {
                font-size: 12px;
            }

            .service {
                font-size: 12px;
            }

            .blogs {
                font-size: 12px;
            }

            .storessl {
                margin-bottom: 25px;

                .stores {
                    img {
                        width: 45%;
                    }
                }

                .ssl {
                    .text {
                        font-size: 9px;
                        line-height: 12px;
                    }
                }
            }
        }

        .sendmoneyto {
            .titles {
                font-size: 12px;
            }

            .countries {
                ul {
                    li {
                        font-size: 10px;
                    }
                }
            }
        }

        .bottom-footer {
            .footer-logo {
                width: 85px;
            }

            font-size: 10px;
        }

        .credential {
            font-size: 10px;
        }
    }
</style>
