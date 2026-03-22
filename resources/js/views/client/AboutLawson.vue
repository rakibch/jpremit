<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    <img :src="bannerImg" class="img-thumbnail img-fluid" alt="">
                </div>
            </div>
            <div class="aboutus w-80 d-flex mx-auto flex-column mb-4">
                <div class="my-4 title text-center"></div>
                <div class="w-100 text-center">
                    <div class="row">
                        <div class="col-md-12">
                            <img :src="lawsonHeaderImg" alt="">
                        </div>
                    </div>
                </div>
                <div class="w-100 lawsonFirstPara">
                    <div class="row">
                        <div class="col-md-12">
                            <p>{{cLang.jrf_is_a_leading}}<br><br>
                                {{cLang.jrf_was_established_in_2011}}
                            </p>
                        </div>
                    </div>
                </div>

                <div class="w-100 text-center">
                    <div class="row">
                        <div class="col-md-12">
                            <img :src="lawsonBankAtm" alt="">
                        </div>
                        `
                    </div>
                </div>

                <div class="w-100 text-center">
                    <div class="row">
                        <div class="col-md-6">
                            <p class="deposit-and-widthdraw">{{cLang.deposit_fee}}</p>
                            <hr>
                            <div class="rectangle-box">
                                <div class="d-flex" style="margin-top: 19px;">
                                    <div class="p-2 euro-sign">¥1000 ~ 50,000</div>
                                    <div class="ml-auto p-2 euro-sign-bold">¥280</div>
                                </div>
                                <hr>
                                <div class="d-flex" style="margin-top: 19px;">
                                    <div class="p-2 euro-sign">¥51,000 ~ 500,000</div>
                                    <div class="ml-auto p-2 euro-sign-bold">¥300</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <p class="deposit-and-widthdraw">{{cLang.withdrawal_fee}}</p>
                            <hr>
                            <div class="rectangle-box">
                                <div class="d-flex" style="margin-top: 19px;">
                                    <div class="p-2 euro-sign">¥1000 ~ 50,000</div>
                                    <div class="ml-auto p-2 euro-sign-bold">¥280</div>
                                </div>
                                <hr>
                                <div class="d-flex" style="margin-top: 19px;">
                                    <div class="p-2 euro-sign">¥51,000 ~ 200,000</div>
                                    <div class="ml-auto p-2 euro-sign-bold">¥300</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="w-100">
                    <div class="row">
                        <div class="col-md-12">
                            <p class="operation-hour">{{cLang.operation_hour}}</p>
                            <hr>
                            <p class="op-hour-text">{{cLang.accessible_24_hours}}</p>
                        </div>
                    </div>
                </div>

                <div class="w-100">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="faq-drawer">
                                <input class="faq-drawer__trigger" id="faq-drawer" type="radio" name="same_name"/><label
                                class="faq-drawer__title lawson-bank-atm-deposit" for="faq-drawer">{{cLang.lawson_bank_atms_deposit_menual}}</label>
                                <div class="faq-drawer__content-wrapper">
                                    <div class="faq-drawer__content">
                                        <div class="row circle-container-margin">
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">1</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.opening_screen_and_language_selection}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="openingScreenLanguageImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">2</div>
                                                    <div class="circle-side-text">{{cLang.press_next}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="pressNextImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">3</div>
                                                    <div class="circle-side-text">{{cLang.insert_card}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="insertCardImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">4</div>
                                                    <div class="circle-side-text">{{cLang.selection_of_deposit}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="selectionOfDepositImg">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row circle-container-margin">
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">5</div>
                                                    <div class="circle-side-text">{{cLang.deposit}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="depositImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">6</div>
                                                    <div class="circle-side-text">{{cLang.cash_being_counted}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="cashBeingCountedImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">7</div>
                                                    <div class="circle-side-text">{{cLang.deposit_amount_to_confirm}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="depositAmounttoConfirmImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">8</div>
                                                    <div class="circle-side-text">{{cLang.processing}}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="processingImg">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row circle-container-margin">
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">9</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.final_confirmation_of_deposit_amount}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="finalConfirmationofDepositAmountImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">10</div>
                                                    <div class="circle-side-text">{{cLang.processing}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="processingTwoImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">11</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.card_and_statement_return_image_screen}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="cardandStatementReturnImgScreen">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">12</div>
                                                    <div class="circle-side-text">{{cLang.end_of_atm_operation}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="endOfATMOperationImg">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row boxSection">
                                            <div class="col">
                                                <p class="boxSection-text">{{cLang.deposit_by_remit_black}}</p>
                                                <div class="boxSection-with-border">
                                                    <div class="boxSection-with-border-text">
                                                        Dear (Mr.) or (Ms.) XXXXXX
                                                        <br><br>
                                                        Thank you very much for using Japan Remit Finance.
                                                        It is our great pleasure that your deposit of JPYXXXX (pre-ATM
                                                        charge deducted) has been successfully confirmed with the last 6
                                                        digits of your JRF Black card (XXXXXX) at the ATM.
                                                        <br><br>
                                                        Kind regards,<br>
                                                        Japan Remit Finance Co. Ltd.
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col">
                                                <p class="boxSection-text">
                                                    {{cLang.atom_will_send_without_amount_of_deposit}}</p><span
                                                class="gap"><br></span>
                                                <div class="boxSection-with-border">
                                                    <img :src="atmWillSend" class="" alt="">
                                                </div>
                                            </div>
                                            <div class="col">
                                                <p class="boxSection-text">{{cLang.red_card_and_eco}}</p><span
                                                class="gap"><br></span>
                                                <div class="boxSection-with-border">
                                                    <div class="boxSection-with-border-text">
                                                        <p>Your deposit of JPYXXXX (pre-ATM charge deducted) has been
                                                            successfully confirmed with the last 6 digits of your JRF
                                                            card (XXXXXX) at the ATM.</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="faq-drawer">
                                <input class="faq-drawer__trigger" id="faq-drawer-2" type="radio"
                                       name="same_name"/><label class="faq-drawer__title lawson-bank-atm-deposit"
                                                                for="faq-drawer-2">{{cLang.lawson_bank_atms_withdrawal_manual}}</label>
                                <div class="faq-drawer__content-wrapper">
                                    <div class="faq-drawer__content">
                                        <div class="row circle-container-margin">
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">1</div>
                                                    <div class="circle-side-text"> {{
                                                        cLang.opening_screen_and_language_selection }}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="openingScreenLanguageImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">2</div>
                                                    <div class="circle-side-text">{{cLang.processing}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="pressNextImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">3</div>
                                                    <div class="circle-side-text">{{cLang.insert_card}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="insertCardImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">4</div>
                                                    <div class="circle-side-text">{{cLang.selection_of_withdrawal}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="selectionOfDepositImg">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row circle-container-margin">

                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">5</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.withdrawal_to_enter_4_digit_pin}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="withDrawaltoEnter4DigitPINImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">6</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.withdrawal_amount_to_entered}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="withDrawalAmounttobeEnteredImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">7</div>
                                                    <div class="circle-side-text">
                                                        {{cLang.withdrawal_amount_to_confirm}}
                                                    </div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="withDrawalAmountToConfirmImg">
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="circle-container">
                                                    <div class="circle">8</div>
                                                    <div class="circle-side-text">{{cLang.processing}}</div>
                                                </div>
                                                <div class="lawson-bank-atm-deposit-img">
                                                    <img :src="processingImg">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row circle-container-margin">
                                            <div class="d-flex justify-content-center">
                                                <div class="col-md-3">
                                                    <div class="circle-container">
                                                        <div class="circle">9</div>
                                                        <div class="circle-side-text">
                                                            {{cLang.card_and_statement_return_image_screen}}
                                                        </div>
                                                    </div>
                                                    <div class="lawson-bank-atm-deposit-img">
                                                        <img :src="cardandStatementReturnImageScreenImg">
                                                    </div>
                                                </div>
                                                <div class="col-md-3">
                                                    <div class="circle-container">
                                                        <div class="circle">10</div>
                                                        <div class="circle-side-text">
                                                            {{cLang.receipt_of_cash_image_screen}}
                                                        </div>
                                                    </div>
                                                    <div class="lawson-bank-atm-deposit-img">
                                                        <img :src="receiptOfCashImageScreenImg">
                                                    </div>
                                                </div>
                                                <div class="col-md-3">
                                                    <div class="circle-container">
                                                        <div class="circle">11</div>
                                                        <div class="circle-side-text">{{cLang.end_of_atm_operation}}
                                                        </div>
                                                    </div>
                                                    <div class="lawson-bank-atm-deposit-img">
                                                        <img :src="endOfATMOperationImg">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="d-flex justify-content-center">
                                        <div class="row boxSection">
                                            <div class="col">
                                                <p class="boxSection-text">
                                                    {{cLang.atom_will_send_with_amount_of_withdrawal}}</p>
                                                <div class="boxSection-with-border">
                                                    <img :src="atmWillSend2" class="" alt="">
                                                </div>
                                            </div>
                                            <div class="col">
                                                <p class="boxSection-text">{{cLang.eco_card_withdrawal}}<br>
                                                    {{cLang.notification_will_be_sent}}</p>
                                                <div class="boxSection-with-border">
                                                    <div class="boxSection-with-border-text">
                                                        <p>Your withdrawal of JPYXXXX (pre-ATM charge deducted) has been
                                                            successfully confirmed with the last 6 digits of your JRF
                                                            card (XXXXXX) at the ATM</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="faq-drawer">
                                <input class="faq-drawer__trigger" id="faq-drawer-3" type="radio"
                                       name="same_name"/><label class="faq-drawer__title lawson-bank-atm-deposit"
                                                                for="faq-drawer-3">{{cLang.qanda}}</label>
                                    <div class="faq-drawer__content-wrapper">
                                        <div class="faq-drawer__content">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <p class="q1-text">{{cLang.q1_question}}</p>
                                                    <p class="q1-text-answer">{{cLang.q1_answer}}</p>
                                                    <p class="q1-text-answer">{{cLang.external_link_lawson}}<br>
                                                        {{cLang.find_lawson_bank_atm_1}} <span class="external-link"><a target="_blank" href="https://map.lawsonbank.jp/p/lbankatm/">https://map.lawsonbank.jp/p/lbankatm/</a></span> <br>
                                                        {{cLang.and_yucho_bank_atm}} <span class="external-link"><a target="_blank" href="https://map.japanpost.jp/p/search/">https://map.japanpost.jp/p/search/</a></span></p>
                                                </div>
                                            </div>
                                            <div class="row q1-text-answer">
                                                <div class="col-md-4">
                                                    <img :src="qnaFirstImg">
                                                </div>
                                                <div class="col-md-4 second-img-height">
                                                    <img :src="qnaSecondImg">
                                                </div>
                                                <div class="col-md-4">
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
        name: "AboutUsPage",
        data() {
            return {
                albums: [],
                images: [],
                pictures: [],
                imgModal: false,
                introVideo: {},
                fullViewImage: null,
                expandRed: "/images/expand_red.png",
                cusCentricity: "/images/customercentricity.png",
                innovation: "/images/innovation.png",
                integrity: "/images/integrity.png",
                collaboration: "/images/collaboration.png",
                presidentImg: "/images/President.jpg",
                prevIcon: "/images/previous.png",
                nextIcon: "/images/next.png",
                act01: "/images/act01.png",
                act02: "/images/act02.png",
                act03: "/images/act03.png",
                act04: "/images/act04.png",
                act05: "/images/act05.png",
                act06: "/images/act06.png",
                act07: "/images/act07.JPG",
                act08: "/images/act08.JPG",
                act09: "/images/act09.JPG",
                act10: "/images/act10.JPG",
                act11: "/images/act11.JPG",
                albumPicFixed: "/images/albumPicFixed.png",
                bannerImg: "/images/lawson-banner.png",
                jrfLawsonImg: "/images/jrf-lawson.png",
                lawsonCrossImg: "/images/cross.png",
                lawsonBankImg: "/images/lawson-bank.png",
                lawsonHeaderImg: "/images/lawson-header-img.png",
                lawsonBankAtm: "/images/lawson-bank-atm.png",
                atmImg: "/images/atm-image-1.png",
                atmImgNext: "/images/atm-image-3.png",
                atmWillSend: "/images/atm-will-send.png",
                openingScreenLanguageImg: "/images/atm-images/opening-screen-language-selection.jpg",
                pressNextImg: "/images/atm-images/press-next.png",
                insertCardImg: "/images/atm-images/insert-card.jpg",
                selectionOfDepositImg: "/images/atm-images/selection-of-deposit.jpg",
                depositImg: "/images/atm-images/deposit.png",
                cashBeingCountedImg: "/images/atm-images/cash-being-counted.png",
                depositAmounttoConfirmImg: "/images/atm-images/deposit-amount-to-confirm.png",
                processingImg: "/images/atm-images/processing.png",
                finalConfirmationofDepositAmountImg: "/images/atm-images/final-confirmation-of-deposit-amount.png",
                processingTwoImg: "/images/atm-images/processing-two.png",
                cardandStatementReturnImgScreen: "/images/atm-images/card-and-statement-return-image-screen.jpg",
                endOfATMOperationImg: "/images/atm-images/end-of-atm-operation.png",
                withDrawaltoEnter4DigitPINImg: "/images/atm-images/withdrawal-to-enter-4-digit-pin.jpg",
                withDrawalAmounttobeEnteredImg: "/images/atm-images/withdrawal-amount-to-be-entered.png",
                withDrawalAmountToConfirmImg: "/images/atm-images/withdrawal-amount-to-confirm.png",
                cardandStatementReturnImageScreenImg: "/images/atm-images/card-and-statement-return-image-screen.jpg",
                receiptOfCashImageScreenImg: "/images/atm-images/receipt-of-cash-image-screen.jpg",
                atmWillSend2: "/images/statement-with-the-amount-of-widthdrawal.png",
                qnaFirstImg: "/images/atm-images/qna-first.png",
                qnaSecondImg: "/images/atm-images/qna-second.png",
            };
        },
    };
</script>

<style lang="scss" scoped>
    /*********************************************Accordion Css Start*****************************************************/
    .faq-drawer {
        margin-bottom: 30px;
    }

    .faq-drawer__content-wrapper {
        font-size: 1.25em;
        line-height: 1.4em;
        max-height: 0px;
        overflow: hidden;
        transition: 0.25s ease-in-out;
    }

    .faq-drawer__title {
        margin-top: 1rem;
        margin-bottom: 1rem;
        border: 0;
        border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        cursor: pointer;
        display: block;
        font-size: 1.25em;
        font-weight: 700;
        padding-bottom: 15px;
        position: relative;
        margin-bottom: 0;
        transition: all 0.25s ease-out;
    }

    .faq-drawer__title::after {
        border-style: solid;
        border-width: 1px 1px 0 0;
        content: " ";
        display: inline-block;
        float: right;
        height: 10px;
        left: 2px;
        position: relative;
        right: 20px;
        top: 2px;
        transform: rotate(135deg);
        transition: 0.35s ease-in-out;
        vertical-align: top;
        width: 10px;
    }

    /* OPTIONAL HOVER STATE */
    .faq-drawer__title:hover {
        color: #4E4B52;
    }

    .faq-drawer__trigger:checked
    + .faq-drawer__title
    + .faq-drawer__content-wrapper {
        max-height: none;
    }

    .faq-drawer__trigger:checked + .faq-drawer__title::after {
        transform: rotate(-45deg);
        transition: 0.25s ease-in-out;
    }

    input[type="radio"] {
        display: none;
    }

    @media only screen and (max-width: 600px) {
        .container {
            padding: 80px;
        }
    }

    /**********************************************Accordion Css End******************************************************/
    .circle-container-margin {
        padding-top: 15px;
    }

    .lawson-bank-atm-deposit-img {
        padding-top: 10px;
        padding-bottom: 10px;
    }

    .circle-side-text {
        font-family: lato;
        font-size: 15px;
        font-weight: 600;
        letter-spacing: normal;
        padding-left: 4px;
    }

    .circle-container {
        display: flex;
        align-items: center;
    }

    .circle {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background-color: #FFB5B8;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 25px;
        color: black;
        font-family: lato;
        font-weight: 600;
    }

    .boxSection-with-border-text {
        padding-top: 11px;
        padding-left: 8px;
        color: #696969;
        font-family: lato;
        font-size: 13px;
        font-weight: 400;
        letter-spacing: normal;

    }

    .boxSection-with-border {
        margin-top: 8px;
        width: 340px;
        height: 262px;
        border: 1px solid rgba(0, 0, 0, 0.25);
        background-color: #ffffff;
    }

    .boxSection-text {
        font-family: lato;
        color: #cb0007;;
        font-size: 13px;
        font-weight: 400;
        letter-spacing: normal;
    }

    .boxSection {
        margin-top: 26px;
    }

    .atmImg {
        width: 100%;
    }

    .qna-header{
        font-family: lato;
        color: #cb0007;
        font-size: 21px;
        font-weight: 700;
        letter-spacing: normal;
    }

    .q1-text{
        color: #696969;
        font-weight: 700;
        font-size: 20px;
        text-align: left;
        font-family: lato;
        line-height: 28px;
        font-style: normal;
        letter-spacing: normal;
        margin-top: 14px;
    }
    .q1-text-answer{
        font-family: lato;
        color: #696969;
        font-size: 20px;
        font-weight: 300;
        letter-spacing: normal;
        margin-top: 14px;
    }

    .external-link{
        color: #D3E1EE;
    }

    .lawson-bank-atm-deposit {
        margin-top: 45px;
        font-family: lato;
        color: #cb0007;
        font-size: 21px;
        font-weight: 700;
        letter-spacing: normal;
    }

    .op-hour-text {
        font-family: lato;
        color: #696969;
        font-size: 20px;
        font-weight: 300;
        letter-spacing: normal;
        //padding-top: 15px;
    }

    .operation-hour {
        margin-top: 26px;
        font-family: lato;
        color: #696969;
        font-size: 21px;
        font-weight: 700;
        letter-spacing: normal;
    }

    .euro-sign {
        font-family: lato;
        color: #696969;
        font-size: 21px;
        font-weight: 300;
        letter-spacing: normal;
        margin-left: 5px;
    }

    .euro-sign-bold {
        font-family: lato;
        color: #696969;
        font-size: 21px;
        font-weight: 700;
        letter-spacing: normal;
        margin-right: 5px;

    }

    .rectangle-box {
        width: 100%;
        height: 162px;
        border: 1px solid #d1d1d1;
        background-color: #f1f1f1;
    }

    .rectangle-box p {
        margin: 0;
        font-size: 20px;
        font-weight: bold;
        text-align: center;
    }

    .deposit-and-widthdraw {
        color: #696969;
        font-weight: 700;
        font-size: 20px;
        text-align: left;
        font-family: lato;
        line-height: 28px;
        font-style: normal;
        letter-spacing: normal;
    }

    .lawsonFirstPara {
        margin-top: 54px;
        color: #696969;
        font-weight: 400;
        font-size: 18px;
        text-align: left;
        font-family: lato;
        line-height: 28px;
        font-style: normal;
        letter-spacing: normal;
    }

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
                text-transform: uppercase;
            }
        }

        .aboutus {
            .title {
                font-size: 32px;
            }

            img {
                height: fit-content;
            }

            .message {
                background-color: white;

                .name {
                    font-size: 25px;
                }

                .desig {
                    font-size: 18px;
                    font-weight: bold;
                    line-height: 24px;
                }

                .content {
                    font-size: 18px;
                    color: #696969;
                }
            }
        }

        .whychoose {
            .title {
                font-size: 32px;

                @media (max-width: 600px) {
                    font-size: 24px;
                }
            }

            .points {
                font-size: 22px;

                span {
                    font-size: 16px;
                    color: #696969;
                    margin-top: -2%;
                    line-height: 24px;
                }
            }
        }

        .promo {
            img {
                width: 100%;
            }
        }

        .vpartner {
            .title {
                font-size: 32px;
            }

            .partner-logo {
                ul {
                    list-style-type: none;
                    padding-left: -40px;
                    column-count: 6;
                    column-gap: 0;

                    @media (max-width: 600px) {
                        column-count: 3;
                    }

                    li {
                        padding: 4% 0;
                        width: 80%;
                        text-align: center;

                        @media (max-width: 600px) {
                            width: 90%;
                        }
                    }
                }
            }
        }

        .activity {
            position: relative;

            .albumbtn {
                font-weight: 600;
                font-size: 17px;

                .all {
                    color: white;
                    background-color: #7A0012;
                    margin-right: 4%;
                    width: 88px;
                }

                .selection {
                    color: #7A0012;
                    border: 2px solid #7A0012;
                    background-color: white;
                    min-width: 164px;

                    @media (max-width: 600px) {
                        width: 100%;
                    }
                }

                .selection:focus {
                    outline: none;
                }
            }

            .title {
                font-size: 32px;

                @media (max-width: 600px) {
                    font-size: 24px;
                }
            }

            .pictures {
                img {
                    width: 100%;
                }

                ul {
                    list-style-type: none;
                    column-count: 3;
                    column-gap: 2%;

                    li {
                        padding: 4% 0;

                        img {
                            //width: fit-content;
                            height: 100%;
                        }
                    }
                }
            }

            .prevnext {
                button {
                    min-width: 48px;
                    height: 48px;
                    background-color: white;
                }

                .prev {
                    border: 1px solid #7A0012;
                    margin-right: 5%;
                }

                .next {
                    border: 1px solid #7A0012;
                }
            }
        }
    }

    .img-modal {
        .modal-mask {
            .modal-wrapper {
                .modal-container {
                    width: fit-content;
                    background-color: #0000ffff;

                    .modal-body {
                        img {
                            height: 95vh;
                            width: auto;
                        }
                    }
                }
            }
        }
    }

    @media only screen and (max-width: 767px) {
        .second-img-height{
            padding-top: 10px;
        }
        .gap {
            display: none !important;
        }
        .deposit-and-widthdraw {
            margin-top: 12px;
        }
        .boxSection-text {
            padding-top: 10px;
        }
        .circle-container-margin {
            margin-top: 0px;
        }
        .aboutus {
            img {
                height: initial !important;
            }
        }
        .d-flex.justify-content-center {
            display: grid !important;
            justify-content: end !important;
        }
        .boxSection-with-border {
            width: 300px;
            height: 290px;
            font-size: 12px;
        }
    }

    @media screen and (min-width: 768px) and (max-width: 1024px) {
        .circle-side-text {
            font-size: 9px;
        }
        .circle {
            font-size: 20px;
            height: 35px;
            width: 35px;
        }

    }

</style>
