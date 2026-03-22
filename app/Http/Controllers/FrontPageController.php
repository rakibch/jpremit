<?php

namespace App\Http\Controllers;

use App\Models\File;
use App\Models\Review;
use Illuminate\Http\Request;

class FrontPageController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchBannerImage()
    {
        $bannerImage = File::where('category', 'top-banner')->orderBy('id', 'DESC')->get();

        return response()->json($bannerImage);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse|void
     */
    public function deleteBannerImage($id)
    {
        $file = File::find($id);
        $file->removeStorageFile($file->file);
        $file->removeUploadsFile($file->file_url);
        $file->delete();

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchPartnerImage()
    {
        $partnerImage = File::where('category', 'partner-logo')->get();

        return response()->json($partnerImage);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse|void
     */
    public function deletePartnerLogo($id)
    {
        $file = File::find($id);
        $file->removeStorageFile($file->file);
        $file->removeUploadsFile($file->file_url);
        $file->delete();

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeReview(Request $request)
    {
        $fileMainPath = File::where('id', $request->reviewFileId)->first();

        $fileUrl = $fileMainPath['file_url'];

        $review = new Review;

        $review->reviewer_name = $request->name;
        $review->reviewer_designation = $request->designation;
        $review->reviewer_image = $fileUrl;
        $review->review = $request->review;

        $review->save();

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.'
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchReviews()
    {
        $reviews = Review::get();
        return response()->json($reviews);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteReview($id)
    {
        $review = Review::find($id);

        // Get file reference
        $query = File::query();
        $query->where('category', 'review-file');
        $query->where('file_url', $review->reviewer_image);
        $file = $query->first();

        $review->removeStorageFile($file->file);
        $review->removeUploadsFile($file->file_url);

        $file->delete();
        $review->delete();

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchDocFiles()
    {
        $docFiles['tcwr'] = File::where('category', 'tcwr')->first();
        $docFiles['tcwor'] = File::where('category', 'tcwor')->first();
        $docFiles['dp'] = File::where('category', 'dp')->first();
        $docFiles['paasf'] = File::where('category', 'paasf')->first();
        $docFiles['ic'] = File::where('category', 'ic')->first();
        $docFiles['ecl'] = File::where('category', 'ecl')->first();
        $docFiles['jwactac'] = File::where('category', 'jwactac')->first();
        $docFiles['ekyc'] = File::where('category', 'ekyc')->first();
        $docFiles['hpopi'] = File::where('category', 'hpopi')->first();
        $docFiles['lian'] = File::where('category', 'lian')->first();
        $docFiles['pfhp'] = File::where('category', 'pfhp')->first();
        $docFiles['pntc'] = File::where('category', 'pntc')->first();
        $docFiles['tc'] = File::where('category', 'tc')->first();
        $docFiles['rpd'] = File::where('category', 'rpd')->first();
        $docFiles['cap'] = File::where('category', 'cap')->first();
        $docFiles['acp'] = File::where('category', 'acp')->first();
        $docFiles['abp'] = File::where('category', 'abp')->first();
        $docFiles['wost'] = File::where('category', 'wost')->first();
        $docFiles['ccoi'] = File::where('category', 'ccoi')->first();
        $docFiles['cai'] = File::where('category', 'cai')->first();
        $docFiles['cffu'] = File::where('category', 'cffu')->first();
        $docFiles['jjo'] = File::where('category', 'jjo')->first();
        $docFiles['isp'] = File::where('category', 'isp')->first();
        $docFiles['es'] = File::where('category', 'es')->first();

        return response()->json($docFiles);
    }
}
