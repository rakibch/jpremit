<?php

use App\Http\Controllers\ActivityLogController;
use App\Http\Controllers\AgentAddressController;
use App\Http\Controllers\BankLocationServiceController;
use App\Http\Controllers\BlackCardController;
use App\Http\Controllers\BranchAddressController;
use App\Http\Controllers\CountryController;
use App\Http\Controllers\FilesController;
use App\Http\Controllers\ForeignExchangeRateController;
use App\Http\Controllers\FrontPageController;
use App\Http\Controllers\LanguageController;
use App\Http\Controllers\NewsController;
use App\Http\Controllers\RedWalletCardController;
use App\Http\Controllers\SendReceiveController;
use App\Http\Controllers\HomeController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\TwoFactorController;

Route::middleware('auth:api')->get('user', function (Request $request) {
    return $request->user();
});

/**
 * Files
 * ---------------------------------------------------------------------------
 */
Route::post('/files/store', [FilesController::class, 'storeFile']);
Route::post('/files/store/topBanner', [FilesController::class, 'storeTopBanner']);
Route::post('/files/store/reviewFile', [FilesController::class, 'storeReviewFile']);
Route::post('/files/store/document', [FilesController::class, 'storeDocument']);
Route::get('/files/delete/document/{category}', [FilesController::class, 'deleteDocument']);
Route::post('/files/store/flyer', [FilesController::class, 'storeFlyer']);
Route::post('/files/store/partnerLogo', [FilesController::class, 'storePartnerLogo']);

/**
 * Galleries
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/galleries', [FilesController::class, 'fetchGalleries']);
Route::get('/fetch/galleries/{album}', [FilesController::class, 'fetchGalleriesByAlbumName']);
Route::get('/fetch/gallery/albumNameList', [FilesController::class, 'fetchGalleryAlbumNameList']);
Route::get('/delete/gallery/image/{id}', [FilesController::class, 'deleteGalleryImage']);
Route::post('/store/gallery/image', [FilesController::class, 'storeGalleryImage']);

/**
 * Reviews
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/reviews', [FrontPageController::class, 'fetchReviews']);
Route::post('/store/review', [FrontPageController::class, 'storeReview'])->middleware('basicAuth');
Route::get('/delete/review/{id}', [FrontPageController::class, 'deleteReview'])->middleware('basicAuth');

/**
 * Activity Logs
 * ---------------------------------------------------------------------------
 */
Route::get('fetch/activity-logs', [ActivityLogController::class, 'index'])->middleware('basicAuth');

/**
 * Banners
 * ---------------------------------------------------------------------------
 */
Route::get('/top/banner', [FrontPageController::class, 'fetchBannerImage']);
Route::get('/delete/banner/image/{id}', [FrontPageController::class, 'deleteBannerImage'])->middleware('basicAuth');

/**
 * News
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/all/news', [NewsController::class, 'fetchAllNews']);
Route::get('/fetch/single/news/{id}', [NewsController::class, 'fetchSingleNews']);
Route::post('/store/news', [NewsController::class, 'storeNews'])->middleware('basicAuth');
Route::post('/update/news/{id}', [NewsController::class, 'updateNews'])->middleware('basicAuth');
Route::get('/delete/news/{id}', [NewsController::class, 'deleteNews'])->middleware('basicAuth');
Route::get('/remove/news/image/{id}', [NewsController::class, 'removeImage'])->middleware('basicAuth');

/**
 * Partner Logos
 * ---------------------------------------------------------------------------
 */
Route::get('/logo/partner', [FrontPageController::class, 'fetchPartnerImage']);
Route::get('/logo/partner/delete/{id}', [FrontPageController::class, 'deletePartnerLogo'])->middleware('basicAuth');

Route::get('/doc/files', [FrontPageController::class, 'fetchDocFiles']);

/**
 * Intro Video
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/introVideo', [FilesController::class, 'fetchIntroVideo']);
Route::post('/files/store/introVideo', [FilesController::class, 'storeIntroVideo'])->middleware('basicAuth');
Route::get('/delete/introVideo/{id}', [FilesController::class, 'deleteIntroVideo'])->middleware('basicAuth');

/**
 * Red & Black Cards
 * ---------------------------------------------------------------------------
 */
