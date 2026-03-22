<template>
    <card-component title="CEO Image and Message" icon="ballot">
        <form @submit.prevent="submit">
            <b-field label="Select Image" horizontal>
                <file-picker-component v-model="customElementsForm.file"/>
            </b-field>
            <b-field label="Message" message="Max 525 characters" horizontal>
                <b-textarea placeholder="CEO's Message" v-model="form.multipleatmbrief" maxlength="525" rows="4"
                            required/>
            </b-field>

            <hr>
            <b-field horizontal>
                <b-field grouped>
                    <div class="control">
                        <b-button type="submit" variant="primary">Submit</b-button>
                    </div>
                    <div class="control">
                        <b-button type="button" @click="reset">Reset</b-button>
                    </div>
                </b-field>
            </b-field>
        </form>
    </card-component>
</template>

<script>

    import CardComponent from '../common/CardComponent'
    import FilePickerComponent from '../common/pickers/FilePickerComponent'
    import mapValues from 'lodash/mapValues'


    export default {
        name: 'CeoImageMessageComponent',
        components: {
            FilePickerComponent,
            CardComponent,
        },
        data() {
            return {
                isLoading: false,
                pictures: [],
                galleryListTab: false,
                partnerLogos: [],
                partnerLogoListTab: false,
                form: {
                    multipleatmbrief: null,
                },
                customElementsForm: {
                    file: null
                },
            }
        },
        methods: {
            submit() {
                //
            },
            reset() {
                this.form = mapValues(this.form, item => {
                    if (item && typeof item === 'object') {
                        return []
                    }
                    return null
                })

                this.$buefy.snackbar.open({
                    message: 'Reset successfully.',
                    type: 'is-success',
                    queue: false
                })
            },
        }
    }
</script>
