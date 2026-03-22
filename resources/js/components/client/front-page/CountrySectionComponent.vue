<template>
    <div class="country-section">
        <div class="overlay-box py-4 d-flex flex-column">
            <div class="title text-center mb-4">{{ cLang.choose_your_receiver_country }}</div>
            <div class="countries d-flex mx-auto">
                <div class="country-column d-flex justify-content-start">
                    <div class="btn" v-for="country in countryList" @click="$router.push('/feerate')">
                        <div class="flag-holder mx-1">
                            <img :src="country.flag_url" class="" alt="">
                        </div>
                        {{ country.name }}
                        <img :src="arrowRight" class="arrow" alt="">
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        data() {
            return {
                arrowRight: "/images/arrow-right.png",
                countryList: [],
            };
        },
        mounted() {
            this.fetchCountry();
        },
        methods: {
            //
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .country-section {
            background: url("/images/country-background.png") no-repeat;
            background-size: cover;

            .overlay-box {
                background: #7A0012;
                opacity: 0.8;

                .title {
                    color: white;
                    font-size: 32px;
                    margin-bottom: 2%;
                }

                .countries {
                    width: 80%;

                    .country-column {
                        width: 100%;
                        flex-wrap: wrap;
                        column-count: 4;

                        .btn {
                            position: relative;
                            background: #42000A;
                            color: white;
                            font-size: 13px;
                            //line-height: 32px;
                            display: flex;
                            align-items: center;
                            border-radius: 0px;
                            //min-width: 19%;
                            width: 19.5%;
                            margin-bottom: 1%;
                            margin-right: 0.5%;

                            .flag-holder {
                                width: 32px;
                                height: 32px;
                                border-radius: 50%;
                                overflow: hidden;
                                display: flex;
                                justify-content: center;
                                vertical-align: middle;

                                img {
                                    width: 150%;
                                    max-width: 150% !important;
                                    max-height: 34px;
                                }
                            }

                            .arrow {
                                position: absolute;
                                right: 5%;
                            }
                        }
                    }
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .country-section {
                display: none !important;

                .overlay-box {

                    .title {
                        font-size: 16px;
                    }

                    .countries {

                        .country-column {

                            .btn {
                                font-size: 16px;
                                line-height: 16px;
                            }
                        }
                    }
                }
            }
        }
    }
</style>
