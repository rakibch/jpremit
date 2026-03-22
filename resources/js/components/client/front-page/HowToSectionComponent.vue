<template>
    <div class="howto-section d-flex w-75 flex-column mx-auto">
        <div class="title text-center my-5">{{ cLang.how_to_send_money_jrf_wallet }}</div>
        <div class="main-box">
            <div class="row">
                <div class="col-12 col-sm-6 col-lg-5 mb-4 mb-lg-0">
                    <div class="left-box d-flex flex-column">
                        <div class="points d-flex align-items-start">
                            <button id="b1">1</button>
                            <div class="details mx-2">
                                <div class="title" id="t1">
                                    {{ cLang.jrf_wallet_mobile_application }}
                                </div>
                                <div class="caption">
                                    - {{ cLang.jrf_wallet_mobile_application_details }}
                                </div>
                            </div>
                        </div>
                        <div class="points d-flex align-items-start">
                            <button id="b2">2</button>
                            <div class="details mx-2">
                                <div class="title" id="t2">{{ cLang.add_beneficiary }}</div>
                                <div class="caption">
                                    - {{ cLang.add_beneficiary_details }}
                                </div>
                            </div>
                        </div>
                        <div class="points d-flex align-items-start">
                            <button id="b3">3</button>
                            <div class="details mx-2">
                                <div class="title" id="t3">{{ cLang.create_transaction }}</div>
                                <div class="caption">
                                    - {{ cLang.create_transaction_details }}
                                </div>
                            </div>
                        </div>
                        <div class="points d-flex align-items-start">
                            <button id="b4">4</button>
                            <div class="details mx-2">
                                <div class="title" id="t4">{{ cLang.trace_transaction }}</div>
                                <div class="caption">
                                    - {{ cLang.trace_transaction_details }}
                                </div>
                            </div>
                        </div>
                        <div class="dot-line"></div>
                    </div>
                </div>
                <div class="col-12 col-sm-6 col-lg-7">
                    <div class="right-box">
                        <img :src="howWorks01" class="" id="img01" alt="">
                        <img :src="howWorks02" class="d-none" id="img02" alt="">
                        <img :src="howWorks03" class="d-none" id="img03" alt="">
                        <img :src="howWorks04" class="d-none" id="img04" alt="">
                    </div>
                </div>
                <div class="col-md-6 mb-3">
                    <div class="dual-btn">
                        <div class="row ">
                            <div class="col-12 col-lg-5 mb-2 mb-lg-0">
                                <div class="register d-flex align-items-center justify-content-center text-nowrap py-2"
                                     @click="signupLink">
                                    {{ cLang.register_now }}
                                </div>
                            </div>
                            <div class="col-12 col-lg-6">
                                <div class="howworks d-flex align-items-center justify-content-center text-nowrap py-2"
                                     @click="howWorks">
                                    {{ cLang.watch_how_it_works }}
                                    <img :src="howWorksArrow" alt="">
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
        data() {
            return {
                howWorksArrow: "/images/how-works-arrow.png",
                howWorks01: "/images/howWorks01.png",
                howWorks02: "/images/howWorks02.png",
                howWorks03: "/images/howWorks03.png",
                howWorks04: "/images/howWorks04.png",
            };
        },
        mounted() {
            this.hoverContentChange();
        },
        methods: {
            howWorks() {
                if (this.activeLang === 'tv') {
                    window.open('https://youtu.be/fUIP4E6YZh8')
                } else {
                    window.open('https://youtu.be/5agcMCHlJew')
                }
            },
            hoverContentChange() {
                $("#b1").hover(function () {
                    $("#b1").css("background-color", "#7A0012");
                    $("#b1").css("color", "white");
                    $("#t1").css("color", "#7A0012");
                }, function () {
                    $("#b1").css("background-color", "white");
                    $("#b1").css("color", "black");
                    $("#t1").css("color", "black");
                });

                $("#b2").hover(function () {
                    $("#img01").addClass("d-none");
                    $("#img02").removeClass("d-none");
                    $("#b2").css("background-color", "#7A0012");
                    $("#b2").css("color", "white");
                    $("#t2").css("color", "#7A0012");
                }, function () {
                    $("#img01").removeClass("d-none");
                    $("#img02").addClass("d-none");
                    $("#b2").css("background-color", "white");
                    $("#b2").css("color", "black");
                    $("#t2").css("color", "black");
                });

                $("#b3").hover(function () {
                    $("#img01").addClass("d-none");
                    $("#img03").removeClass("d-none");
                    $("#b3").css("background-color", "#7A0012");
                    $("#b3").css("color", "white");
                    $("#t3").css("color", "#7A0012");
                }, function () {
                    $("#img01").removeClass("d-none");
                    $("#img03").addClass("d-none");
                    $("#b3").css("background-color", "white");
                    $("#b3").css("color", "black");
                    $("#t3").css("color", "black");
                });

                $("#b4").hover(function () {
                    $("#img01").addClass("d-none");
                    $("#img04").removeClass("d-none");
                    $("#b4").css("background-color", "#7A0012");
                    $("#b4").css("color", "white");
                    $("#t4").css("color", "#7A0012");
                }, function () {
                    $("#img01").removeClass("d-none");
                    $("#img04").addClass("d-none");
                    $("#b4").css("background-color", "white");
                    $("#b4").css("color", "black");
                    $("#t4").css("color", "black");
                });
            }
        }
    };
