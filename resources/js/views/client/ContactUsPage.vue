<template>
    <div class="body p-0">
        <div class="banner">
            <div class="overlay text-uppercase">
                {{ cLang.contact_us }}
            </div>
        </div>
        <div class="content-body w-70 mx-auto my-5">
            <div class="row no-gutters">
                <div class="col-12 col-md-6">
                    <div class="side-nav">
                        <div class="form-group country-select">
                            <label for="countrySelect" class="title">
                                {{ cLang.customer_care }}
                            </label>
                            <select class="form-control select-menu" id="countrySelect"
                                    placeholder="Select Country Name"
                                    v-model="cid" @change="fetchBranches">
                                <option>{{ cLang.select_country }}</option>
                                <option v-for="country in countryList" :value="country.id" :id="country.id">
                                    {{ country.name }}
                                </option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-6">
                    <div class="side-content">
                        <div class="side-bottom d-flex flex-column justify-content-between">
                            <div class="branch">
                                <div class="fb-msn" v-if="branchfb_mlink">
                                    Facebook Messenger:
                                    <a :href="branchfb_mlink" target="_blank">
                                        Click Here
                                    </a>
                                </div>
                                <div class="line-zalo" v-if="branchline_zalo">
                                    Line/Zalo:
                                    <a :href="branchline_zalo" target="_blank">
                                        Click Here
                                    </a>
                                </div>
                                <div class="hotline" v-if="branchphone_mobile">
                                    Phone: <span>{{ branchphone_mobile }}</span>
                                </div>
                                <div class="email" v-if="branchemail">
                                    Email: <span>{{ branchemail }}</span>
                                </div>
                                <div class="email" v-if="branchfax">
                                    Fax: <span>{{ branchfax }}</span>
                                </div>
                            </div>
                            <div class="follow-us" v-if="fb_url || tw_url || yt_url || insta_url || tt_url">
                                Follow Us:
                            </div>
                            <div class="social-icons mt-2 w-60 d-flex justify-content-start">
                                <img class="mr-2" :src="fbIcon" @click="linkOpenTab(fb_url)" v-if="fb_url" alt="">
                                <img class="mr-2" :src="twitterIcon" @click="linkOpenTab(tw_url)" v-if="tw_url" alt="">
                                <img class="mr-2" :src="youtubeIcon" @click="linkOpenTab(yt_url)" v-if="yt_url" alt="">
                                <img class="mr-2" :src="instaIcon" @click="linkOpenTab(insta_url)" v-if="insta_url"
                                     alt="">
                                <img class="mr-2" :src="tiktokIcon" @click="linkOpenTab(tt_url)" v-if="tt_url" alt="">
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
        name: "ContactUsPage",
        data() {
            return {
                cid: null,
                nearlocation: null,
                fbIcon: '/images/icons/fb.png',
                twitterIcon: '/images/icons/twitter.png',
                youtubeIcon: '/images/icons/youtube.png',
                instaIcon: '/images/icons/instagram.png',
                tiktokIcon: '/images/icons/tiktok.png',
                countryList: [],
                branchList: {},
                socialLinks: {},
                // sbData: {},
                findBranch: {},
                fb_url: '',
                insta_url: '',
                tt_url: '',
                tw_url: '',
                yt_url: '',
                branchfb_mlink: '',
                branchline_zalo: '',
                branchphone_mobile: '',
                branchemail: '',
                branchfax: '',
                mapCoordination: null,
            };
        },
        mounted() {
            this.fetchCountry();
            this.fetchBranches();

            setTimeout(function () {
                $("#countrySelect option[value='14']").attr('selected', true);
            }, 3000);
        },
        methods: {
            mapOpen(link) {
                this.mapCoordination = link;
            },
            linkOpenTab(link) {
                window.open(link);
            },
            fetchBranches() {
                this.mapCoordination = null;
                this.branchList = {};
                this.socialLinks = {};
                this.fb_url = '';
                this.insta_url = '';
                this.tt_url = '';
                this.tw_url = '';
                this.yt_url = '';

                this.findBranch['c_id'] = this.cid ?? '14';
                this.findBranch['location'] = this.nearlocation;

                axios.post(`/api/fetch/country/branches`, this.findBranch)
                    .then(response => {
                        this.sbData = response.data;
                        if (this.sbData['countryBranches'] != null) {
                            this.branchList = this.sbData['countryBranches'];

                            this.branchfb_mlink = this.branchList.fb_mlink;
                            this.branchline_zalo = this.branchList.line_zalo;
                            this.branchphone_mobile = this.branchList.phone_mobile;
                            this.branchemail = this.branchList.email;
                            this.branchfax = this.branchList.fax;
                        } else if (this.sbData['countryBranches'] == null) {
                            this.branchfb_mlink = '';
                            this.branchline_zalo = '';
                            this.branchfax = '';

                            this.branchphone_mobile = '+81-3-5733-4337';
                            this.branchemail = 'info@jpremit.com';
                        }

                        if (this.sbData['countrySocial'] !== '') {
                            this.socialLinks = this.sbData['countrySocial'];
                        }

                        if (this.socialLinks.fb_url) {
                            this.fb_url = this.socialLinks.fb_url;
                        }

                        if (this.socialLinks.insta_url) {
                            this.insta_url = this.socialLinks.insta_url;
                        }

                        if (this.socialLinks.tt_url) {
                            this.tt_url = this.socialLinks.tt_url;
                        }

                        if (this.socialLinks.tw_url) {
                            this.tw_url = this.socialLinks.tw_url;
                        }

                        if (this.socialLinks.yt_url) {
                            this.yt_url = this.socialLinks.yt_url;
                        }
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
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

        .content-body {
            background-color: #7A0000;

            .side-nav {
                background-color: #7A0000;
                font-size: 16px;
                color: white;
                font-weight: 500;
                padding: 2rem 1.5rem;

                .country-select {
                    .title {
                        color: white;
                        font-size: 16px;
                        margin-bottom: 0.5em;
                    }

                    .select-menu {
                        border: 1px solid white;
                        border-radius: 0;
                        background: #7A0000;
                        color: white;
                        font-size: 14px;
                    }
                }

                .form-control::placeholder { /* Chrome, Firefox, Opera, Safari 10.1+ */
                    color: white;
                    opacity: 1; /* Firefox */
                }
            }

            .side-content {
                background: #BE001C;
                min-height: 100%;

                .side-bottom {
                    padding: 2rem 1.5rem;

                    .country {
                        color: white;
                        font-size: 16px;
                        line-height: 24px;
                        font-weight: 600;
                    }

                    .fb-msn, .line-zalo, .hotline, .email, .follow-us {
                        color: white;
                        font-size: 14px;
                        line-height: 25px;
                        font-weight: 600;

                        span {
                            font-weight: 500;
                        }

                        a {
                            font-weight: 500;
                            color: white;
                        }
                    }

                    .social-icons {
                        img {
                            cursor: pointer;
                        }
                    }
                }

                .title {
                    font-size: 28px;
                }
            }
        }
    }
</style>