Route::get('/top/redcard', [RedWalletCardController::class, 'index']);
Route::get('/top/blackcard', [BlackCardController::class, 'index']);

/**
 * Flyers
 */
Route::get('/fetch/country/flyers', [CountryController::class, 'fetchCountryFlyers']);
Route::get('/delete/country/flyer/{id}', [CountryController::class, 'deleteCountryFlyers'])->middleware('basicAuth');

/**
 * Countries
 */
Route::get('/fetch/all/countries', [CountryController::class, 'fetchAllCountries']);
Route::get('/fetch/all/active/countries', [CountryController::class, 'fetchAllActiveCountries']);
Route::get('/fetch/country/status/{id}', [CountryController::class, 'checkCountryStatus']);
Route::post('/update/country/status', [CountryController::class, 'updateCountryStatus'])->middleware('basicAuth');

Route::get('/fetch/country/facebook-pages', [CountryController::class, 'fetchCountryFacebookPages']);
Route::post('/update/country/facebook-page', [CountryController::class, 'updateCountryFacebookPage'])->middleware('basicAuth');
Route::get('/delete/country/facebook-page/{id}', [CountryController::class, 'deleteCountryFacebookPage'])->middleware('basicAuth');

Route::post('/fetch/country/fx/rates', [CountryController::class, 'fetchCountryFxRates']);
Route::get('/fetch/country/fx/rates/extended', [CountryController::class, 'fetchCountryFxRatesExtended']);
Route::post('/fetch/country/fx/rate', [CountryController::class, 'fetchCountryFxRate']);
Route::post('/store/country/rate', [CountryController::class, 'storeCountryRate'])->middleware('basicAuth');

Route::post('/country/service/fee/all', [CountryController::class, 'individualServiceFee']);
Route::post('/country/service/fee/check', [CountryController::class, 'serviceFeeCheck']);
Route::post('/store/country/service/rate', [CountryController::class, 'storeCountryServiceRate'])->middleware('basicAuth');
Route::post('/delete/service/rate/{id}', [CountryController::class, 'deleteServiceRate'])->middleware('basicAuth');

Route::get('/fetch/country/payment/types', [CountryController::class, 'fetchCountryPaymentTypes']);
Route::get('/fetch/country/payment/type/{id}', [CountryController::class, 'fetchCountryPaymentType']);
Route::get('/fetch/country/max/amount/{id}', [CountryController::class, 'fetchCountryMaxAmount']);
Route::get('/fetch/country/details/{id}', [CountryController::class, 'fetchCountryDetails']);
Route::post('/upsert/country/payment/type', [CountryController::class, 'upsertCountryPaymentType'])->middleware('basicAuth');

