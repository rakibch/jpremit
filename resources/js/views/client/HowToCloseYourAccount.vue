<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
<!--                    {{ cLang.jrf_gallery }}-->
                    How to Close Your Account
                </div>
            </div>
            <div class="aboutus w-80 d-flex mx-auto flex-column mb-4 pl-5">
                <div class="d-flex justify-content-start w-100 flex-column">
                    <div class="title">Hello from Japan Remit Finance!<br>
                        JRF is committed to ensuring your comfort and security regarding your personal data.
                        Here’s the scoop on how we handle the goodbye process for your data:
                    </div>
                    <div class="title pt-3">How to Close Your JRF - Japan Remit Finance Account</div>
                    <p class="details pt-3">To initiate the closure of your JRF account, please get in touch with our JRF Cares Customer Support or through JRF Official channels.</p>

                    <div class="d-flex align-items-center pt-2">
                        <div class="title">Contact details: </div>
                        <a :href="null" class="pl-1">03-5860-1588</a>
                    </div>
                    <div class="d-flex align-items-center pt-2">
                        <div class="title">Email: </div>
                        <a :href="null" class="pl-1">info@jpremit.com</a>
                    </div>
<!--                    <div class="d-flex align-items-center pt-2" style="margin-bottom: 2.5%;">-->
<!--                        <div class="title">Mobile application:</div>-->
<!--                        <a :href="null" class="pl-1">JRF Wallet</a>-->
<!--                    </div>-->
                    <div class="details pt-3">Upon your request for account closure, your access to the JRF mobile application will be disabled, and you will not be able to perform any further transactions. In compliance with financial regulations, we are required to retain certain information related to financial transactions for a period of seven years after account closure.</div>
                    <div class="title pt-2">Data Deletion Policy</div>
                    <div class="details">Your Privacy Is Our Priority At JRF, we understand the importance of your privacy and are committed to maintaining the trust and confidence of our customers. You have the right to request data deletion by reaching out to JRF’s customer support.</div>
                    <div class="details pt-1">This Data Deletion Policy outlines how we handle the deletion of your personal data when you choose to close your account with us.</div>
                    <ul>
                        <li>Ensure Zero Balance: Verify that your JRF wallet has no remaining funds.</li>
                        <li>Account Closure Confirmation: Once you’ve requested account closure, you will lose access to log in to the JRF mobile application</li>
                    </ul>
                    <div class="title pt-2">Transparency and Control</div>
                    <div class="details">We also conduct regular audits of our data retention and deletion practices to ensure they meet our high standards of data protection. You have the right to know what personal data we hold about you and how it is used.</div>
                    <div class="title pt-2">We’re Here for You</div>
                    <div class="details">Contact Us If you have any questions about this policy or our data handling practices, please reach out to our JRF Cares Customer support team. We are here to assist you and ensure your experience with JRF is secure and comfortable.</div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {

    };
</script>
<style lang="scss" scoped>
    a{
        color: #c36 !important;
    }
    ul{
        list-style: disc;
        margin-left: 14px;
    }
    ul li{
      // padding-left: 10px;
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
            margin: 3% 0;

            .title {
                font: normal normal 600 20px/28px Montserrat;
            }

            .details {
                font: normal normal normal 18px/26px Montserrat;
                margin-bottom: 2.5%;
            }
        }
    }
</style>
