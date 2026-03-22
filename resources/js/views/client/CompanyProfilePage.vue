<template>
    <div>
        <div class="body p-0">
            <div class="banner">
                <div class="overlay text-uppercase">
                    {{ cLang.company_profile }}
                </div>
            </div>
            <div class="aboutus w-80 d-flex mx-auto flex-column mb-4 pl-5">
                <div class="d-flex justify-content-start w-100 flex-column">
                    <div class="title">{{cLang.company_name}}</div>
                    <div class="details">{{cLang.jp_remit_fin_co_ltd}}</div>

                    <div class="title">{{cLang.establishment}}</div>
                    <div class="details">{{cLang.est_date}}</div>

                    <div class="title">{{cLang.reg_address}}</div>
                    <div class="details">{{cLang.reg_address_content}}
                    </div>

                    <div class="title">{{cLang.president}}</div>
                    <div class="details">{{cLang.president_name}}</div>

                    <div class="title">{{cLang.share_cap}}</div>
                    <div class="details">{{cLang.share_cap_content}}</div>

                    <div class="title">{{cLang.business}}</div>
                    <div class="details">{{cLang.business_content}}</div>

                    <div class="title">{{cLang.no_employee}}</div>
                    <div class="details">{{cLang.no_employee_content}}</div>

                    <div class="title">{{cLang.domestic_office}}</div>
                    <div class="details">{{cLang.domestic_office_content}}</div>

                    <div class="title">{{cLang.overseas_office}}</div>
                    <div class="details">{{cLang.overseas_office_content}}</div>

                    <div class="title">{{cLang.rel_bank}}</div>
                    <div class="details">{{cLang.rel_bank_content}}</div>

                    <div class="title">{{cLang.licen_reg}}</div>
                    <div class="details">{{cLang.licen_reg_content_l1}}<br/>
                        {{cLang.licen_reg_content_l2}}
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "CompanyProfilePage",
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
