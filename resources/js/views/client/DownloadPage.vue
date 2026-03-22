<template>
    <div>
        <div class="body p-0">
            <div class="download w-100">
                <img :src="download" class="w-100" alt="">
                <div class="app-store">
                    <img :src="appStore" alt="">
                </div>
                <div class="play-store">
                    <img :src="playStore" alt="">
                </div>
                <div class="qrcode">
                    <img :src="qrCode" alt="">
                </div>
            </div>
        </div>
    </div>
</template>

<script>
    export default {
        name: "DownloadPage",
        data() {
            return {
                download: "/images/download.png",
                appStore: "/images/appStore@2x.png",
                playStore: "/images/playStore@2x.png",
                qrCode: "/images/qrCode.png",
            };
        },
    };
</script>

<style lang="scss" scoped>
    .body {
        .download {
            position: relative;

            .app-store {
                position: absolute;
                width: 287px;
                height: 94px;
                top: 42.5%;
                right: 31%;
                cursor: pointer;
            }

            .play-store {
                position: absolute;
                width: 287px;
                height: 94px;
                top: 54.5%;
                right: 31%;
                cursor: pointer;
            }

            .qrcode {
                position: absolute;
                width: 287px;
                height: 94px;
                top: 42.5%;
                right: 9%;
                cursor: pointer;
            }
        }
    }
</style>