</script>

<style lang="scss" scoped>
    .body {
        .howto-section {
            .title {
                font-size: 32px;
            }

            .main-box {
                .left-box {
                    position: relative;

                    .dot-line {
                        position: absolute;
                        left: -45%;
                        top: 35%;
                        border-top: 1px dashed #AB0031;
                        transform: rotate(90deg);
                        width: 95%;
                    }

                    .points {
                        margin-bottom: 8%;

                        button#b2:hover img#img02 {
                            display: block;
                        }

                        button {
                            z-index: 1;
                            border-radius: 50%;
                            border: none;
                            background-color: white;
                            min-width: 25px;
                            height: 25px;
                            font-weight: bold;
                            margin-top: 0.2%;
                            box-shadow: 0 0 2px 2px lightgrey;
                        }

                        .details {
                            text-align: left;

                            .title {
                                font-size: 21px;
                                margin-bottom: 7px !important;
                            }

                            .caption {
                                font-size: 17px;
                                color: #696969;
                                margin-left: 15px;
                            }
                        }
                    }
                }

                .right-box {
                    position: relative;
                    padding-right: 10%;

                    #img01, #img02, #img03, #img04 {
                        margin-top: -25px;
                        float: right;
                        clear: both;
                    }

                    img {
                        // width: 80%;
                    }
                }

                .dual-btn {
                    font-size: 14px;

                    .register {
                        color: white;
                        cursor: pointer;
                        background-color: #7A0012;
                        min-height: 42px;
                    }

                    .howworks {
                        color: #7A0012;
                        cursor: pointer;
                        border: 1px solid #7A0012;
                        min-height: 42px;

                        img {
                            margin-left: 6%;
                        }
                    }
                }
            }
        }
    }

    /* Small devices (phones, 600px and down) */
    @media only screen and (max-width: 600px) {
        .body {
            .howto-section {
                .title {
                    font-size: 26px;
                }

                .main-box {
                    .left-box {
                        position: relative;

                        .dual-btn {
                            display: none !important;
                            font-size: 11px;
                        }

                        .points {
                            button {
                            }

                            .details {
                                .title {
                                    font-size: 14px;
                                }

                                .caption {
                                    font-size: 12px;
                                    display: none !important;
                                }
                            }
                        }

                        .dot-line {
                            left: -80%;
                            top: 110%;
                            width: 167%;
                        }
                    }

                    .right-box {
                        #img01, #img02, #img03, #img04 {
                            margin-top: 0;
                            margin-bottom: 50px;
                        }
                    }
                }
            }
        }
    }
</style>
