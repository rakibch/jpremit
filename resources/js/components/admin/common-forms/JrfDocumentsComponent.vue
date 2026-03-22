<template>
    <card-component title="Documents" icon="ballot">
        <form @submit.prevent="submit" enctype="multipart/form-data">
            <b-field label="Terms & Conditions with Registration" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'tcwr'"
                                           :document="docFiles['tcwr']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Terms & Conditions without Registration" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'tcwor'"
                                           :document="docFiles['tcwor']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Data Privacy" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'dp'"
                                           :document="docFiles['dp']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Policy against Anti-social Forces" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'paasf'"
                                           :document="docFiles['paasf']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Internal Charter" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'ic'"
                                           :document="docFiles['ic']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Eligible Country List" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'ecl'"
                                           :document="docFiles['ecl']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="JRF Wallet and Card Terms and Conditions" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'jwactac'"
                                           :document="docFiles['jwactac']"
                                           @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="EKYC" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'ekyc'"
                                           :document="docFiles['ekyc']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Handing Policy of Personal Information" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'hpopi'"
                                           :document="docFiles['hpopi']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Legal Information and Notice" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'lian'"
                                           :document="docFiles['lian']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Policy for Handicapped Person" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'pfhp'"
                                           :document="docFiles['pfhp']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Pre-notification (Trade/CDD)" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'pntc'"
                                           :document="docFiles['pntc']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Transaction Confirmation" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'tc'"
                                           :document="docFiles['tc']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Retained Personal Data" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'rpd'"
                                           :document="docFiles['rpd']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Customer Acceptance Policy" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'cap'"
                                           :document="docFiles['cap']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="AML CFT Policy" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'acp'"
                                           :document="docFiles['acp']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Anti-bribery Policy" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'abp'"
                                           :document="docFiles['abp']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Warning on Scam Transactions" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'wost'"
                                           :document="docFiles['wost']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Continued Confimation of Information" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'ccoi'"
                                           :document="docFiles['ccoi']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Compliants and Inquiries" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'cai'"
                                           :document="docFiles['cai']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Compensation for Fradulant Use" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'cffu'"
                                           :document="docFiles['cffu']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="JRF Japan Offices" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'jjo'"
                                           :document="docFiles['jjo']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Information Security Policy" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'isp'"
                                           :document="docFiles['isp']" @file-updated="cbFileUpdated"/>
            </b-field>
            <b-field label="Economic Sanctions" horizontal>
                <doc-file-picker-component v-model="customElementsForm.file" :category="'es'"
                                           :document="docFiles['es']" @file-updated="cbFileUpdated"/>
            </b-field>
        </form>
    </card-component>
</template>

<script>
    import CardComponent from '../common/CardComponent'
    import DocFilePickerComponent from '../common/pickers/DocFilePickerComponent'

    export default {
        name: 'JrfDocumentsComponent',
        components: {
            CardComponent,
            DocFilePickerComponent,
        },
        data() {
            return {
                isLoading: false,
                customElementsForm: {
                    file: null
                },
                docFiles: {},
            }
        },
        mounted() {
            this.fetchDocFiles();
        },
        methods: {
            fetchDocFiles() {
                axios.get(`/api/doc/files`)
                    .then(response => {
                        this.docFiles = response.data;
                    })
                    .catch(error => {
                        this.$buefy.snackbar.open({
                            message: error?.response?.data?.message,
                            type: 'is-danger',
                            queue: false,
                        });
                    })
            },
            submit() {
                //
            },
            cbFileUpdated(status = false) {
                if (status === true) {
                    return this.fetchDocFiles();
                }
            }
        }
    }
</script>