/**
 * Questions & Answers
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/all/question/answer', [SendReceiveController::class, 'fetchAllQuestionAnswer']);
Route::get('/fetch/question/answer/{lang}', [SendReceiveController::class, 'fetchCategoryWiseQuestion']);
Route::get('/search/question/answer/{lang}', [SendReceiveController::class, 'searchCategoryWiseQuestion']);
Route::post('/store/question/answer', [SendReceiveController::class, 'storeQuestionAnswer'])->middleware('basicAuth');
Route::post('/update/question/answer/{id}', [SendReceiveController::class, 'updateQuestionAnswer'])->middleware('basicAuth');
Route::get('/delete/question/answer/{id}', [SendReceiveController::class, 'deleteQuestionAnswer'])->middleware('basicAuth');

/**
 * How to Send Money & Register
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/howTo/{category}/{subcategory}/{lang?}', [SendReceiveController::class, 'fetchHowTo']);
Route::post('/store/howTo', [SendReceiveController::class, 'storeHowTo'])->middleware('basicAuth');
Route::post('/update/howTo/{id}', [SendReceiveController::class, 'updateHowTo'])->middleware('basicAuth');
Route::get('/delete/howTo/{id}', [SendReceiveController::class, 'deleteHowTo'])->middleware('basicAuth');

/**
 * Office Addresses
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/office/names', [BranchAddressController::class, 'fetchOfficeNames']);
Route::get('/fetch/office/addresses', [BranchAddressController::class, 'fetchOfficeAddresses']);
Route::post('/fetch/office/address', [BranchAddressController::class, 'fetchOfficeAddress']);
Route::post('/fetch/country/branches', [BranchAddressController::class, 'fetchBranchesByCountry']);
Route::post('/store/office/address', [BranchAddressController::class, 'storeOfficeAddress'])->middleware('basicAuth');
Route::get('/delete/office/address/{id}', [BranchAddressController::class, 'deleteOfficeAddress'])->middleware('basicAuth');

Route::get('/fetch/global/office/names', [BranchAddressController::class, 'fetchGlobalOfficeNames']);
Route::post('/fetch/global/office/address', [BranchAddressController::class, 'fetchGlobalOfficeAddress']);
Route::get('/fetch/global/office/addresses', [BranchAddressController::class, 'fetchGlobalOfficeAddresses']);
Route::post('/store/global/office/address', [BranchAddressController::class, 'storeGlobalOfficeAddress'])->middleware('basicAuth');
Route::get('/delete/global/office/address/{id}', [BranchAddressController::class, 'deleteGlobalOfficeAddress'])->middleware('basicAuth');

/**
 * Branch Addresses
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/branch/addresses', [BranchAddressController::class, 'fetchBranchAddresses']);
Route::post('/store/branch/address', [BranchAddressController::class, 'storeBranchAddress'])->middleware('basicAuth');
Route::get('/delete/branch/address/{id}', [BranchAddressController::class, 'deleteBranchAddress'])->middleware('basicAuth');

/**
 * Agent Addresses
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/all/prefecture/list', [AgentAddressController::class, 'fetchAllPrefectureList']);
Route::get('/fetch/agent-addresses-by-prefecture-group', [AgentAddressController::class, 'fetchAgentAddressesByPrefectureGroup']);
Route::get('/fetch/agent-addresses', [AgentAddressController::class, 'fetchAgentAddresses']);
Route::get('/fetch/agent-address/{id}', [AgentAddressController::class, 'fetchSingleAgentAddress']);
Route::post('/store/agent-address', [AgentAddressController::class, 'storeAgentAddress'])->middleware('basicAuth');
Route::post('/update/agent-address/{id}', [AgentAddressController::class, 'updateAgentAddress'])->middleware('basicAuth');
Route::get('/delete/agent-address/{id}', [AgentAddressController::class, 'deleteAgentAddress'])->middleware('basicAuth');

/**
 * Services
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/bank/services', [BankLocationServiceController::class, 'fetchBankServices']);
Route::post('/fetch/bank/service/{id}/{lang}', [BankLocationServiceController::class, 'fetchBankService']);
Route::post('/upsert/bank/service', [BankLocationServiceController::class, 'upsertBankService'])->middleware('basicAuth');
Route::get('/delete/bank/service/{id}', [BankLocationServiceController::class, 'deleteBankService'])->middleware('basicAuth');

/**
 * Foreign Exchange Rates
 * ---------------------------------------------------------------------------
 */
Route::get('/fetch/foreign-exchange-rates', [ForeignExchangeRateController::class, 'index']);
Route::post('/store/foreign-exchange-rate', [ForeignExchangeRateController::class, 'store'])->middleware('basicAuth');

/**
 * Language
 * ---------------------------------------------------------------------------
 */
Route::post('/convert/language', [LanguageController::class, 'convert'])->middleware('basicAuth');
/**
 * Get Wallet Value for China(Alipay)
 * ---------------------------------------------------------------------------
 */
Route::get('/wallet/value', [HomeController::class, 'getWalletValue']);

Route::post('register',[LoginController::class,'register']);
Route::post('login',[LoginController::class,'login']);

/**
 * Get 2FA Setup Routes
 * ---------------------------------------------------------------------------
 */

Route::get('2fa/setup', [TwoFactorController::class,'setup']);
Route::post('2fa/setup', [TwoFactorController::class,'store']);
Route::post('2fa/verify', [TwoFactorController::class,'verify']);


//Route::post('register', [LoginController::class,'register']);
Route::post('enable-2fa', [LoginController::class,'enable2FA']);

