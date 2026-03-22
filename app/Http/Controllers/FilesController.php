<?php

namespace App\Http\Controllers;

use App\Models\Country;
use App\Models\File;
use App\Models\Gallery;
use Illuminate\Http\Request;
use Storage;

class FilesController extends Controller
{
    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeFile(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:jpg,jpeg,png,txt,pdf,doc,mp4|max:20480'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $storePath = $uploadedFile->store('media');

        $file = new File;

        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = $storePath;
        $file->category = 'document';
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
            'data' => $file
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeTopBanner(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:jpg,jpeg,png|max:2048|dimensions:min_width=1300'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $storePath = $uploadedFile->store('media');

        $file = new File;

        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = $storePath;
        $file->file_url = 'uploads/' . $fileName;
        $file->category = 'top-banner';
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        $uploadedFile->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
            'data' => $file
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeReviewFile(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:jpg,jpeg,png|max:1024'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $storePath = $uploadedFile->store('media');

        $file = new File;

        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = $storePath;
        $file->file_url = 'uploads/' . $fileName;
        $file->category = 'review-file';
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        $uploadedFile->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
            'data' => $file
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storePartnerLogo(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:png,jpg,jpeg|max:1024|dimensions:max_width=180'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $storePath = $uploadedFile->store('media');

        $file = new File();

        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = $storePath;
        $file->file_url = 'uploads/' . $fileName;
        $file->category = $request->category;
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        $uploadedFile->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeIntroVideo(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:mp4|max:25600'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $file = new File();
        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = '';
        $file->file_url = 'uploads/' . $fileName;
        $file->category = $request->category;
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        $uploadedFile->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchIntroVideo()
    {
        $introVideo = File::where('category', 'intro-video')->first();

        return response()->json($introVideo);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse|void
     */
    public function deleteIntroVideo($id)
    {
        $file = File::find($id);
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
    public function storeDocument(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:pdf|max:20480'
        ]);

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $efile = File::where(['category' => $request->category])->first();

        if (empty($efile)) {
            $file = new File();
            $file->name = $uploadedFile->getClientOriginalName();
            $file->file = '';
            $file->file_url = 'uploads/' . $fileName;
            $file->category = $request->category;
            $file->mime = $uploadedFile->getMimeType();
            $file->size = $uploadedFile->getSize();
            $file->save();
        } else {

            // Remove old file
            if (!empty($fileName)) {
                $efile->removeStorageFile($efile->file);
                $efile->removeUploadsFile($efile->file_url);
            }

            File::where('category', $request->category)
                ->update([
                    'name' => $uploadedFile->getClientOriginalName(),
                    'file' => '',
                    'file_url' => 'uploads/' . $fileName,
                    'mime' => $uploadedFile->getMimeType(),
                    'size' => $uploadedFile->getSize()
                ]);
        }

        $uploadedFile->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
        ]);
    }

    /**
     * @param $category
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteDocument($category)
    {
        $query = File::query();
        $query->where('category', $category);
        $file = $query->first();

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
    public function storeFlyer(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:pdf|max:20480'
        ]);

        $file = $request->file('file');

        if (!$file->isValid()) {
            abort(422);
        }

        $fileName = $file->getClientOriginalName();

        Country::where('id', $request->cId)
            ->update([
                'flyer_url' => 'uploads/' . $fileName
            ]);

        $file->move(public_path('uploads'), $fileName);

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
        ]);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeGalleryImage(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:png,jpg,jpeg|max:20480'
        ]);
        if($request->category=='null')
        {
            return response()->json([
                'status' => false,
                'message' => 'Album name required.'
            ]);
        }

        $uploadedFile = $request->file('file');

        if (!$uploadedFile->isValid()) {
            abort(422);
        }

        $fileName = $uploadedFile->getClientOriginalName();

        $storePath = $uploadedFile->store('media');

        $file = new File;

        $file->name = $uploadedFile->getClientOriginalName();
        $file->file = $storePath;
        $file->file_url = 'uploads/' . $fileName;
        $file->category = 'gallery';
        $file->mime = $uploadedFile->getMimeType();
        $file->size = $uploadedFile->getSize();

        $file->save();

        $uploadedFile->move(public_path('uploads'), $fileName);

        $gallery = new Gallery;

        $gallery->file_id = $file->id;
        $gallery->album_name = $request->category;
        $gallery->image_url = 'uploads/' . $fileName;

        $gallery->save();

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.'
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchGalleries()
    {
        $gallery = Gallery::all();

        return response()->json($gallery);
    }

    /**
     * @param $album
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchGalleriesByAlbumName($album)
    {
        $gallery = Gallery::where('album_name', $album)->get();

        return response()->json($gallery);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteGalleryImage($id)
    {
        $gallery = Gallery::find($id);

        // Get file reference
        $query = File::query();
        $query->where('category', 'gallery');
        $query->where('file_url', $gallery->image_url);
        $file = $query->first();

        $gallery->removeStorageFile($file->file);
        $gallery->removeUploadsFile($file->file_url);

        $file->delete();
        $gallery->delete();

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchGalleryAlbumNameList()
    {
        $gallery = Gallery::select('album_name')->distinct()->get();

        return response()->json($gallery);
    }
}
