<template>
    <div class="whychoose">
        <!-- Add logos here -->
        <div class="container-fluid mt-3 mb-2">
            <div class="row justify-content-center">
                <!-- Title section -->
                <div class="col-12 col-md-3 col-lg-2 explore-products d-none d-md-block">
                    <div class="title d-flex justify-content-center my-4 explore-products">
                        {{ cLang.explore_our_products}}
                    </div>
                </div>
                <!-- Logos section -->
                <div v-for="(logo, index) in logos" :key="index" class="col-12 col-md-3 col-lg-2 text-center">
                    <a :href="logo.link" target="_blank"><img :src="logo.src" class="logo" alt=""></a>
                </div>
            </div>
        </div>
        <div class="title d-flex justify-content-center my-4">
            {{ cLang.why_choose_jrf }}
        </div>
        <div class="points w-75 mx-auto d-flex justify-content-between">
            <div class="top-row d-flex flex-column">
                <div class="left d-flex align-items-center">
                    <img :src="highExchange" class="mx-3" alt=""/>
                    {{ cLang.high_exchange_rate }}
                </div>
                <div class="left d-flex align-items-center my-3">
                    <img :src="fastRel" class="mx-3" alt=""/>
                    {{ cLang.fast_reliable_payment }}
                </div>
            </div>
            <div class="bottom-row d-flex flex-column">
                <div class="right d-flex align-items-center">
                    <img :src="affordableFee" class="mx-3" alt=""/>
                    {{ cLang.affordable_fee }}
                </div>
                <div class="right d-flex align-items-center my-3">
                    <img :src="fiveStar" class="mx-3" alt=""/>
                    {{ cLang.fivestar_customer_service }}
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        data() {
            return {
                highExchange: "/images/highexchangerate.png",
                affordableFee: "/images/affordablefee.png",
                fastRel: "/images/fastrel.png",
                fiveStar: "/images/5star.png",
                jrfUmartLogo: "/images/JRF-Umart.png",
                jrfPayLogo: "/images/JRF-Pay.png",
                jrfSmartJobLogo: "/images/JRF-SmartJob.png",
                logos: [
                    { src: '/images/JRF-Umart.png', link: 'https://www.jrfumart.com/' },
                    { src: '/images/JRF-Pay.png', link: 'https://jrfpay.jp/' },
                    { src: '/images/JRF-SmartJob.png', link: 'https://jrfsmartjob.com/' },
                    // Add more logo objects as needed
                ],
            };
        },
    };
</script>
<style lang="scss" scoped>
    .body {
        .whychoose {
            padding: 10px 0;
            border-bottom: 2px solid #d4d4d4;

            .title {
                font-size: 32px !important;
            }

            .points {
                font-size: 22px;
            }

            .logo-container {
                margin-bottom: 20px;
                .logo {
                    width: 100%; /* Adjust the size as needed */
                    height: auto;
                    margin: 0 10px; /* Adjust the spacing between logos */
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .whychoose {
                box-shadow: 0 5px 11px 0 #d4d4d4;

                img {
                    width: 4rem;
                }

                .title {
                    font-size: 22px !important;
                }

                .points {
                    width: 90% !important;
                    font-size: 14px;
                }
                .logo-container {
                    margin-bottom: 20px;
                    .logo {
                        width: 100%; /* Adjust the size as needed */
                        height: auto;
                        margin: 0 10px; /* Adjust the spacing between logos */
                    }
                }
                .explore-products {
                    display: none; /* Hide the title section on small screens */
                }

            }
        }
    }
</style>
