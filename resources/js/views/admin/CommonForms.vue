<template>
    <div>
        <title-bar :title-stack="titleStack"/>
        <hero-bar>
            Common Info
            <router-link slot="right" to="/admin" class="button">
                Dashboard
            </router-link>
        </hero-bar>
        <section class="section is-main-section">
            <jrf-global-offices-component></jrf-global-offices-component>
            <jrf-offices-component></jrf-offices-component>
            <jrf-branches-component></jrf-branches-component>
            <jrf-agents-component></jrf-agents-component>
            <jrf-documents-component></jrf-documents-component>
            <flyer-upload-component></flyer-upload-component>
            <!--<calculator-notes-component></calculator-notes-component>-->
        </section>
    </div>
</template>

<script>
    import TitleBar from '../../components/admin/common/TitleBarComponent';
    import HeroBar from '../../components/admin/common/HeroBarComponent';
    import JrfOfficesComponent from '../../components/admin/common-forms/JrfOfficesComponent';
    import JrfBranchesComponent from '../../components/admin/common-forms/JrfBranchesComponent';
    import JrfDocumentsComponent from '../../components/admin/common-forms/JrfDocumentsComponent';
    import FlyerUploadComponent from '../../components/admin/common-forms/FlyerUploadComponent';
    import CalculatorNotesComponent from '../../components/admin/common-forms/CalculatorNotesComponent';
    import JrfAgentsComponent from "../../components/admin/common-forms/JrfAgentsComponent";
    import JrfGlobalOfficesComponent from '../../components/admin/common-forms/JrfGlobalOfficesComponent';

    export default {
        name: 'CommonForms',
        components: {
            JrfAgentsComponent,
            HeroBar,
            TitleBar,
            JrfOfficesComponent,
            JrfBranchesComponent,
            JrfDocumentsComponent,
            FlyerUploadComponent,
            CalculatorNotesComponent,
            JrfGlobalOfficesComponent
        },
        data() {
            return {
                isLoading: false,
            }
        },
        computed: {
            titleStack() {
                return [
                    'Admin',
                    'Forms'
                ]
            }
        },
    }
</script>
