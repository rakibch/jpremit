<template>
    <div class="header-section">
        <div class="header-top">
            <div class="row">
                <div
                    class="col-md-3 d-flex flex-column align-items-center justify-content-center justify-content-md-start mb-3 mb-xl-0 mt-xl-2">
                    <router-link to="/">
                        <img :src="jrfLogo" class="site-logo" alt=""/>
                    </router-link>
                    <small class="mt-2">
                        資金移動業者 「関東財務局長 第 00024 号」
                    </small>
                </div>
                <div class="col-md-9">
                    <div class="row">
                        <div class="col-12 d-flex justify-content-center justify-content-md-end mb-2 mb-xl-4">
                            <div
                                class="registration-links d-flex flex-wrap justify-content-center justify-content-md-end">
                                <a href="https://regapp.jpremitpay.com/index.php" class="btn mlr-link" target="_blank">
                                    {{ cLang.multi_language_registration }}
                                </a>
                                <a href="/files/corporate_registration_form.pdf" class="btn crf-link" target="_blank">
                                    {{ cLang.corporate_registration_form }}
                                </a>
                                <a href="/files/individual_registration_form.pdf" class="btn irf-link" target="_blank" v-if="this.languageId!='id'">
                                    {{ cLang.individual_registration_form }}
                                </a>
                                <a href="/files/Formulir-Pendaftaran-JRF-Indonesia.pdf" class="btn irf-link" target="_blank" v-else-if="this.languageId==='id'">
                                    {{ cLang.individual_registration_form }}
                                </a>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="row">
                                <div
                                    class="col-12 col-xl-7 d-flex align-items-center justify-content-center justify-content-md-end mb-2 mb-xl-0">
                                    <div class="tts-rate mr-3">
                                        <p style="width: 48%; background-image: url('/images/tts_icon.png'); background-repeat: no-repeat; background-position: 8% 42%; background-size: 15px;">
                                            USD/JPY <br> Today rates
                                        </p>
                                        <p style="width: 25%;">
                                            TTB <br> {{ foreignExchangeRates.tts_buy }}
                                        </p>
                                        <p style="width: 25%;">
                                            TTS <br> {{ foreignExchangeRates.tts_sell }}
                                        </p>
                                    </div>
                                    <div class="tts-rate">
                                        <p style="width: 48%; background-image: url(/images/tts_icon.png); background-repeat: no-repeat; background-position: 8% 42%; background-size: 15px;">
                                            USD/JPY <br> Today rates
                                        </p>
                                        <p style="width: 25%;">
                                            Buy <br> {{ foreignExchangeRates.usd_buy }}
                                        </p>
                                        <p style="width: 25%;">
                                            Sell <br> {{ foreignExchangeRates.usd_sell }}
                                        </p>
                                    </div>
                                </div>
                                <div
                                    class="col-12 col-xl-5 d-flex align-items-center justify-content-center justify-content-md-end">
                                    <div class="dropdown language">
                                        <button class="btn dropdown-toggle shadow-none" type="button"
                                                data-toggle="dropdown">
                                            {{ activeLang }}
                                        </button>
                                        <div class="dropdown-menu">
                                            <a class="dropdown-item" href="#" v-for="language in languageList"
                                               @click.prevent="langSelect(language.id)">
                                                <img :src="language.flag" width="24" class="mr-2"
                                                     :alt="language.name">
                                                {{ language.name }}
                                            </a>
                                        </div>
                                    </div>
                                    <div class="dropdown facebook">
                                        <button class="btn btn-sm dropdown-toggle shadow-none" type="button"
                                                data-toggle="dropdown">
                                            <img src="/images/fb-icon.png" alt="">
                                        </button>
                                        <div class="dropdown-menu">
                                            <a class="dropdown-item" :href="country.fb_url"
                                               v-for="country in countryList"
                                               v-if="country.fb_url" target="_blank">
                                                <img :src="country.flag_url" width="24" class="mr-2"
                                                     :alt="country.name">
                                                {{ country.name }}
                                            </a>
                                        </div>
                                    </div>
                                    <a href="#" class="login btn btn-primary mr-2" @click.prevent="loginLink">
                                        <i class="fa fa-sign-in mr-2"></i> {{ cLang.login }}
                                    </a>
                                    <a href="#" class="signup btn btn-danger" @click.prevent="signupLink">
                                        <i class="fa fa-plus mr-2"></i> {{ cLang.sign_up }}
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="header-nav">
            <div class="header-nav__inner">
                <nav class="navbar navbar-expand-lg navbar-light">
                    <router-link class="navbar-brand d-lg-none" to="/">Navigation</router-link>
                    <button class="navbar-toggler" type="button" data-toggle="collapse"
                            data-target="#headerNav">
                        <span class="navbar-toggler-icon"></span>
                    </button>

                    <div class="collapse navbar-collapse" id="headerNav">
                        <ul class="navbar-nav mx-auto">
                            <li class="nav-item">
                                <router-link to="/" exact class="nav-link">
                                    {{ cLang.home }}
                                </router-link>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button"
                                   data-toggle="dropdown">
                                    {{ cLang.about_us }}
                                </a>
                                <div class="dropdown-menu" aria-labelledby="navbarDropdown">
                                    <router-link to="/cprofile" class="dropdown-item text-capitalize">
                                        {{ cLang.company_profile }}
                                    </router-link>
                                    <div class="dropdown-divider"></div>
                                    <router-link to="/aboutus" class="dropdown-item">
                                        {{ cLang.about_us }}
                                    </router-link>
                                </div>
                            </li>
                            <li class="nav-item">
                                <router-link to="/howto" class="nav-link">
                                    {{ cLang.send_receive_money }}
                                </router-link>
                            </li>
                            <li class="nav-item">
                                <router-link to="/feerate" class="nav-link">
                                    {{ cLang.fee_exchange_rate }}
                                </router-link>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown2" role="button"
                                   data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                    {{ cLang.contact_us }}
                                </a>
                                <div class="dropdown-menu" aria-labelledby="navbarDropdown2">
                                    <router-link to="/contactus" class="dropdown-item">Customer Care</router-link>
                                    <div class="dropdown-divider"></div>
                                    <router-link to="/account-deletion" class="dropdown-item">Account Deletion</router-link>
                                    <div class="dropdown-divider"></div>
                                    <router-link to="/branches" class="dropdown-item">JRF Offices</router-link>
                                    <div class="dropdown-divider"></div>
                                    <router-link to="/agents" class="dropdown-item">JRF Agents</router-link>
                                    <div class="dropdown-divider"></div>
                                    <router-link to="/global-offices" class="dropdown-item">Global Office</router-link>
                                </div>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown3" role="button"
                                   data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                    {{ cLang.blog }}
                                </a>
                                <div class="dropdown-menu" aria-labelledby="navbarDropdown3">
                                    <a class="dropdown-item"
                                       :href="`https://blog.jpremit.com/?cat=3`">
                                        {{ cLang.jrf_news }}
                                    </a>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item"
                                       :href="`https://blog.jpremit.com/?cat=4`">
                                        {{ cLang.jrf_services }}
                                    </a>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item"
                                       :href="`https://blog.jpremit.com/?cat=14`">
                                        {{ cLang.style_beauty }}
                                    </a>
                                </div>
                            </li>
                            <li class="nav-item">
                                <a href="https://jrfpay.jp/" class="nav-link" target="_blank">
                                    JRF Pay
                                </a>
                            </li>
                            <li class="nav-item">
                                <router-link to="/about-lawson" class="nav-link" id="lawsonId">Lawson</router-link>
                            </li>
                            <li class="nav-item">
                                <router-link to="/jrf-gallery" class="nav-link">
                                    {{ cLang.jrf_gallery }}
                                </router-link>
                            </li>

                        </ul>
                    </div>
                </nav>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "ClientHeaderComponent",
        data() {
            return {
                socialModal: false,
                languageModal: false,
                jrfLogo: "/images/jrf_logo.png",
                fbIcon: "/images/fb-icon.png",
                expandIcon: "/images/expand-icon.png",
                countryList: [],
                foreignExchangeRates: {},
                languageId: '',
                langId: '',
            };
        },
        mounted() {
            this.setLanguage();
            this.fetchCountry();
            this.fetchForeignExchangeRates();
            this.menuCloseAfterClick();
            // Hide navigation in responsive mode
            $(document).click(function (event) {
                if (!$(event.target).is('.navbar-collapse *')) {
                    $('.navbar-collapse').collapse('hide');
                }
            });

        },
        methods: {
            fetchForeignExchangeRates() {
                axios.get(`/api/fetch/foreign-exchange-rates`)
                    .then(response => {
                        this.foreignExchangeRates = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
            setLanguage(){
                if (this.$route.path === '/jp' ) {
                    /*============Loading whole site as we hit /jp ==========*/
                    let item = localStorage.getItem('lang');
                    if (item !== 'ja' || item === null || item === '') {
                        localStorage.setItem('lang', 'ja');
                        this.$router.push({ path: '/jp' });
                        location.reload();
                    }
                } else {
                    let item = localStorage.getItem('lang');
                    if (item !== 'en') {
                        this.languageId = item;
                    } else {
                        this.languageId = 'en';
                    }
                }
            },
            langSelect(lang_id) {
                this.languageModal = !this.languageModal;
                localStorage.setItem('lang', lang_id);
                location.reload();
            },

            socialSites() {
                this.socialModal = !this.socialModal;
            },
            languageLists() {
                this.languageModal = !this.languageModal;
            },
            loginLink() {
                window.open('https://system.jpremit.com/online/')
            },
            menuCloseAfterClick() {
                //
            }
        }
    };
</script>

<style lang="scss" scoped>
    #lawsonId{
        background-color: #931013;
        color: #fff;
        font-weight: 600;
        animation: toggle-bg-color 2s ease-in-out infinite;
    }
    @keyframes toggle-bg-color {
        0% {
            background-color: #931013;
            color: #fff;
            font-weight: 600;
        }
        50% {
            background-color: #D58F02;
            color: #ffffff;
            font-weight: 600;
        }
        100% {
            background-color: #931013;
            color: #fff;
            font-weight: 600;
        }
    }
    .header-section {
        .header-top {
            padding: 0 8% 20px;

            @media (max-width: 1200px) {
                padding: 15px 4%;
            }

            .site-logo {
                max-width: 250px;
                width: auto;
            }

            .registration-links {
                column-gap: 5px;

                .btn {
                    padding: 0.15rem 0.475rem;
                    border-radius: 0 0 4px 4px;
                    box-shadow: 0 1px 4px #00000047;
                    font-size: 0.975rem;

                    @media (max-width: 600px) {
                        font-size: 0.875rem;
                        margin-bottom: 5px;
                    }

                    @media (max-width: 992px) {
                        margin-bottom: 5px;
                    }

                    @media (max-width: 1200px) {
                        border-radius: 4px;
                    }

                    &.irf-link {
                        color: #fff;
                        background: #F9A600;

                        &:hover {
                            background: #d58f02;
                        }
                    }

                    &.crf-link {
                        color: #fff;
                        background: #bf323f;

                        &:hover {
                            background: #970609;
                        }
                    }

                    &.mlr-link {
                        color: #fff;
                        background: #1161aa;

                        &:hover {
                            background: #0d508d;
                        }
                    }
                }
            }

            .tts-rate {
                width: 223px;
                height: 55px;
                background: url("/images/tts_bg.png");
                background-repeat: no-repeat;
                background-size: 100% 100%;
                font-size: 11px;
                font-weight: bold;
                color: #fff;

                p {
                    float: left;
                    padding: 10px 0 0 0;
                    text-align: center;
                    margin-bottom: 0;
                    text-transform: uppercase;
                }
            }

            .language {
                .dropdown-item {
                    padding: 0.525rem 1.25rem;

                    img {
                        border: 1px solid #696969a3;
                        border-radius: 2px;
                    }
                }

                button {
                    text-transform: uppercase;
                    @media (max-width: 600px) {
                        font-size: 14px;
                    }
                }
            }

            .facebook {
                .dropdown-item {
                    padding: 0.525rem 1.25rem;

                    img {
                        border: 1px solid #696969a3;
                        border-radius: 2px;
                    }
                }

                button {
                    &:after {
                        display: none;
                    }
                }
            }

            .login {
                border: 1px solid #bf323f;
                background-color: transparent;
                color: #bf323f;
                white-space: nowrap;
                @media (max-width: 600px) {
                    font-size: 14px;
                }
            }

            .signup {
                background-color: #bf323f;
                border: 1px solid #bf323f;
                white-space: nowrap;
                @media (max-width: 600px) {
                    font-size: 14px;
                }

                &:hover {
                    background-color: rgb(151, 6, 9);
                    border-color: rgb(151, 6, 9);
                }
            }
        }

        .header-nav {
            background: rgb(131, 5, 8);
            background: linear-gradient(0deg, rgba(131, 5, 8, 1) 21%, rgba(166, 28, 31, 1) 67%, rgba(194, 47, 50, 1) 90%);
            border-bottom: 1px solid #9b4545;
            border-top: 2px solid #9b4545;

            &__inner {
               // padding: 0 8%;

                @media (max-width: 1200px) {
                  //  padding: 0 4%;
                }

                .navbar {
                    min-height: auto;
                    background: none;
                    padding: 0;

                    .navbar-brand {
                        padding: 10px 0;
                        margin: 0;
                        color: #fff;
                        display: flex;
                        align-items: center;
                    }

                    .navbar-toggler {
                        border-color: #afafafb5;
                        filter: brightness(0) invert(1);
                    }

                    .nav-item {
                        .nav-link {
                            color: #ffffff;
                            text-transform: uppercase;
                            padding: 1rem 1.875rem;
                            font-size: 0.9rem;
                            white-space: nowrap;
                            transition: all 0.2s ease-in-out;

                            @media(max-width: 992px) {
                                padding: 0.875rem 1.25rem;
                            }

                            &:hover {
                                background: #be001c;
                            }

                            &.active {
                                background: #740e0e;
                            }
                        }

                        .dropdown-menu {
                            padding: 0.5rem 0;

                            .dropdown-item {
                                font-size: 0.9rem;

                                &:hover {
                                    background-color: #be001c !important;
                                    color: #fff !important;
                                }
                            }
                        }
                    }
                }

                @media (max-width: 992px) {
                    .navbar {
                        .navbar-toggler {
                            // border: none;
                            padding: 0.1rem 0.5rem;
                        }

                        .navbar-collapse {
                            align-items: center;
                            position: absolute;
                            top: 50px;
                            z-index: 1;
                            content: '';
                            width: 100%;
                        }

                        .navbar-nav {
                            align-items: self-start;
                            background: #ffffff;
                            border: 1px solid #dddddd;
                            border-radius: 4px;
                            padding: 10px;

                            li {
                                margin: 5px 0;
                            }

                            .nav-item {
                                width: 100%;

                                .nav-link {
                                    color: #be001c;
                                    padding: 0.275rem 0.375rem;
                                    border-radius: 0.25rem;
                                    width: 100%;

                                    &.active {
                                        color: #ffffff;
                                    }

                                    &:hover {
                                        color: #ffffff;
                                    }
                                }
                            }

                            .dropdown + .dropdown {
                                margin-left: 0;
                                width: 100%;
                            }

                            .dropdown-menu {
                                position: absolute;
                                left: 0;
                                width: 100%;
                            }

                            .dropdown {
                                .dropdown-item {
                                    padding: 0 1.5rem;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
</style>
