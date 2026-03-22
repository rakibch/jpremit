<template>
    <div class="banner">
        <div class="rate-scroll d-flex align-items-center">
            <div class="scroll-container overflow-hidden w-100">
                <div class="jpy-rate w-mc">
                    <div class="citems" v-for="(country, index) in countryList" :key="index"
                         v-if="country.fx_rate">
                        <div>
                            <img :src="country.flag_url" alt="">
                            {{ country.fx_rate }} {{ country.currency }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="title-ribbon">
            <router-link to="/today-rates">
                <img :src="rateRibbon" alt="rate-ribbon">
            </router-link>
        </div>
        <carousel v-if="images.length > 0" :items="1" :autoplay="true" :nav="true" :dots="false"
                  :autoplayHoverPause="true"
                  :navText="[`<i class='fa fa-angle-left'></i>`, `<i class='fa fa-angle-right'></i>`]">
            <div v-for="(img, index) in images" :key="index">
                <img :src="img.file_url" :alt="img.name">
            </div>
        </carousel>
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
                rateRibbon: "/images/rate-ribbon.png",
                images: [],
                countryList: [],
            };
        },
        mounted() {
            this.fetchCountry();
            this.fetchBannerImage();
        },
        methods: {
            fetchBannerImage() {
                axios.get(`/api/top/banner`)
                    .then(response => {
                        this.images = response.data
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    });
            },
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .banner {
            position: relative;

            .signup-btn {
                cursor: pointer;
                position: absolute;
                border: 2px solid white;
                padding: 1%;
                text-align: center;
                font-size: 20px;
                font-weight: bold;
                color: white;
                width: 24%;
                z-index: 9;
                left: 38%;
                top: 42%;
            }

            .signup-btn:hover {
                background-color: white;
                color: #282483;
            }

            .rate-scroll {
                position: relative;
                border-top: 1px solid #d1d1d1;
                background: white;
                z-index: 9;
                width: 100%;
                padding: 0 8% 0 13%;
                /*height: 8%;*/
                height: 70px;

                .jpy-rate {
                    display: flex;

                    .citems {
                        border-right: 1px solid #696969;
                        padding: 0 1.15%;
                        line-height: 100%;

                        &:first-child {
                            padding-left: 0;
                        }

                        &:last-child {
                            padding-right: 0;
                        }

                        div {
                            min-width: max-content;
                            display: flex;
                            align-items: center;

                            img {
                                width: 18%;
                                max-height: 29px;
                                margin-right: 5%;
                            }
                        }
                    }

                    .citems:last-child {
                        border-right: none;
                    }
                }

                @keyframes tickerh {
                    0% {
                        transform: translate3d(100%, 0, 0);
                    }
                    100% {
                        transform: translate3d(-100%, 0, 0);
                    }
                }

                .jpy-rate {
                    animation: tickerh linear 25s infinite;
                }

                .jpy-rate:hover {
                    animation-play-state: paused;
                }
            }

            .title-ribbon {
                position: absolute;
                z-index: 10;
                width: 90px;
                margin: -70px 8% 0;

                img {
                    width: 100%;
                }
            }

            img {
                width: 100%;
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .banner {
                .rate-scroll {
                    height: fit-content;
                    padding: 10px;
                }

                .signup-btn {
                    display: none;
                }

                .title-ribbon {
                    margin: -40px 0 0;

                    img {
                        width: 50%;
                    }
                }
            }
        }
    }
</style>
